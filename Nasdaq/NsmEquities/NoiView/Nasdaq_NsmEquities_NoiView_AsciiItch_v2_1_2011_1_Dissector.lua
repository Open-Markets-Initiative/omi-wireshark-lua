-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NsmEquities NoiView AsciiItch 2.1.2011.1 Protocol
local omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1 = Proto("Omi.Nasdaq.NsmEquities.NoiView.AsciiItch.v2.1.2011.1", "Nasdaq NsmEquities NoiView AsciiItch 2.1.2011.1")

-- Protocol table
local nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NsmEquities NoiView AsciiItch 2.1.2011.1 Fields
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.cross_price = ProtoField.new("Cross Price", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.crossprice", ftypes.DOUBLE, nil, nil, nil, "The price at which the cross occurred.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.cross_type = ProtoField.new("Cross Type", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.crosstype", ftypes.STRING, nil, nil, nil, "Denotes the type of NASDAQ cross for which the NOII message is being generated.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.current_reference_price = ProtoField.new("Current Reference Price", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.currentreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Indicates price at which the NOII shares are being calculated.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.current_trading_state = ProtoField.new("Current Trading State", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.currenttradingstate", ftypes.STRING, nil, nil, nil, "Indicates the current trading state for the stock.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.event_code = ProtoField.new("Event Code", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.eventcode", ftypes.STRING, nil, nil, nil, "Refer to System Event Codes below.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.far_price = ProtoField.new("Far Price", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.farprice", ftypes.DOUBLE, nil, nil, nil, "A hypothetical auction-clearing price for cross orders only.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.financial_status_indicator = ProtoField.new("Financial Status Indicator", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.financialstatusindicator", ftypes.STRING, nil, nil, nil, "Indicates when a firm is not in compliance with NASDAQ continued listing requirements.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.imbalance_direction = ProtoField.new("Imbalance Direction", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.imbalancedirection", ftypes.STRING, nil, nil, nil, "Indicates the market side of the imbalance.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.imbalance_shares = ProtoField.new("Imbalance Shares", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.imbalanceshares", ftypes.UINT32, nil, nil, nil, "Number of shares not paired at the Current Reference Price.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.market_category = ProtoField.new("Market Category", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.marketcategory", ftypes.STRING, nil, nil, nil, "Indicates Listing market or listing market tier for the issue.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.match_number = ProtoField.new("Match Number", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.matchnumber", ftypes.UINT64, nil, nil, nil, "The NASDAQ generated day-unique Match Number of this execution.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.message_count = ProtoField.new("Message Count", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.message_data = ProtoField.new("Message Data", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.messagedata", ftypes.STRING, nil, nil, nil, "Mold Udp message data")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.message_length = ProtoField.new("Message Length", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.message_type = ProtoField.new("Message Type", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.near_price = ProtoField.new("Near Price", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.nearprice", ftypes.DOUBLE, nil, nil, nil, "A hypothetical auction-clearing price for cross orders as well as continuous orders.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.paired_shares = ProtoField.new("Paired Shares", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.pairedshares", ftypes.UINT32, nil, nil, nil, "Indicates the total number of shares that are eligible to be matched at the Current Reference Price.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.price_variation_indicator = ProtoField.new("Price Variation Indicator", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.pricevariationindicator", ftypes.STRING, nil, nil, nil, "This field indicates the absolute value of the percentage of deviation of the Near Indicative Clearing Price to the nearest Current Reference Price.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.reason = ProtoField.new("Reason", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.reason", ftypes.STRING, nil, nil, nil, "Trading Action reason.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.reg_sho_action = ProtoField.new("Reg Sho Action", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.regshoaction", ftypes.STRING, nil, nil, nil, "Denotes the Reg SHO Short Sale Price Test Restriction status for the issue.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.round_lot_size = ProtoField.new("Round Lot Size", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.roundlotsize", ftypes.UINT24, nil, nil, nil, "Indicates the number of shares that represent a round lot for the issue.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.round_lots_only = ProtoField.new("Round Lots Only", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.roundlotsonly", ftypes.STRING, nil, nil, nil, "Indicates if NASDAQ system limits order entry for issue.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.sequencenumber", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.session = ProtoField.new("Session", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session the payload relates to")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.shares = ProtoField.new("Shares", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.shares", ftypes.UINT32, nil, nil, nil, "The number of shares matched in the NASDAQ Cross.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.stock = ProtoField.new("Stock", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.stock", ftypes.STRING, nil, nil, nil, "Denotes the security symbol for the issue in the NASDAQ Single Book.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.timestamp", ftypes.UINT32, nil, nil, nil, "Milliseconds past midnight Eastern the message was generated")

-- Nasdaq NsmEquities NoiView AsciiItch 2.1.2011.1 Framing
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.message = ProtoField.new("Message", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.message", ftypes.STRING)
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.message_header = ProtoField.new("Message Header", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.messageheader", ftypes.STRING)
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.packet = ProtoField.new("Packet", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.packet", ftypes.STRING, nil, nil, nil, "Itch Udp Packet")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.packetheader", ftypes.STRING)

-- Nasdaq NsmEquities NoiView 2.1.2011.1 Application Messages
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.cross_trade_message = ProtoField.new("Cross Trade Message", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.crosstrademessage", ftypes.STRING, nil, nil, nil, "Cross Trade message indicates that NASDAQ has completed its cross process for a specific security.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.noii_message = ProtoField.new("Noii Message", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.noiimessage", ftypes.STRING, nil, nil, nil, "NASDAQ disseminates NOII data at 5-second intervals in the minutes leading up to the NASDAQ Opening and Closing Crosses as well as the IPO/Halt Crosses.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.reg_sho_restriction_message = ProtoField.new("Reg Sho Restriction Message", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.regshorestrictionmessage", ftypes.STRING, nil, nil, nil, "Denotes the Reg SHO Short Sale Price Test Restriction status for the issue at the time of the message dissemination.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.stock_directory_message = ProtoField.new("Stock Directory Message", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.stockdirectorymessage", ftypes.STRING, nil, nil, nil, "At the start of each trading day, NASDAQ disseminates stock directory messages for all active symbols in Single Book.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.stock_trading_action_message = ProtoField.new("Stock Trading Action Message", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.stocktradingactionmessage", ftypes.STRING, nil, nil, nil, "NASDAQ uses this administrative message to indicate the current trading status of a security to the trading community.")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.systemeventmessage", ftypes.STRING, nil, nil, nil, "The system event message type is used to signal a market or data feed handler event.")

-- Nasdaq NsmEquities NoiView 2.1.2011.1 Session Messages
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp end of session")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp heartbeat")

-- Nasdaq NsmEquities NoiView AsciiItch 2.1.2011.1 Generated Fields
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.message_index = ProtoField.new("Message Index", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.messageindex", ftypes.UINT16)
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.experts.message_after_end_of_session = ProtoExpert.new("nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.messageafterendofsession", "Message after the end of session, which must be the last block of its packet", expert.group.SEQUENCE, expert.severity.WARN)
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.experts.not_a_number = ProtoExpert.new("nasdaq.nsmequities.noiview.asciiitch.v2.1.2011.1.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Nasdaq NsmEquities NoiView AsciiItch 2.1.2011.1 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 },
  { 5, "DateTime America/New York", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq NsmEquities NoiView AsciiItch 2.1.2011.1 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Nasdaq NsmEquities NoiView AsciiItch 2.1.2011.1 Show Options
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.prefs.show_headers then
    show.headers = omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.prefs.show_headers
  end
  if show.structs ~= omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.prefs.show_structs then
    show.structs = omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.prefs.show_indexes then
    show.indexes = omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.prefs.show_sequences then
    show.sequences = omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.prefs.show_sequences
  end
  if nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.timestamp_format ~= omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.prefs.timestamp_format then
    nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.timestamp_format = omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.prefs.timestamp_format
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

-- trim leading spaces
trim_left_spaces = function(str)
  local start = 1

  while start <= str:len() and str:byte(start) == 0x20 do
    start = start + 1
  end

  return str:sub(start)
end

-- trim leading zeros
trim_left_zeros = function(str)
  local start = 1

  while start < str:len() and str:byte(start) == 0x30 do
    start = start + 1
  end

  return str:sub(start)
end

-- is every character a digit
is_digits = function(str)
  if str:len() == 0 then
    return false
  end

  for index = 1, str:len() do
    local byte = str:byte(index)

    if byte < 0x30 or byte > 0x39 then
      return false
    end
  end

  return true
end

-- the number a digit run of implied decimal places spells
format_implied_decimal_text = function(str, places)
  local digits = trim_left_spaces(str)
  local sign = ""
  local first = digits:sub(1, 1)

  if first == "-" or first == "+" then
    sign = first
    digits = digits:sub(2)
  end

  if not is_digits(digits) then
    return nil
  end

  digits = trim_left_zeros(digits)

  while digits:len() <= places do
    digits = "0"..digits
  end

  return sign..digits:sub(1, digits:len() - places).."."..digits:sub(-places)
end

-- ascii digits as an unsigned 64 bit value, nil when the run is no number
ascii_to_uint64 = function(str)
  -- UInt64.new reads a leading zero as octal, so "0045296" would read as 298
  local significant = str:match("^%s*0*(%d+)%s*$")

  if significant == nil then
    return nil
  end

  local value = UInt64.new(significant)

  -- UInt64.new stops at its maximum rather than failing, so a wider run is read back
  if #significant > 19 and tostring(value) ~= significant then
    return nil
  end

  return value
end


-----------------------------------------------------------------------
-- Nasdaq NsmEquities NoiView AsciiItch 2.1.2011.1 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Cross Price: The price at which the cross occurred.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_price = {}

-- Size: Cross Price
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_price.size = 10

-- Display: Cross Price
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_price.size):string(), 4)

  if text == nil then
    return "Cross Price: "..tostring(value)
  end

  return "Cross Price: "..text
end

-- Dissect: Cross Price
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.cross_price, range, value, "Cross Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.cross_price, range, value, "Cross Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.experts.not_a_number, "Cross Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.cross_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Type: Denotes the type of NASDAQ cross for which the NOII message is being generated.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_type = {}

-- Size: Cross Type
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_type.size = 1

-- Parse: Cross Type
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_type.parse = TvbRange.string

-- Display: Cross Type
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_type.labels = {
  ["O"] = "Cross Type: Open Cross (O)",
  ["C"] = "Cross Type: Close Cross (C)",
  ["H"] = "Cross Type: Intraday Opening Cross For Ipo And Halted Paused Securities (H)",
}

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_type.display = function(value)
  return nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_type.labels[value] or "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_type.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.cross_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Reference Price: Indicates price at which the NOII shares are being calculated.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_reference_price = {}

-- Size: Current Reference Price
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_reference_price.size = 10

-- Display: Current Reference Price
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_reference_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_reference_price.size):string(), 4)

  if text == nil then
    return "Current Reference Price: "..tostring(value)
  end

  return "Current Reference Price: "..text
end

-- Dissect: Current Reference Price
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_reference_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.current_reference_price, range, value, "Current Reference Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.current_reference_price, range, value, "Current Reference Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.experts.not_a_number, "Current Reference Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.current_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Trading State: Indicates the current trading state for the stock.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_trading_state = {}

-- Size: Current Trading State
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_trading_state.size = 1

-- Parse: Current Trading State
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_trading_state.parse = TvbRange.string

-- Display: Current Trading State
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_trading_state.labels = {
  ["H"] = "Current Trading State: Halted Or Paused Across All Us Equity Markets Sr Os (H)",
  ["V"] = "Current Trading State: Halted Or Paused On Nasdaq Only (V)",
  ["Q"] = "Current Trading State: Quotation Only Period For Cross Sro Halt Or Pause (Q)",
  ["R"] = "Current Trading State: Quotation Only Period For Nasdaq Only Halt Or Pause (R)",
  ["T"] = "Current Trading State: Trading On Nasdaq (T)",
}

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_trading_state.display = function(value)
  return nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_trading_state.labels[value] or "Current Trading State: Unknown("..value..")"
end

-- Dissect: Current Trading State
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_trading_state.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.current_trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: Refer to System Event Codes below.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.event_code = {}

-- Size: Event Code
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.event_code.size = 1

-- Parse: Event Code
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Market Hours (Q)",
  ["X"] = "Event Code: Clear Noii Opening Cross Data (X)",
  ["M"] = "Event Code: End Of Market Hours (M)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
}

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.event_code.display = function(value)
  return nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.event_code.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Far Price: A hypothetical auction-clearing price for cross orders only.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.far_price = {}

-- Size: Far Price
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.far_price.size = 10

-- Display: Far Price
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.far_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.far_price.size):string(), 4)

  if text == nil then
    return "Far Price: "..tostring(value)
  end

  return "Far Price: "..text
end

-- Dissect: Far Price
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.far_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.far_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.far_price, range, value, "Far Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.far_price, range, value, "Far Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.experts.not_a_number, "Far Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.far_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.far_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Status Indicator: Indicates when a firm is not in compliance with NASDAQ continued
-- listing requirements.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.financial_status_indicator = {}

-- Size: Financial Status Indicator
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.financial_status_indicator.size = 1

-- Parse: Financial Status Indicator
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.financial_status_indicator.parse = TvbRange.string

-- Display: Financial Status Indicator
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.financial_status_indicator.display = function(value)
  if value == "D" then
    return "Financial Status Indicator: Deficient (D)"
  end
  if value == "E" then
    return "Financial Status Indicator: Delinquent (E)"
  end
  if value == "Q" then
    return "Financial Status Indicator: Bankrupt (Q)"
  end
  if value == "S" then
    return "Financial Status Indicator: Suspended (S)"
  end
  if value == "G" then
    return "Financial Status Indicator: Deficient And Bankrupt (G)"
  end
  if value == "H" then
    return "Financial Status Indicator: Deficient And Delinquent (H)"
  end
  if value == "J" then
    return "Financial Status Indicator: Delinquent And Bankrupt (J)"
  end
  if value == "K" then
    return "Financial Status Indicator: Deficient Delinquent And Bankrupt (K)"
  end
  if value == " " then
    return "Financial Status Indicator: Company Is In Compliance (<whitespace>)"
  end

  return "Financial Status Indicator: Unknown("..value..")"
end

-- Dissect: Financial Status Indicator
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.financial_status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.financial_status_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.financial_status_indicator.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.financial_status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.financial_status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Direction: Indicates the market side of the imbalance.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.imbalance_direction = {}

-- Size: Imbalance Direction
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.imbalance_direction.size = 1

-- Parse: Imbalance Direction
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.imbalance_direction.parse = TvbRange.string

-- Display: Imbalance Direction
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.imbalance_direction.labels = {
  ["B"] = "Imbalance Direction: Buy Imbalance (B)",
  ["S"] = "Imbalance Direction: Sell Imbalance (S)",
  ["N"] = "Imbalance Direction: No Imbalance (N)",
  ["O"] = "Imbalance Direction: Insufficient Orders To Calculate (O)",
}

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.imbalance_direction.display = function(value)
  return nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.imbalance_direction.labels[value] or "Imbalance Direction: Unknown("..value..")"
end

-- Dissect: Imbalance Direction
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.imbalance_direction.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.imbalance_direction.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.imbalance_direction.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.imbalance_direction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.imbalance_direction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Shares: Number of shares not paired at the Current Reference Price.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.imbalance_shares = {}

-- Size: Imbalance Shares
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.imbalance_shares.size = 9

-- Display: Imbalance Shares
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.imbalance_shares.display = function(value)
  return "Imbalance Shares: "..value
end

-- Dissect: Imbalance Shares
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.imbalance_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.imbalance_shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.imbalance_shares, range, value, "Imbalance Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.imbalance_shares, range, value, "Imbalance Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.experts.not_a_number, "Imbalance Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.imbalance_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.imbalance_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Category: Indicates Listing market or listing market tier for the issue.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.market_category = {}

-- Size: Market Category
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.market_category.size = 1

-- Parse: Market Category
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.market_category.parse = TvbRange.string

-- Display: Market Category
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.market_category.labels = {
  ["N"] = "Market Category: New York Stock Exchange Nyse (N)",
  ["A"] = "Market Category: Nyse Amex (A)",
  ["P"] = "Market Category: Nyse Arca (P)",
  ["Q"] = "Market Category: Nasdaq Global Select Market (Q)",
  ["G"] = "Market Category: Nasdaq Global Market (G)",
  ["S"] = "Market Category: Nasdaq Capital Market (S)",
}

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.market_category.display = function(value)
  return nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.market_category.labels[value] or "Market Category: Unknown("..value..")"
end

-- Dissect: Market Category
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.market_category.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.market_category.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.market_category.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.market_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.market_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: The NASDAQ generated day-unique Match Number of this execution.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.match_number = {}

-- Size: Match Number
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.match_number.size = 12

-- Display: Match Number
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.match_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.match_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.match_number, range, value, "Match Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.match_number, range, value, "Match Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.experts.not_a_number, "Match Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_count = {}

-- Size: Message Count
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_count.size = 2

-- Parse: Message Count
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_count.parse = TvbRange.le_uint

-- Display: Message Count
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_count.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_length = {}

-- Size: Message Length
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_length.size = 2

-- Parse: Message Length
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_length.parse = TvbRange.le_uint

-- Display: Message Length
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_length.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_type = {}

-- Size: Message Type
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_type.size = 1

-- Parse: Message Type
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_type.labels = {
  ["S"] = "Message Type: System Event Message (S)",
  ["R"] = "Message Type: Stock Directory Message (R)",
  ["H"] = "Message Type: Stock Trading Action Message (H)",
  ["Y"] = "Message Type: Reg Sho Restriction Message (Y)",
  ["I"] = "Message Type: Noii Message (I)",
  ["Q"] = "Message Type: Cross Trade Message (Q)",
}

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_type.display = function(value)
  return nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_type.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Near Price: A hypothetical auction-clearing price for cross orders as well as continuous orders.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.near_price = {}

-- Size: Near Price
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.near_price.size = 10

-- Display: Near Price
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.near_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.near_price.size):string(), 4)

  if text == nil then
    return "Near Price: "..tostring(value)
  end

  return "Near Price: "..text
end

-- Dissect: Near Price
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.near_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.near_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.near_price, range, value, "Near Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.near_price, range, value, "Near Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.experts.not_a_number, "Near Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.near_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.near_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Paired Shares: Indicates the total number of shares that are eligible to be matched at the
-- Current Reference Price.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.paired_shares = {}

-- Size: Paired Shares
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.paired_shares.size = 9

-- Display: Paired Shares
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.paired_shares.display = function(value)
  return "Paired Shares: "..value
end

-- Dissect: Paired Shares
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.paired_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.paired_shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.paired_shares, range, value, "Paired Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.paired_shares, range, value, "Paired Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.experts.not_a_number, "Paired Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.paired_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.paired_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Variation Indicator: This field indicates the absolute value of the percentage of deviation
-- of the Near Indicative Clearing Price to the nearest Current Reference Price.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.price_variation_indicator = {}

-- Size: Price Variation Indicator
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.price_variation_indicator.size = 1

-- Parse: Price Variation Indicator
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.price_variation_indicator.parse = TvbRange.string

-- Display: Price Variation Indicator
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.price_variation_indicator.display = function(value)
  if value == "L" then
    return "Price Variation Indicator: Less Than 1% (L)"
  end
  if value == "1" then
    return "Price Variation Indicator: One To One Point Nine Nine Percent (1)"
  end
  if value == "2" then
    return "Price Variation Indicator: Two To Two Point Nine Nine Percent (2)"
  end
  if value == "3" then
    return "Price Variation Indicator: Three To Three Point Nine Nine Percent (3)"
  end
  if value == "4" then
    return "Price Variation Indicator: Four To Four Point Nine Nine Percent (4)"
  end
  if value == "5" then
    return "Price Variation Indicator: Five To Five Point Nine Nine Percent (5)"
  end
  if value == "6" then
    return "Price Variation Indicator: Six To Six Point Nine Nine Percent (6)"
  end
  if value == "7" then
    return "Price Variation Indicator: Seven To Seven Point Nine Nine Percent (7)"
  end
  if value == "8" then
    return "Price Variation Indicator: Eight To Eight Point Nine Nine Percent (8)"
  end
  if value == "9" then
    return "Price Variation Indicator: Nine To Nine Point Nine Nine Percent (9)"
  end
  if value == "A" then
    return "Price Variation Indicator: Ten To Nineteen Point Nine Nine Percent (A)"
  end
  if value == "B" then
    return "Price Variation Indicator: Twenty To Twenty Nine Point Nine Nine Percent (B)"
  end
  if value == "C" then
    return "Price Variation Indicator: Thirty Percent Or Greater (C)"
  end
  if value == " " then
    return "Price Variation Indicator: Cannot Be Calculated (<whitespace>)"
  end

  return "Price Variation Indicator: Unknown("..value..")"
end

-- Dissect: Price Variation Indicator
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.price_variation_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.price_variation_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.price_variation_indicator.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.price_variation_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.price_variation_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: Trading Action reason.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reason = {}

-- Size: Reason
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reason.size = 4

-- Display: Reason
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reason.display = function(value)
  if value == "T1" then
    return "Reason: Halt News Pending (T1)"
  end
  if value == "T2" then
    return "Reason: Halt News Disseminated (T2)"
  end
  if value == "T5" then
    return "Reason: Single Stock Trading Pause In Effect (T5)"
  end
  if value == "T6" then
    return "Reason: Regulatory Halt Extraordinary Market Activity (T6)"
  end
  if value == "T8" then
    return "Reason: Halt Etf (T8)"
  end
  if value == "T12" then
    return "Reason: Trading Halted For Information Requested By Listing Market (T12)"
  end
  if value == "H4" then
    return "Reason: Halt Non Compliance (H4)"
  end
  if value == "H9" then
    return "Reason: Halt Filings Not Current (H9)"
  end
  if value == "H10" then
    return "Reason: Halt Sec Trading Suspension (H10)"
  end
  if value == "H11" then
    return "Reason: Halt Regulatory Concern (H11)"
  end
  if value == "O1" then
    return "Reason: Operations Halt Contact Market Operations (O1)"
  end
  if value == "IPO1" then
    return "Reason: Ipo Issue Not Yet Trading (IPO1)"
  end
  if value == "M1" then
    return "Reason: Corporate Action (M1)"
  end
  if value == "M2" then
    return "Reason: Quotation Not Available (M2)"
  end
  if value == "T3" then
    return "Reason: News And Resumption Times (T3)"
  end
  if value == "T7" then
    return "Reason: Single Stock Trading Pause Quotation Only Period (T7)"
  end
  if value == "R4" then
    return "Reason: Qualifications Issues Reviewed Resolved Quotations Trading To Resume (R4)"
  end
  if value == "R9" then
    return "Reason: Filing Requirements Satisfied Resolved Quotations Trading To Resume (R9)"
  end
  if value == "C3" then
    return "Reason: Issuer News Not Forthcoming Quotations Trading To Resume (C3)"
  end
  if value == "C4" then
    return "Reason: Qualifications Halt Ended Maintenance Requirements Met Resume (C4)"
  end
  if value == "C9" then
    return "Reason: Qualifications Halt Concluded Filings Met Quotes Trades To Resume (C9)"
  end
  if value == "C11" then
    return "Reason: Trade Halt Concluded By Other Regulatory Auth Quotes Trades Resume (C11)"
  end
  if value == "R1" then
    return "Reason: New Issue Available (R1)"
  end
  if value == "R2" then
    return "Reason: Issue Available (R2)"
  end
  if value == "IPOQ" then
    return "Reason: Ipo Security Released For Quotation (IPOQ)"
  end
  if value == "IPOE" then
    return "Reason: Ipo Security Positioning Window Extension (IPOE)"
  end
  if value == "" then
    return "Reason: Reason Not Available (<whitespace>)"
  end

  return "Reason: Unknown("..value..")"
end

-- Dissect: Reason
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reg Sho Action: Denotes the Reg SHO Short Sale Price Test Restriction status for the issue.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_action = {}

-- Size: Reg Sho Action
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_action.size = 1

-- Parse: Reg Sho Action
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_action.parse = TvbRange.string

-- Display: Reg Sho Action
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_action.labels = {
  ["0"] = "Reg Sho Action: No Price Test In Place (0)",
  ["1"] = "Reg Sho Action: Reg Sho Short Sale Price Test Restriction In Effect Due To An Intraday Price Drop In Security (1)",
  ["2"] = "Reg Sho Action: Reg Sho Short Sale Price Test Restriction Remains In Effect (2)",
}

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_action.display = function(value)
  return nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_action.labels[value] or "Reg Sho Action: Unknown("..value..")"
end

-- Dissect: Reg Sho Action
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_action.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_action.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_action.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.reg_sho_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Indicates the number of shares that represent a round lot for the issue.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.round_lot_size = {}

-- Size: Round Lot Size
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.round_lot_size.size = 6

-- Display: Round Lot Size
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.round_lot_size.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.round_lot_size, range, value, "Round Lot Size: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.round_lot_size, range, value, "Round Lot Size: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.experts.not_a_number, "Round Lot Size is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lots Only: Indicates if NASDAQ system limits order entry for issue.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.round_lots_only = {}

-- Size: Round Lots Only
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.round_lots_only.size = 1

-- Parse: Round Lots Only
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.round_lots_only.parse = TvbRange.string

-- Display: Round Lots Only
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.round_lots_only.labels = {
  ["Y"] = "Round Lots Only: Only Round Lots Are Accepted In This Stock (Y)",
  ["N"] = "Round Lots Only: Oddmixed Lots Are Allowed (N)",
}

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.round_lots_only.display = function(value)
  return nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.round_lots_only.labels[value] or "Round Lots Only: Unknown("..value..")"
end

-- Dissect: Round Lots Only
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.round_lots_only.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.round_lots_only.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.round_lots_only.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.round_lots_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.round_lots_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence Number of the first message to follow this header

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.sequence_number = {}

-- Size: Sequence Number
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.sequence_number.size = 4

-- Parse: Sequence Number
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.sequence_number.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session the payload relates to

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.session = {}

-- Size: Session
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.session.size = 10

-- Display: Session
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.session.display = function(value)
  return "Session: "..value
end

-- Dissect: Session
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.session.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares: The number of shares matched in the NASDAQ Cross.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.shares = {}

-- Size: Shares
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.shares.size = 9

-- Display: Shares
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.shares.display = function(value)
  return "Shares: "..value
end

-- Dissect: Shares
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.shares, range, value, "Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.shares, range, value, "Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.experts.not_a_number, "Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock: Denotes the security symbol for the issue in the NASDAQ Single Book.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock = {}

-- Size: Stock
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock.size = 8

-- Display: Stock
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock.display = function(value)
  return "Stock: "..value
end

-- Dissect: Stock
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.stock, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Milliseconds past midnight Eastern the message was generated

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.timestamp = {}

-- Size: Timestamp
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.timestamp.size = 8

-- Display: Timestamp
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.timestamp.display = function(value, buffer, offset, packet, parent)
  -- A field wide enough for a 64 bit ftype reads as a UInt64 object, a narrow one as a number
  local count = type(value) == "number" and value or tonumber(tostring(value))

  -- Digits no reader could make a number of
  if count == nil then
    return "Timestamp: "..tostring(value)
  end

  if nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(count / 1000)
  local milliseconds = count % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%03d", milliseconds).." America/New York"
      end

      local format = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Timestamp
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.timestamp.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.timestamp, range, value, "Timestamp: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.timestamp, range, value, "Timestamp: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.experts.not_a_number, "Timestamp is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.timestamp, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NsmEquities NoiView AsciiItch 2.1.2011.1
-----------------------------------------------------------------------

-- ***********************************************************************
-- Cross Trade Message: Cross Trade message indicates that NASDAQ has completed its cross process
-- for a specific security.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_trade_message = {}

-- Size: Cross Trade Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_trade_message.size =
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.shares.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_price.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.match_number.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_type.size

-- Display: Cross Trade Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cross Trade Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Shares: Numeric
  index, shares = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.shares.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock.dissect(buffer, index, packet, parent)

  -- Cross Price: Price
  index, cross_price = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_price.dissect(buffer, index, packet, parent)

  -- Match Number: Numeric
  index, match_number = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.match_number.dissect(buffer, index, packet, parent)

  -- Cross Type: Alpha
  index, cross_type = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cross Trade Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.cross_trade_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Noii Message: NASDAQ disseminates NOII data at 5-second intervals in the minutes leading up to
-- the NASDAQ Opening and Closing Crosses as well as the IPO/Halt Crosses.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.noii_message = {}

-- Size: Noii Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.noii_message.size =
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.paired_shares.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.imbalance_shares.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.imbalance_direction.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.far_price.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.near_price.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_reference_price.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_type.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.price_variation_indicator.size

-- Display: Noii Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.noii_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Noii Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.noii_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Paired Shares: Numeric
  index, paired_shares = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.paired_shares.dissect(buffer, index, packet, parent)

  -- Imbalance Shares: Numeric
  index, imbalance_shares = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.imbalance_shares.dissect(buffer, index, packet, parent)

  -- Imbalance Direction: Alpha
  index, imbalance_direction = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.imbalance_direction.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock.dissect(buffer, index, packet, parent)

  -- Far Price: Price
  index, far_price = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.far_price.dissect(buffer, index, packet, parent)

  -- Near Price: Price
  index, near_price = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.near_price.dissect(buffer, index, packet, parent)

  -- Current Reference Price: Price
  index, current_reference_price = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_reference_price.dissect(buffer, index, packet, parent)

  -- Cross Type: Alpha
  index, cross_type = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_type.dissect(buffer, index, packet, parent)

  -- Price Variation Indicator: Alpha
  index, price_variation_indicator = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.price_variation_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Noii Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.noii_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.noii_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.noii_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.noii_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.noii_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reg Sho Restriction Message: Denotes the Reg SHO Short Sale Price Test Restriction status for the
-- issue at the time of the message dissemination.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_restriction_message = {}

-- Size: Reg Sho Restriction Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_restriction_message.size =
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_action.size

-- Display: Reg Sho Restriction Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_restriction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reg Sho Restriction Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_restriction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock.dissect(buffer, index, packet, parent)

  -- Reg Sho Action: Alpha
  index, reg_sho_action = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reg Sho Restriction Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_restriction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.reg_sho_restriction_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_restriction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_restriction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_restriction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Trading Action Message: NASDAQ uses this administrative message to indicate the current
-- trading status of a security to the trading community.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock_trading_action_message = {}

-- Size: Stock Trading Action Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock_trading_action_message.size =
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_trading_state.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reason.size

-- Display: Stock Trading Action Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Trading Action Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock.dissect(buffer, index, packet, parent)

  -- Current Trading State: Alpha
  index, current_trading_state = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.current_trading_state.dissect(buffer, index, packet, parent)

  -- Reason: Alpha
  index, reason = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Trading Action Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.stock_trading_action_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Directory Message: At the start of each trading day, NASDAQ disseminates stock directory
-- messages for all active symbols in Single Book.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock_directory_message = {}

-- Size: Stock Directory Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock_directory_message.size =
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.market_category.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.financial_status_indicator.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.round_lot_size.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.round_lots_only.size

-- Display: Stock Directory Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Directory Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock.dissect(buffer, index, packet, parent)

  -- Market Category: Alpha
  index, market_category = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.market_category.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Alpha
  index, financial_status_indicator = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Numeric
  index, round_lot_size = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.round_lot_size.dissect(buffer, index, packet, parent)

  -- Round Lots Only: Alpha
  index, round_lots_only = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.round_lots_only.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Directory Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.stock_directory_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The system event message type is used to signal a market or data feed
-- handler event.

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.system_event_message = {}

-- Size: System Event Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.system_event_message.size =
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.event_code.size

-- Display: System Event Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Event Code: Alpha
  index, event_code = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.payload = {}

-- Dispatch: Payload
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.payload.dispatch = {
  ["S"] = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.system_event_message.dissect,
  ["R"] = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock_directory_message.dissect,
  ["H"] = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.stock_trading_action_message.dissect,
  ["Y"] = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.reg_sho_restriction_message.dissect,
  ["I"] = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.noii_message.dissect,
  ["Q"] = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.cross_trade_message.dissect,
}

-- Dissect: Payload
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_header = {}

-- Size: Message Header
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_header.size =
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.timestamp.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_type.size

-- Display: Message Header
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Ascii String
  index, timestamp = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.timestamp.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 6 values
  index, message_type = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.message_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Data: Mold Udp message data

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_data = {}

-- Calculate size of: Message Data
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_data.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_header.size

  -- Parse runtime size of: Payload
  local message_length = buffer(offset + index - 11, 2):le_uint()
  index = index + message_length - 9

  return index
end

-- Display: Message Data
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Data
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 6 branches
  index = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message Data
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.message_data, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_data.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp end of session

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.end_of_session = {}

-- Display: End Of Session
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Message Body: Branch

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_body = {}

-- Dispatch: Message Body
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_body.dispatch = {
  [0] = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.end_of_session.dissect,
}

-- Dissect: Message Body
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_body.dissect = function(buffer, offset, packet, parent, message_length)
  local dissect = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_body.dispatch[message_length]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Message Data
  return nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_data.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Message

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message = {}

-- Read runtime size of: Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):le_uint()

  return message_length + 2
end

-- Display: Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.message_sequence_number, UInt64.new(nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_length.dissect(buffer, index, packet, parent)

  -- Message Body: Runtime Type with 2 branches
  index = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_body.dissect(buffer, index, packet, parent, message_length)

  return index
end

-- Dissect: Message
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.message, buffer(offset, 0))
    local current = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Mold Udp heartbeat

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.heartbeat = {}

-- Display: Heartbeat
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.messages = {}

-- Dispatch: Messages
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.messages.dispatch = {
  [0] = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.heartbeat.dissect,
}

-- Dissect: Messages
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 2):le_uint()

    -- Runtime Size Of: Message
    local size_of_message = message_length + 2

    -- Message: Struct of 2 fields
    offset = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)

    -- End Of Session: the session ends here, nothing in the packet may follow it
    if message_length == 0 then
      if offset < buffer:len() then
        parent:add_tvb_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.experts.message_after_end_of_session, buffer(offset), "Message after the end of session: "..(buffer:len() - offset).." bytes follow it")
      elseif message_index < message_count then
        parent:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.experts.message_after_end_of_session, "Message after the end of session: count states "..(message_count - message_index).." more")
      end
      break
    end
  end
end

-- ***********************************************************************
-- Packet Header

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.packet_header = {}

-- Size: Packet Header
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.packet_header.size =
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.session.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.sequence_number.size + 
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_count.size

-- Display: Packet Header
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Udp Packet

nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.packet = {}

-- Verify required size of Udp packet
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.packet_header.size
end

-- Dissect Packet
nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):le_uint()

  -- Messages: Runtime Type with 2 branches
  index = nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.init()
end

-- Dissector for Nasdaq NsmEquities NoiView AsciiItch 2.1.2011.1
function omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1, buffer(), omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.description, "("..buffer:len().." Bytes)")
  return nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NsmEquities NoiView AsciiItch 2.1.2011.1 (Udp)
local function omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1
  omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nasdaq NsmEquities NoiView AsciiItch 2.1.2011.1
omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1:register_heuristic("udp", omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1_udp_heuristic)

-- Register Nasdaq NsmEquities NoiView AsciiItch 2.1.2011.1 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_nsmequities_noiview_asciiitch_v2_1_2011_1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 2.1.2011.1
--   Date: Monday, May 2, 2011
--   Specification: NQNoiview-v2_1.pdf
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
