-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NsmEquities NoiView AsciiItch 3.0.2013 Protocol
local omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013 = Proto("Omi.Nasdaq.NsmEquities.NoiView.AsciiItch.v3.0.2013", "Nasdaq NsmEquities NoiView AsciiItch 3.0.2013")

-- Protocol table
local nasdaq_nsmequities_noiview_asciiitch_v3_0_2013 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NsmEquities NoiView AsciiItch 3.0.2013 Fields
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.authenticity = ProtoField.new("Authenticity", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.authenticity", ftypes.STRING, nil, nil, nil, "Denotes if an issue or quoting participant record is set-up in NASDAQ systems in a live/production, test, or demo state.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.cross_price = ProtoField.new("Cross Price", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.crossprice", ftypes.DOUBLE, nil, nil, nil, "The price at which the cross occurred.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.cross_type = ProtoField.new("Cross Type", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.crosstype", ftypes.STRING, nil, nil, nil, "Denotes the type of NASDAQ cross for which the NOII message is being generated.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.current_reference_price = ProtoField.new("Current Reference Price", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.currentreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Indicates price at which the NOII shares are being calculated.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.current_trading_state = ProtoField.new("Current Trading State", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.currenttradingstate", ftypes.STRING, nil, nil, nil, "Reflects the current trading state for the issue.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.etp_flag = ProtoField.new("Etp Flag", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.etpflag", ftypes.STRING, nil, nil, nil, "Indicates whether the security is an exchange traded product (ETP).")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.etp_leverage_factor = ProtoField.new("Etp Leverage Factor", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.etpleveragefactor", ftypes.UINT24, nil, nil, nil, "Tracks the integeral relationship of the ETP to the underlying index.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.event_code = ProtoField.new("Event Code", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.eventcode", ftypes.STRING, nil, nil, nil, "Refer to System Event Codes below.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.far_price = ProtoField.new("Far Price", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.farprice", ftypes.DOUBLE, nil, nil, nil, "A hypothetical auction-clearing price for cross orders only.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.financial_status_indicator = ProtoField.new("Financial Status Indicator", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.financialstatusindicator", ftypes.STRING, nil, nil, nil, "Indicates when a firm is not in compliance with NASDAQ continued listing requirements.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.imbalance_direction = ProtoField.new("Imbalance Direction", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.imbalancedirection", ftypes.STRING, nil, nil, nil, "Indicates the market side of the imbalance.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.imbalance_shares = ProtoField.new("Imbalance Shares", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.imbalanceshares", ftypes.UINT32, nil, nil, nil, "Number of shares not paired at the Current Reference Price.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.inverse_indicator = ProtoField.new("Inverse Indicator", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.inverseindicator", ftypes.STRING, nil, nil, nil, "Indicates the directional relationship between the ETP and underlying index.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.ipo_flag = ProtoField.new("Ipo Flag", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.ipoflag", ftypes.STRING, nil, nil, nil, "Indicates if the NASDAQ security is set up for IPO release.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.ipo_price = ProtoField.new("Ipo Price", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.ipoprice", ftypes.DOUBLE, nil, nil, nil, "Denotes the IPO price to be used for intraday net change calculations.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.ipo_quotation_release_qualifier = ProtoField.new("Ipo Quotation Release Qualifier", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.ipoquotationreleasequalifier", ftypes.STRING, nil, nil, nil, "Denotes the qualifier for the IPO quotation release.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.ipo_quotation_release_time = ProtoField.new("Ipo Quotation Release Time", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.ipoquotationreleasetime", ftypes.UINT24, nil, nil, nil, "Denotes the IPO release time for quotation to the nearest second.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.issue_classification = ProtoField.new("Issue Classification", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.issueclassification", ftypes.STRING, nil, nil, nil, "Identifies the security class for the issue as assigned by NASDAQ.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.issue_sub_type = ProtoField.new("Issue Sub Type", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.issuesubtype", ftypes.STRING, nil, nil, nil, "Identifies the security sub-type for the issue as assigned by NASDAQ.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.luld_reference_price_tier = ProtoField.new("Luld Reference Price Tier", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.luldreferencepricetier", ftypes.UINT8, nil, nil, nil, "Indicates which Limit Up / Limit Down price band calculation parameter is to be used for the instrument.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.market_category = ProtoField.new("Market Category", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.marketcategory", ftypes.STRING, nil, nil, nil, "Indicates Listing market or listing market tier for the issue.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.match_number = ProtoField.new("Match Number", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.matchnumber", ftypes.UINT64, nil, nil, nil, "The NASDAQ generated day-unique Match Number of this execution.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.message_count = ProtoField.new("Message Count", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.message_data = ProtoField.new("Message Data", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.messagedata", ftypes.STRING, nil, nil, nil, "Mold Udp message data")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.message_length = ProtoField.new("Message Length", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.message_type = ProtoField.new("Message Type", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.near_price = ProtoField.new("Near Price", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.nearprice", ftypes.DOUBLE, nil, nil, nil, "A hypothetical auction-clearing price for cross orders as well as continuous orders.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.paired_shares = ProtoField.new("Paired Shares", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.pairedshares", ftypes.UINT32, nil, nil, nil, "Indicates the total number of shares that are eligible to be matched at the Current Reference Price.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.price_variation_indicator = ProtoField.new("Price Variation Indicator", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.pricevariationindicator", ftypes.STRING, nil, nil, nil, "This field indicates the absolute value of the percentage of deviation of the Near Indicative Clearing Price to the nearest Current Reference Price.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.reason = ProtoField.new("Reason", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.reason", ftypes.STRING, nil, nil, nil, "Reflects the Market Ops or MarketWatch code for the trading state change.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.reg_sho_action = ProtoField.new("Reg Sho Action", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.regshoaction", ftypes.STRING, nil, nil, nil, "Denotes the Reg SHO Short Sale Price Test Restriction status for the issue.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.round_lot_size = ProtoField.new("Round Lot Size", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.roundlotsize", ftypes.UINT24, nil, nil, nil, "Denotes the number of shares that represent a round lot for the issue.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.round_lots_only = ProtoField.new("Round Lots Only", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.roundlotsonly", ftypes.STRING, nil, nil, nil, "Indicates if NASDAQ system limits order entry for issue.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.sequencenumber", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.session = ProtoField.new("Session", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session the payload relates to")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.shares = ProtoField.new("Shares", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.shares", ftypes.UINT32, nil, nil, nil, "The number of shares matched in the NASDAQ Cross.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.short_sale_threshold_indicator = ProtoField.new("Short Sale Threshold Indicator", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.shortsalethresholdindicator", ftypes.STRING, nil, nil, nil, "Indicates if a security is subject to mandatory close-out of short sales under SEC Rule 203(b)(3).")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.stock = ProtoField.new("Stock", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.stock", ftypes.STRING, nil, nil, nil, "Denotes the security symbol for the issue in the NASDAQ execution system.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.timestamp", ftypes.UINT32, nil, nil, nil, "Milliseconds past midnight Eastern the message was generated")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.tracking_id = ProtoField.new("Tracking Id", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.trackingid", ftypes.STRING, nil, nil, nil, "Tracking identifier for the trading action.")

-- Nasdaq NsmEquities NoiView AsciiItch 3.0.2013 Framing
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.message = ProtoField.new("Message", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.message", ftypes.STRING)
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.message_header = ProtoField.new("Message Header", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.messageheader", ftypes.STRING)
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.packet = ProtoField.new("Packet", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.packet", ftypes.STRING, nil, nil, nil, "Itch Udp Packet")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.packetheader", ftypes.STRING)

-- Nasdaq NsmEquities NoiView 3.0.2013 Application Messages
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.cross_trade_message = ProtoField.new("Cross Trade Message", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.crosstrademessage", ftypes.STRING, nil, nil, nil, "Cross Trade message indicates that NASDAQ has completed its cross process for a specific security.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.ipo_quoting_period_update_message = ProtoField.new("Ipo Quoting Period Update Message", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.ipoquotingperiodupdatemessage", ftypes.STRING, nil, nil, nil, "Denotes the IPO release time for quotation and the IPO price for the issue.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.noii_message = ProtoField.new("Noii Message", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.noiimessage", ftypes.STRING, nil, nil, nil, "NASDAQ disseminates NOII data in the minutes leading up to the NASDAQ Opening and Closing Crosses as well as the IPO/Halt Crosses.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.reg_sho_restriction_message = ProtoField.new("Reg Sho Restriction Message", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.regshorestrictionmessage", ftypes.STRING, nil, nil, nil, "Denotes the Reg SHO Short Sale Price Test Restriction status for the issue at the time of the message dissemination.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.stock_directory_message = ProtoField.new("Stock Directory Message", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.stockdirectorymessage", ftypes.STRING, nil, nil, nil, "At the start of each trading day, NASDAQ disseminates stock directory messages for all active symbols.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.stock_trading_action_message = ProtoField.new("Stock Trading Action Message", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.stocktradingactionmessage", ftypes.STRING, nil, nil, nil, "NASDAQ uses this administrative message to indicate the current trading status of a security to the trading community.")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.systemeventmessage", ftypes.STRING, nil, nil, nil, "The system event message type is used to signal a market or data feed handler event.")

-- Nasdaq NsmEquities NoiView 3.0.2013 Session Messages
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp end of session")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp heartbeat")

-- Nasdaq NsmEquities NoiView AsciiItch 3.0.2013 Generated Fields
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.message_index = ProtoField.new("Message Index", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.messageindex", ftypes.UINT16)
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.experts.message_after_end_of_session = ProtoExpert.new("nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.messageafterendofsession", "Message after the end of session, which must be the last block of its packet", expert.group.SEQUENCE, expert.severity.WARN)
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.experts.not_a_number = ProtoExpert.new("nasdaq.nsmequities.noiview.asciiitch.v3.0.2013.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Nasdaq NsmEquities NoiView AsciiItch 3.0.2013 Formatting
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
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq NsmEquities NoiView AsciiItch 3.0.2013 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Nasdaq NsmEquities NoiView AsciiItch 3.0.2013 Show Options
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.prefs.show_headers then
    show.headers = omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.prefs.show_headers
  end
  if show.structs ~= omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.prefs.show_structs then
    show.structs = omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.prefs.show_indexes then
    show.indexes = omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.prefs.show_sequences then
    show.sequences = omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.prefs.show_sequences
  end
  if nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.timestamp_format ~= omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.prefs.timestamp_format then
    nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.timestamp_format = omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.prefs.timestamp_format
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
-- Nasdaq NsmEquities NoiView AsciiItch 3.0.2013 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Authenticity: Denotes if an issue or quoting participant record is set-up in NASDAQ systems in a
-- live/production, test, or demo state.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.authenticity = {}

-- Size: Authenticity
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.authenticity.size = 1

-- Parse: Authenticity
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.authenticity.parse = TvbRange.string

-- Display: Authenticity
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.authenticity.labels = {
  ["P"] = "Authenticity: Live Production (P)",
  ["T"] = "Authenticity: Test (T)",
}

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.authenticity.display = function(value)
  return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.authenticity.labels[value] or "Authenticity: Unknown("..value..")"
end

-- Dissect: Authenticity
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.authenticity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.authenticity.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.authenticity.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.authenticity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.authenticity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Price: The price at which the cross occurred.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_price = {}

-- Size: Cross Price
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_price.size = 10

-- Display: Cross Price
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_price.size):string(), 4)

  if text == nil then
    return "Cross Price: "..tostring(value)
  end

  return "Cross Price: "..text
end

-- Dissect: Cross Price
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.cross_price, range, value, "Cross Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.cross_price, range, value, "Cross Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.experts.not_a_number, "Cross Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.cross_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Type: Denotes the type of NASDAQ cross for which the NOII message is being generated.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_type = {}

-- Size: Cross Type
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_type.size = 1

-- Parse: Cross Type
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_type.parse = TvbRange.string

-- Display: Cross Type
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_type.labels = {
  ["O"] = "Cross Type: Open Cross (O)",
  ["C"] = "Cross Type: Close Cross (C)",
  ["H"] = "Cross Type: Intraday Opening Cross For Ipo And Halted Paused Securities (H)",
}

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_type.display = function(value)
  return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_type.labels[value] or "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_type.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.cross_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Reference Price: Indicates price at which the NOII shares are being calculated.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_reference_price = {}

-- Size: Current Reference Price
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_reference_price.size = 10

-- Display: Current Reference Price
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_reference_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_reference_price.size):string(), 4)

  if text == nil then
    return "Current Reference Price: "..tostring(value)
  end

  return "Current Reference Price: "..text
end

-- Dissect: Current Reference Price
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_reference_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.current_reference_price, range, value, "Current Reference Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.current_reference_price, range, value, "Current Reference Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.experts.not_a_number, "Current Reference Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.current_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Trading State: Reflects the current trading state for the issue.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_trading_state = {}

-- Size: Current Trading State
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_trading_state.size = 1

-- Parse: Current Trading State
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_trading_state.parse = TvbRange.string

-- Display: Current Trading State
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_trading_state.labels = {
  ["H"] = "Current Trading State: Halted Across All Us Equity Markets Sr Os (H)",
  ["P"] = "Current Trading State: Paused Across All Us Equity Markets Sr Os (P)",
  ["Q"] = "Current Trading State: Quotation Only Period For Cross Sro Halt Or Pause (Q)",
  ["T"] = "Current Trading State: Trading On Nasdaq (T)",
}

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_trading_state.display = function(value)
  return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_trading_state.labels[value] or "Current Trading State: Unknown("..value..")"
end

-- Dissect: Current Trading State
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_trading_state.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.current_trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Etp Flag: Indicates whether the security is an exchange traded product (ETP).

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.etp_flag = {}

-- Size: Etp Flag
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.etp_flag.size = 1

-- Parse: Etp Flag
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.etp_flag.parse = TvbRange.string

-- Display: Etp Flag
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.etp_flag.display = function(value)
  if value == "Y" then
    return "Etp Flag: Instrument Is An Etp (Y)"
  end
  if value == "N" then
    return "Etp Flag: Instrument Is Not An Etp (N)"
  end
  if value == " " then
    return "Etp Flag: Not Available (<whitespace>)"
  end

  return "Etp Flag: Unknown("..value..")"
end

-- Dissect: Etp Flag
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.etp_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.etp_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.etp_flag.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.etp_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.etp_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Etp Leverage Factor: Tracks the integeral relationship of the ETP to the underlying index.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.etp_leverage_factor = {}

-- Size: Etp Leverage Factor
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.etp_leverage_factor.size = 5

-- Display: Etp Leverage Factor
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.etp_leverage_factor.display = function(value)
  return "Etp Leverage Factor: "..value
end

-- Dissect: Etp Leverage Factor
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.etp_leverage_factor.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.etp_leverage_factor.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.etp_leverage_factor, range, value, "Etp Leverage Factor: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.etp_leverage_factor, range, value, "Etp Leverage Factor: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.experts.not_a_number, "Etp Leverage Factor is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.etp_leverage_factor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.etp_leverage_factor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: Refer to System Event Codes below.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.event_code = {}

-- Size: Event Code
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.event_code.size = 1

-- Parse: Event Code
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Market Hours (Q)",
  ["X"] = "Event Code: Clear Noii Opening Cross Data (X)",
  ["M"] = "Event Code: End Of Market Hours (M)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
}

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.event_code.display = function(value)
  return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.event_code.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Far Price: A hypothetical auction-clearing price for cross orders only.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.far_price = {}

-- Size: Far Price
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.far_price.size = 10

-- Display: Far Price
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.far_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.far_price.size):string(), 4)

  if text == nil then
    return "Far Price: "..tostring(value)
  end

  return "Far Price: "..text
end

-- Dissect: Far Price
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.far_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.far_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.far_price, range, value, "Far Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.far_price, range, value, "Far Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.experts.not_a_number, "Far Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.far_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.far_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Status Indicator: Indicates when a firm is not in compliance with NASDAQ continued
-- listing requirements.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.financial_status_indicator = {}

-- Size: Financial Status Indicator
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.financial_status_indicator.size = 1

-- Parse: Financial Status Indicator
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.financial_status_indicator.parse = TvbRange.string

-- Display: Financial Status Indicator
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.financial_status_indicator.display = function(value)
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
  if value == "C" then
    return "Financial Status Indicator: Creations Andor Redemptions Suspended For Exchange Traded Product (C)"
  end
  if value == "N" then
    return "Financial Status Indicator: Normal Default Issuer Is Not Deficient Delinquent Or Bankrupt (N)"
  end
  if value == " " then
    return "Financial Status Indicator: Not Available (<whitespace>)"
  end

  return "Financial Status Indicator: Unknown("..value..")"
end

-- Dissect: Financial Status Indicator
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.financial_status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.financial_status_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.financial_status_indicator.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.financial_status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.financial_status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Direction: Indicates the market side of the imbalance.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.imbalance_direction = {}

-- Size: Imbalance Direction
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.imbalance_direction.size = 1

-- Parse: Imbalance Direction
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.imbalance_direction.parse = TvbRange.string

-- Display: Imbalance Direction
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.imbalance_direction.labels = {
  ["B"] = "Imbalance Direction: Buy Imbalance (B)",
  ["S"] = "Imbalance Direction: Sell Imbalance (S)",
  ["N"] = "Imbalance Direction: No Imbalance (N)",
  ["O"] = "Imbalance Direction: Insufficient Orders To Calculate (O)",
}

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.imbalance_direction.display = function(value)
  return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.imbalance_direction.labels[value] or "Imbalance Direction: Unknown("..value..")"
end

-- Dissect: Imbalance Direction
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.imbalance_direction.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.imbalance_direction.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.imbalance_direction.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.imbalance_direction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.imbalance_direction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Shares: Number of shares not paired at the Current Reference Price.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.imbalance_shares = {}

-- Size: Imbalance Shares
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.imbalance_shares.size = 9

-- Display: Imbalance Shares
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.imbalance_shares.display = function(value)
  return "Imbalance Shares: "..value
end

-- Dissect: Imbalance Shares
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.imbalance_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.imbalance_shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.imbalance_shares, range, value, "Imbalance Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.imbalance_shares, range, value, "Imbalance Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.experts.not_a_number, "Imbalance Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.imbalance_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.imbalance_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inverse Indicator: Indicates the directional relationship between the ETP and underlying index.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.inverse_indicator = {}

-- Size: Inverse Indicator
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.inverse_indicator.size = 1

-- Parse: Inverse Indicator
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.inverse_indicator.parse = TvbRange.string

-- Display: Inverse Indicator
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.inverse_indicator.labels = {
  ["Y"] = "Inverse Indicator: Etp Is An Inverse Etp (Y)",
  ["N"] = "Inverse Indicator: Etp Is Not An Inverse Etp (N)",
}

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.inverse_indicator.display = function(value)
  return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.inverse_indicator.labels[value] or "Inverse Indicator: Unknown("..value..")"
end

-- Dissect: Inverse Indicator
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.inverse_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.inverse_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.inverse_indicator.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.inverse_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.inverse_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Flag: Indicates if the NASDAQ security is set up for IPO release.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_flag = {}

-- Size: Ipo Flag
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_flag.size = 1

-- Parse: Ipo Flag
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_flag.parse = TvbRange.string

-- Display: Ipo Flag
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_flag.display = function(value)
  if value == "Y" then
    return "Ipo Flag: Nasdaq Listed Instrument Is Set Up As A New Ipo Security (Y)"
  end
  if value == "N" then
    return "Ipo Flag: Nasdaq Listed Instrument Is Not Set Up As A New Ipo Security (N)"
  end
  if value == " " then
    return "Ipo Flag: Not Available (<whitespace>)"
  end

  return "Ipo Flag: Unknown("..value..")"
end

-- Dissect: Ipo Flag
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_flag.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.ipo_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Price: Denotes the IPO price to be used for intraday net change calculations.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_price = {}

-- Size: Ipo Price
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_price.size = 10

-- Display: Ipo Price
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_price.size):string(), 4)

  if text == nil then
    return "Ipo Price: "..tostring(value)
  end

  return "Ipo Price: "..text
end

-- Dissect: Ipo Price
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.ipo_price, range, value, "Ipo Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.ipo_price, range, value, "Ipo Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.experts.not_a_number, "Ipo Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.ipo_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Quotation Release Qualifier: Denotes the qualifier for the IPO quotation release.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quotation_release_qualifier = {}

-- Size: Ipo Quotation Release Qualifier
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quotation_release_qualifier.size = 1

-- Parse: Ipo Quotation Release Qualifier
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quotation_release_qualifier.parse = TvbRange.string

-- Display: Ipo Quotation Release Qualifier
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quotation_release_qualifier.labels = {
  ["A"] = "Ipo Quotation Release Qualifier: Anticipated Quotation Release Time (A)",
  ["C"] = "Ipo Quotation Release Qualifier: Ipo Release Canceledpostponed (C)",
}

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quotation_release_qualifier.display = function(value)
  return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quotation_release_qualifier.labels[value] or "Ipo Quotation Release Qualifier: Unknown("..value..")"
end

-- Dissect: Ipo Quotation Release Qualifier
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quotation_release_qualifier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quotation_release_qualifier.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quotation_release_qualifier.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quotation_release_qualifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.ipo_quotation_release_qualifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Quotation Release Time: Denotes the IPO release time for quotation to the nearest second.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quotation_release_time = {}

-- Size: Ipo Quotation Release Time
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quotation_release_time.size = 6

-- Display: Ipo Quotation Release Time
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quotation_release_time.display = function(value)
  return "Ipo Quotation Release Time: "..value
end

-- Dissect: Ipo Quotation Release Time
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quotation_release_time.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quotation_release_time.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.ipo_quotation_release_time, range, value, "Ipo Quotation Release Time: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.ipo_quotation_release_time, range, value, "Ipo Quotation Release Time: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.experts.not_a_number, "Ipo Quotation Release Time is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quotation_release_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.ipo_quotation_release_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Classification: Identifies the security class for the issue as assigned by NASDAQ.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.issue_classification = {}

-- Size: Issue Classification
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.issue_classification.size = 1

-- Parse: Issue Classification
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.issue_classification.parse = TvbRange.string

-- Display: Issue Classification
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.issue_classification.display = function(value)
  return "Issue Classification: "..value
end

-- Dissect: Issue Classification
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.issue_classification.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.issue_classification.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.issue_classification.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.issue_classification.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.issue_classification, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Sub Type: Identifies the security sub-type for the issue as assigned by NASDAQ.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.issue_sub_type = {}

-- Size: Issue Sub Type
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.issue_sub_type.size = 2

-- Display: Issue Sub Type
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.issue_sub_type.display = function(value)
  return "Issue Sub Type: "..value
end

-- Dissect: Issue Sub Type
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.issue_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.issue_sub_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.issue_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.issue_sub_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luld Reference Price Tier: Indicates which Limit Up / Limit Down price band calculation parameter
-- is to be used for the instrument.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.luld_reference_price_tier = {}

-- Size: Luld Reference Price Tier
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.luld_reference_price_tier.size = 1

-- Display: Luld Reference Price Tier
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.luld_reference_price_tier.display = function(value)
  if value == 1 then
    return "Luld Reference Price Tier: Tier 1 Nms Stocks And Select Et Ps (1)"
  end
  if value == 2 then
    return "Luld Reference Price Tier: Tier 2 Nms Stocks (2)"
  end
  if value == " " then
    return "Luld Reference Price Tier: Not Available (<whitespace>)"
  end

  return "Luld Reference Price Tier: Unknown("..value..")"
end

-- Dissect: Luld Reference Price Tier
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.luld_reference_price_tier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.luld_reference_price_tier.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.luld_reference_price_tier, range, value, "Luld Reference Price Tier: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.luld_reference_price_tier, range, value, "Luld Reference Price Tier: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.experts.not_a_number, "Luld Reference Price Tier is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.luld_reference_price_tier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.luld_reference_price_tier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Category: Indicates Listing market or listing market tier for the issue.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.market_category = {}

-- Size: Market Category
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.market_category.size = 1

-- Parse: Market Category
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.market_category.parse = TvbRange.string

-- Display: Market Category
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.market_category.display = function(value)
  if value == "Q" then
    return "Market Category: Nasdaq Global Select Market (Q)"
  end
  if value == "G" then
    return "Market Category: Nasdaq Global Market (G)"
  end
  if value == "S" then
    return "Market Category: Nasdaq Capital Market (S)"
  end
  if value == "N" then
    return "Market Category: New York Stock Exchange Nyse (N)"
  end
  if value == "A" then
    return "Market Category: Nyse Mkt (A)"
  end
  if value == "P" then
    return "Market Category: Nyse Arca (P)"
  end
  if value == "Z" then
    return "Market Category: Bats Z Exchange (Z)"
  end
  if value == " " then
    return "Market Category: Not Available (<whitespace>)"
  end

  return "Market Category: Unknown("..value..")"
end

-- Dissect: Market Category
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.market_category.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.market_category.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.market_category.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.market_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.market_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: The NASDAQ generated day-unique Match Number of this execution.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.match_number = {}

-- Size: Match Number
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.match_number.size = 12

-- Display: Match Number
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.match_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.match_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.match_number, range, value, "Match Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.match_number, range, value, "Match Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.experts.not_a_number, "Match Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_count = {}

-- Size: Message Count
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_count.size = 2

-- Parse: Message Count
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_count.parse = TvbRange.le_uint

-- Display: Message Count
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_count.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_length = {}

-- Size: Message Length
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_length.size = 2

-- Parse: Message Length
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_length.parse = TvbRange.le_uint

-- Display: Message Length
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_length.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_type = {}

-- Size: Message Type
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_type.size = 1

-- Parse: Message Type
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_type.labels = {
  ["S"] = "Message Type: System Event Message (S)",
  ["R"] = "Message Type: Stock Directory Message (R)",
  ["H"] = "Message Type: Stock Trading Action Message (H)",
  ["Y"] = "Message Type: Reg Sho Restriction Message (Y)",
  ["I"] = "Message Type: Noii Message (I)",
  ["Q"] = "Message Type: Cross Trade Message (Q)",
  ["K"] = "Message Type: Ipo Quoting Period Update Message (K)",
}

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_type.display = function(value)
  return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_type.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Near Price: A hypothetical auction-clearing price for cross orders as well as continuous orders.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.near_price = {}

-- Size: Near Price
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.near_price.size = 10

-- Display: Near Price
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.near_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.near_price.size):string(), 4)

  if text == nil then
    return "Near Price: "..tostring(value)
  end

  return "Near Price: "..text
end

-- Dissect: Near Price
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.near_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.near_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.near_price, range, value, "Near Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.near_price, range, value, "Near Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.experts.not_a_number, "Near Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.near_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.near_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Paired Shares: Indicates the total number of shares that are eligible to be matched at the
-- Current Reference Price.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.paired_shares = {}

-- Size: Paired Shares
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.paired_shares.size = 9

-- Display: Paired Shares
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.paired_shares.display = function(value)
  return "Paired Shares: "..value
end

-- Dissect: Paired Shares
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.paired_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.paired_shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.paired_shares, range, value, "Paired Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.paired_shares, range, value, "Paired Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.experts.not_a_number, "Paired Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.paired_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.paired_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Variation Indicator: This field indicates the absolute value of the percentage of deviation
-- of the Near Indicative Clearing Price to the nearest Current Reference Price.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.price_variation_indicator = {}

-- Size: Price Variation Indicator
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.price_variation_indicator.size = 1

-- Parse: Price Variation Indicator
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.price_variation_indicator.parse = TvbRange.string

-- Display: Price Variation Indicator
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.price_variation_indicator.display = function(value)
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
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.price_variation_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.price_variation_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.price_variation_indicator.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.price_variation_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.price_variation_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: Reflects the Market Ops or MarketWatch code for the trading state change.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reason = {}

-- Size: Reason
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reason.size = 4

-- Display: Reason
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reason.display = function(value)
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
  if value == "LUDP" then
    return "Reason: Volatility Trading Pause (LUDP)"
  end
  if value == "LUDS" then
    return "Reason: Volatility Trading Pause Straddle Condition (LUDS)"
  end
  if value == "MWC1" then
    return "Reason: Market Wide Circuit Breaker Halt Level 1 (MWC1)"
  end
  if value == "MWC2" then
    return "Reason: Market Wide Circuit Breaker Halt Level 2 (MWC2)"
  end
  if value == "MWC3" then
    return "Reason: Market Wide Circuit Breaker Halt Level 3 (MWC3)"
  end
  if value == "MWC0" then
    return "Reason: Market Wide Circuit Breaker Halt Carry Over From Previous Day (MWC0)"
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
  if value == "MWCQ" then
    return "Reason: Market Wide Circuit Breaker Resumption (MWCQ)"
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
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reg Sho Action: Denotes the Reg SHO Short Sale Price Test Restriction status for the issue.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_action = {}

-- Size: Reg Sho Action
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_action.size = 1

-- Parse: Reg Sho Action
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_action.parse = TvbRange.string

-- Display: Reg Sho Action
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_action.labels = {
  ["0"] = "Reg Sho Action: No Price Test In Place (0)",
  ["1"] = "Reg Sho Action: Reg Sho Short Sale Price Test Restriction In Effect Due To An Intraday Price Drop In Security (1)",
  ["2"] = "Reg Sho Action: Reg Sho Short Sale Price Test Restriction Remains In Effect (2)",
}

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_action.display = function(value)
  return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_action.labels[value] or "Reg Sho Action: Unknown("..value..")"
end

-- Dissect: Reg Sho Action
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_action.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_action.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_action.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.reg_sho_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Denotes the number of shares that represent a round lot for the issue.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.round_lot_size = {}

-- Size: Round Lot Size
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.round_lot_size.size = 6

-- Display: Round Lot Size
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.round_lot_size.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.round_lot_size, range, value, "Round Lot Size: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.round_lot_size, range, value, "Round Lot Size: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.experts.not_a_number, "Round Lot Size is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lots Only: Indicates if NASDAQ system limits order entry for issue.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.round_lots_only = {}

-- Size: Round Lots Only
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.round_lots_only.size = 1

-- Parse: Round Lots Only
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.round_lots_only.parse = TvbRange.string

-- Display: Round Lots Only
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.round_lots_only.labels = {
  ["Y"] = "Round Lots Only: Nasdaq Omx System Only Accepts Round Lots Orders For This Security (Y)",
  ["N"] = "Round Lots Only: Nasdaq Omx System Does Not Have Any Order Size Restrictions For This Security (N)",
}

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.round_lots_only.display = function(value)
  return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.round_lots_only.labels[value] or "Round Lots Only: Unknown("..value..")"
end

-- Dissect: Round Lots Only
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.round_lots_only.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.round_lots_only.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.round_lots_only.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.round_lots_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.round_lots_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence Number of the first message to follow this header

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.sequence_number = {}

-- Size: Sequence Number
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.sequence_number.size = 4

-- Parse: Sequence Number
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.sequence_number.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session the payload relates to

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.session = {}

-- Size: Session
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.session.size = 10

-- Display: Session
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.session.display = function(value)
  return "Session: "..value
end

-- Dissect: Session
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.session.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares: The number of shares matched in the NASDAQ Cross.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.shares = {}

-- Size: Shares
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.shares.size = 9

-- Display: Shares
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.shares.display = function(value)
  return "Shares: "..value
end

-- Dissect: Shares
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.shares, range, value, "Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.shares, range, value, "Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.experts.not_a_number, "Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Threshold Indicator: Indicates if a security is subject to mandatory close-out of
-- short sales under SEC Rule 203(b)(3).

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.short_sale_threshold_indicator = {}

-- Size: Short Sale Threshold Indicator
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.short_sale_threshold_indicator.size = 1

-- Parse: Short Sale Threshold Indicator
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.short_sale_threshold_indicator.parse = TvbRange.string

-- Display: Short Sale Threshold Indicator
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.short_sale_threshold_indicator.display = function(value)
  if value == "Y" then
    return "Short Sale Threshold Indicator: Issue Is Restricted Under Sec Rule 203 B 3 (Y)"
  end
  if value == "N" then
    return "Short Sale Threshold Indicator: Issue Is Not Restricted (N)"
  end
  if value == " " then
    return "Short Sale Threshold Indicator: Threshold Indicator Not Available (<whitespace>)"
  end

  return "Short Sale Threshold Indicator: Unknown("..value..")"
end

-- Dissect: Short Sale Threshold Indicator
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.short_sale_threshold_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.short_sale_threshold_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.short_sale_threshold_indicator.parse(range)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.short_sale_threshold_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.short_sale_threshold_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock: Denotes the security symbol for the issue in the NASDAQ execution system.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock = {}

-- Size: Stock
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock.size = 8

-- Display: Stock
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock.display = function(value)
  return "Stock: "..value
end

-- Dissect: Stock
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.stock, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Milliseconds past midnight Eastern the message was generated

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.timestamp = {}

-- Size: Timestamp
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.timestamp.size = 8

-- Display: Timestamp
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.timestamp.display = function(value, buffer, offset, packet, parent)
  -- A field wide enough for a 64 bit ftype reads as a UInt64 object, a narrow one as a number
  local count = type(value) == "number" and value or tonumber(tostring(value))

  -- Digits no reader could make a number of
  if count == nil then
    return "Timestamp: "..tostring(value)
  end

  if nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(count / 1000)
  local milliseconds = count % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%03d", milliseconds).." America/New York"
      end

      local format = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Timestamp
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.timestamp.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.timestamp, range, value, "Timestamp: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.timestamp, range, value, "Timestamp: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.experts.not_a_number, "Timestamp is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tracking Id: Tracking identifier for the trading action.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.tracking_id = {}

-- Size: Tracking Id
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.tracking_id.size = 13

-- Display: Tracking Id
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.tracking_id.display = function(value)
  return "Tracking Id: "..value
end

-- Dissect: Tracking Id
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.tracking_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.tracking_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.tracking_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.tracking_id, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NsmEquities NoiView AsciiItch 3.0.2013
-----------------------------------------------------------------------

-- ***********************************************************************
-- Ipo Quoting Period Update Message: Denotes the IPO release time for quotation and the IPO price
-- for the issue.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quoting_period_update_message = {}

-- Size: Ipo Quoting Period Update Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quoting_period_update_message.size =
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quotation_release_time.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quotation_release_qualifier.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_price.size

-- Display: Ipo Quoting Period Update Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quoting_period_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ipo Quoting Period Update Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quoting_period_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock.dissect(buffer, index, packet, parent)

  -- Ipo Quotation Release Time: Numeric
  index, ipo_quotation_release_time = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quotation_release_time.dissect(buffer, index, packet, parent)

  -- Ipo Quotation Release Qualifier: Alphanumeric
  index, ipo_quotation_release_qualifier = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quotation_release_qualifier.dissect(buffer, index, packet, parent)

  -- Ipo Price: Price
  index, ipo_price = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ipo Quoting Period Update Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quoting_period_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.ipo_quoting_period_update_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quoting_period_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quoting_period_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quoting_period_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cross Trade Message: Cross Trade message indicates that NASDAQ has completed its cross process
-- for a specific security.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_trade_message = {}

-- Size: Cross Trade Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_trade_message.size =
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.shares.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_price.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.match_number.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_type.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.tracking_id.size

-- Display: Cross Trade Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cross Trade Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Shares: Numeric
  index, shares = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.shares.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock.dissect(buffer, index, packet, parent)

  -- Cross Price: Price
  index, cross_price = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_price.dissect(buffer, index, packet, parent)

  -- Match Number: Numeric
  index, match_number = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.match_number.dissect(buffer, index, packet, parent)

  -- Cross Type: Alpha
  index, cross_type = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_type.dissect(buffer, index, packet, parent)

  -- Tracking Id: Alphanumeric
  index, tracking_id = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.tracking_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cross Trade Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.cross_trade_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Noii Message: NASDAQ disseminates NOII data in the minutes leading up to the NASDAQ Opening and
-- Closing Crosses as well as the IPO/Halt Crosses.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.noii_message = {}

-- Size: Noii Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.noii_message.size =
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.paired_shares.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.imbalance_shares.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.imbalance_direction.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.far_price.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.near_price.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_reference_price.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_type.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.price_variation_indicator.size

-- Display: Noii Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.noii_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Noii Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.noii_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Paired Shares: Numeric
  index, paired_shares = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.paired_shares.dissect(buffer, index, packet, parent)

  -- Imbalance Shares: Numeric
  index, imbalance_shares = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.imbalance_shares.dissect(buffer, index, packet, parent)

  -- Imbalance Direction: Alpha
  index, imbalance_direction = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.imbalance_direction.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock.dissect(buffer, index, packet, parent)

  -- Far Price: Price
  index, far_price = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.far_price.dissect(buffer, index, packet, parent)

  -- Near Price: Price
  index, near_price = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.near_price.dissect(buffer, index, packet, parent)

  -- Current Reference Price: Price
  index, current_reference_price = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_reference_price.dissect(buffer, index, packet, parent)

  -- Cross Type: Alpha
  index, cross_type = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_type.dissect(buffer, index, packet, parent)

  -- Price Variation Indicator: Alpha
  index, price_variation_indicator = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.price_variation_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Noii Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.noii_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.noii_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.noii_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.noii_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.noii_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reg Sho Restriction Message: Denotes the Reg SHO Short Sale Price Test Restriction status for the
-- issue at the time of the message dissemination.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_restriction_message = {}

-- Size: Reg Sho Restriction Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_restriction_message.size =
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_action.size

-- Display: Reg Sho Restriction Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_restriction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reg Sho Restriction Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_restriction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock.dissect(buffer, index, packet, parent)

  -- Reg Sho Action: Alpha
  index, reg_sho_action = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reg Sho Restriction Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_restriction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.reg_sho_restriction_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_restriction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_restriction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_restriction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Trading Action Message: NASDAQ uses this administrative message to indicate the current
-- trading status of a security to the trading community.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock_trading_action_message = {}

-- Size: Stock Trading Action Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock_trading_action_message.size =
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_trading_state.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reason.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.tracking_id.size

-- Display: Stock Trading Action Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Trading Action Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock.dissect(buffer, index, packet, parent)

  -- Current Trading State: Alphabetic
  index, current_trading_state = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.current_trading_state.dissect(buffer, index, packet, parent)

  -- Reason: Alphanumeric
  index, reason = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reason.dissect(buffer, index, packet, parent)

  -- Tracking Id: Alphanumeric
  index, tracking_id = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.tracking_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Trading Action Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.stock_trading_action_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Directory Message: At the start of each trading day, NASDAQ disseminates stock directory
-- messages for all active symbols.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock_directory_message = {}

-- Size: Stock Directory Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock_directory_message.size =
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.market_category.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.financial_status_indicator.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.round_lot_size.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.round_lots_only.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.issue_classification.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.issue_sub_type.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.authenticity.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.short_sale_threshold_indicator.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_flag.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.luld_reference_price_tier.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.etp_flag.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.etp_leverage_factor.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.inverse_indicator.size

-- Display: Stock Directory Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Directory Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock.dissect(buffer, index, packet, parent)

  -- Market Category: Alphanumeric
  index, market_category = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.market_category.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Alphanumeric
  index, financial_status_indicator = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Numeric
  index, round_lot_size = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.round_lot_size.dissect(buffer, index, packet, parent)

  -- Round Lots Only: Alphanumeric
  index, round_lots_only = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.round_lots_only.dissect(buffer, index, packet, parent)

  -- Issue Classification: Alphanumeric
  index, issue_classification = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.issue_classification.dissect(buffer, index, packet, parent)

  -- Issue Sub Type: Alphanumeric
  index, issue_sub_type = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.issue_sub_type.dissect(buffer, index, packet, parent)

  -- Authenticity: Alphanumeric
  index, authenticity = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.authenticity.dissect(buffer, index, packet, parent)

  -- Short Sale Threshold Indicator: Alphanumeric
  index, short_sale_threshold_indicator = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.short_sale_threshold_indicator.dissect(buffer, index, packet, parent)

  -- Ipo Flag: Alphanumeric
  index, ipo_flag = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_flag.dissect(buffer, index, packet, parent)

  -- Luld Reference Price Tier: Numeric
  index, luld_reference_price_tier = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.luld_reference_price_tier.dissect(buffer, index, packet, parent)

  -- Etp Flag: Alphanumeric
  index, etp_flag = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.etp_flag.dissect(buffer, index, packet, parent)

  -- Etp Leverage Factor: Numeric
  index, etp_leverage_factor = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.etp_leverage_factor.dissect(buffer, index, packet, parent)

  -- Inverse Indicator: Alphanumeric
  index, inverse_indicator = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.inverse_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Directory Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.stock_directory_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The system event message type is used to signal a market or data feed
-- handler event.

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.system_event_message = {}

-- Size: System Event Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.system_event_message.size =
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.event_code.size

-- Display: System Event Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Event Code: Alpha
  index, event_code = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.payload = {}

-- Dispatch: Payload
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.payload.dispatch = {
  ["S"] = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.system_event_message.dissect,
  ["R"] = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock_directory_message.dissect,
  ["H"] = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.stock_trading_action_message.dissect,
  ["Y"] = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.reg_sho_restriction_message.dissect,
  ["I"] = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.noii_message.dissect,
  ["Q"] = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.cross_trade_message.dissect,
  ["K"] = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.ipo_quoting_period_update_message.dissect,
}

-- Dissect: Payload
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_header = {}

-- Size: Message Header
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_header.size =
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.timestamp.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_type.size

-- Display: Message Header
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Ascii String
  index, timestamp = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.timestamp.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 7 values
  index, message_type = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.message_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Data: Mold Udp message data

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_data = {}

-- Calculate size of: Message Data
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_data.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_header.size

  -- Parse runtime size of: Payload
  local message_length = buffer(offset + index - 11, 2):le_uint()
  index = index + message_length - 9

  return index
end

-- Display: Message Data
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Data
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 7 branches
  index = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message Data
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.message_data, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_data.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp end of session

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.end_of_session = {}

-- Display: End Of Session
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Message Body: Branch

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_body = {}

-- Dispatch: Message Body
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_body.dispatch = {
  [0] = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.end_of_session.dissect,
}

-- Dissect: Message Body
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_body.dissect = function(buffer, offset, packet, parent, message_length)
  local dissect = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_body.dispatch[message_length]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Message Data
  return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_data.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Message

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message = {}

-- Read runtime size of: Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):le_uint()

  return message_length + 2
end

-- Display: Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.message_sequence_number, UInt64.new(nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_length.dissect(buffer, index, packet, parent)

  -- Message Body: Runtime Type with 2 branches
  index = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_body.dissect(buffer, index, packet, parent, message_length)

  return index
end

-- Dissect: Message
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.message, buffer(offset, 0))
    local current = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Mold Udp heartbeat

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.heartbeat = {}

-- Display: Heartbeat
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.messages = {}

-- Dispatch: Messages
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.messages.dispatch = {
  [0] = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.heartbeat.dissect,
}

-- Dissect: Messages
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.messages.dispatch[message_count]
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
    offset = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)

    -- End Of Session: the session ends here, nothing in the packet may follow it
    if message_length == 0 then
      if offset < buffer:len() then
        parent:add_tvb_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.experts.message_after_end_of_session, buffer(offset), "Message after the end of session: "..(buffer:len() - offset).." bytes follow it")
      elseif message_index < message_count then
        parent:add_proto_expert_info(omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.experts.message_after_end_of_session, "Message after the end of session: count states "..(message_count - message_index).." more")
      end
      break
    end
  end
end

-- ***********************************************************************
-- Packet Header

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.packet_header = {}

-- Size: Packet Header
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.packet_header.size =
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.session.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.sequence_number.size + 
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_count.size

-- Display: Packet Header
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Udp Packet

nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.packet = {}

-- Verify required size of Udp packet
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.packet_header.size
end

-- Dissect Packet
nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):le_uint()

  -- Messages: Runtime Type with 2 branches
  index = nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.init()
end

-- Dissector for Nasdaq NsmEquities NoiView AsciiItch 3.0.2013
function omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013, buffer(), omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.description, "("..buffer:len().." Bytes)")
  return nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NsmEquities NoiView AsciiItch 3.0.2013 (Udp)
local function omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013
  omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nasdaq NsmEquities NoiView AsciiItch 3.0.2013
omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013:register_heuristic("udp", omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013_udp_heuristic)

-- Register Nasdaq NsmEquities NoiView AsciiItch 3.0.2013 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_nsmequities_noiview_asciiitch_v3_0_2013)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 3.0.2013
--   Date: Friday, August 2, 2013
--   Specification: NOIViewSpecification.pdf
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
