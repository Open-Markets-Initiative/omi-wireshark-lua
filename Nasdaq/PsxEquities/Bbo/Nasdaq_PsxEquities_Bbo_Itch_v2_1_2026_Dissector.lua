-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq PsxEquities Bbo Itch 2.1.2026 Protocol
local omi_nasdaq_psxequities_bbo_itch_v2_1_2026 = Proto("Omi.Nasdaq.PsxEquities.Bbo.Itch.v2.1.2026", "Nasdaq PsxEquities Bbo Itch 2.1.2026")

-- Protocol table
local nasdaq_psxequities_bbo_itch_v2_1_2026 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq PsxEquities Bbo Itch 2.1.2026 Fields
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.authenticity = ProtoField.new("Authenticity", "nasdaq.psxequities.bbo.itch.v2.1.2026.authenticity", ftypes.STRING, nil, nil, nil, "Denotes if an issue or quoting participant record is set-up in NASDAQ systems in a live/production, test, or demo state. Please note that firms should only show live issues and quoting participants on public quotation displays.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.bbo_security_class = ProtoField.new("Bbo Security Class", "nasdaq.psxequities.bbo.itch.v2.1.2026.bbosecurityclass", ftypes.STRING, nil, nil, nil, "Indicates the primary listing market for the stock.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.best_bid_price = ProtoField.new("Best Bid Price", "nasdaq.psxequities.bbo.itch.v2.1.2026.bestbidprice", ftypes.DOUBLE, nil, nil, nil, "The highest price for market buy order(s) in the PSX system.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.best_bid_size = ProtoField.new("Best Bid Size", "nasdaq.psxequities.bbo.itch.v2.1.2026.bestbidsize", ftypes.UINT32, nil, nil, nil, "Denotes the aggregated number of shares available for display within the PSX market center system at the PSX best bid Price.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.best_offer_price = ProtoField.new("Best Offer Price", "nasdaq.psxequities.bbo.itch.v2.1.2026.bestofferprice", ftypes.DOUBLE, nil, nil, nil, "The lowest price for market sell order(s) in the PSX system.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.best_offer_size = ProtoField.new("Best Offer Size", "nasdaq.psxequities.bbo.itch.v2.1.2026.bestoffersize", ftypes.UINT32, nil, nil, nil, "Denotes the aggregated number of shares available for display within the PSX market center system at the PSX best Offer Price.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.breached_level = ProtoField.new("Breached Level", "nasdaq.psxequities.bbo.itch.v2.1.2026.breachedlevel", ftypes.STRING, nil, nil, nil, "Denotes the MWCB Level that was breached.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.current_trading_state = ProtoField.new("Current Trading State", "nasdaq.psxequities.bbo.itch.v2.1.2026.currenttradingstate", ftypes.STRING, nil, nil, nil, "Reflects the current trading state for the issue.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.etp_flag = ProtoField.new("Etp Flag", "nasdaq.psxequities.bbo.itch.v2.1.2026.etpflag", ftypes.STRING, nil, nil, nil, "Indicates whether the security is an exchange traded product (ETP)")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.etp_leverage_factor = ProtoField.new("Etp Leverage Factor", "nasdaq.psxequities.bbo.itch.v2.1.2026.etpleveragefactor", ftypes.UINT32, nil, nil, nil, "Leverage Factor is rounded to the nearest integer below, e.g. leverage factor 1 would represent leverage factors of 1 to 1.99. This field is used for LULD Tier I price band calculation purposes. ETP Leverage Factor currently not supported for Non-Nasdaq listed ETP’s.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.event_code = ProtoField.new("Event Code", "nasdaq.psxequities.bbo.itch.v2.1.2026.eventcode", ftypes.STRING, nil, nil, nil, "Denotes the type of event for which the message is being generated")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.financial_status_indicator = ProtoField.new("Financial Status Indicator", "nasdaq.psxequities.bbo.itch.v2.1.2026.financialstatusindicator", ftypes.STRING, nil, nil, nil, "For NASDAQ-listed issues, this field indicates when a firm is not in compliance with NASDAQ continued listing requirements.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.inverse_indicator = ProtoField.new("Inverse Indicator", "nasdaq.psxequities.bbo.itch.v2.1.2026.inverseindicator", ftypes.STRING, nil, nil, nil, "Indicates the directional relationship between the ETP and underlying index. Example: An ETP Leverage Factor of 3 and an Inverse value of ‘Y’ indicates the ETP will decrease by a value of 3.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.ipo_flag = ProtoField.new("Ipo Flag", "nasdaq.psxequities.bbo.itch.v2.1.2026.ipoflag", ftypes.STRING, nil, nil, nil, "Indicates if the NASDAQ security is set up for IPO release. This field is intended to help NASDAQ market participant firms comply with FINRA Rule 5131(b).")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.issue_classification = ProtoField.new("Issue Classification", "nasdaq.psxequities.bbo.itch.v2.1.2026.issueclassification", ftypes.STRING, nil, nil, nil, "Identifies the security class for the issue as assigned by NASDAQ. See Appendix for allowable values.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.issue_sub_type = ProtoField.new("Issue Sub Type", "nasdaq.psxequities.bbo.itch.v2.1.2026.issuesubtype", ftypes.STRING, nil, nil, nil, "Identifies the security sub-type for the issue as assigned by NASDAQ. See Appendix for allowable values.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.level_1 = ProtoField.new("Level 1", "nasdaq.psxequities.bbo.itch.v2.1.2026.level1", ftypes.DOUBLE, nil, nil, nil, "Denotes the MWCB Level 1 Value.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.level_2 = ProtoField.new("Level 2", "nasdaq.psxequities.bbo.itch.v2.1.2026.level2", ftypes.DOUBLE, nil, nil, nil, "Denotes the MWCB Level 2 Value.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.level_3 = ProtoField.new("Level 3", "nasdaq.psxequities.bbo.itch.v2.1.2026.level3", ftypes.DOUBLE, nil, nil, nil, "Denotes the MWCB Level 3 Value.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.luld_reference_price_tier = ProtoField.new("Luld Reference Price Tier", "nasdaq.psxequities.bbo.itch.v2.1.2026.luldreferencepricetier", ftypes.STRING, nil, nil, nil, "Indicates which Limit Up / Limit Down price band calculation parameter is to be used for the instrument.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.market_category = ProtoField.new("Market Category", "nasdaq.psxequities.bbo.itch.v2.1.2026.marketcategory", ftypes.STRING, nil, nil, nil, "Indicates Listing market or listing market tier for the issue")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.market_code = ProtoField.new("Market Code", "nasdaq.psxequities.bbo.itch.v2.1.2026.marketcode", ftypes.STRING)
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.message_count = ProtoField.new("Message Count", "nasdaq.psxequities.bbo.itch.v2.1.2026.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.message_length = ProtoField.new("Message Length", "nasdaq.psxequities.bbo.itch.v2.1.2026.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.message_type = ProtoField.new("Message Type", "nasdaq.psxequities.bbo.itch.v2.1.2026.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.operational_halt_action = ProtoField.new("Operational Halt Action", "nasdaq.psxequities.bbo.itch.v2.1.2026.operationalhaltaction", ftypes.STRING, nil, nil, nil, "Indicates the current operational halting status of the identified market")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.reason = ProtoField.new("Reason", "nasdaq.psxequities.bbo.itch.v2.1.2026.reason", ftypes.STRING, nil, nil, nil, "Reflects the Market Ops or MarketWatch code for the trading state change.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.reg_sho_action = ProtoField.new("Reg Sho Action", "nasdaq.psxequities.bbo.itch.v2.1.2026.regshoaction", ftypes.STRING, nil, nil, nil, "Denotes the Reg SHO Short Sale Price Test Restriction status for the issue at the time of the message dissemination")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.round_lot_size = ProtoField.new("Round Lot Size", "nasdaq.psxequities.bbo.itch.v2.1.2026.roundlotsize", ftypes.UINT32, nil, nil, nil, "Denotes the number of shares that represent a round lot for the issue")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.round_lots_only = ProtoField.new("Round Lots Only", "nasdaq.psxequities.bbo.itch.v2.1.2026.roundlotsonly", ftypes.STRING, nil, nil, nil, "Indicates if NASDAQ system limits order entry for issue")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.security_class = ProtoField.new("Security Class", "nasdaq.psxequities.bbo.itch.v2.1.2026.securityclass", ftypes.STRING, nil, nil, nil, "Indicates the primary listing market for the issue.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.psxequities.bbo.itch.v2.1.2026.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.session = ProtoField.new("Session", "nasdaq.psxequities.bbo.itch.v2.1.2026.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.short_sale_threshold_indicator = ProtoField.new("Short Sale Threshold Indicator", "nasdaq.psxequities.bbo.itch.v2.1.2026.shortsalethresholdindicator", ftypes.STRING, nil, nil, nil, "Indicates if a security is subject to mandatory close-out of short sales under SEC Rule 203(b)(3).")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.stock = ProtoField.new("Stock", "nasdaq.psxequities.bbo.itch.v2.1.2026.stock", ftypes.STRING, nil, nil, nil, "Denotes the security symbol for the issue in the NASDAQ execution system.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.psxequities.bbo.itch.v2.1.2026.timestamp", ftypes.UINT64, nil, nil, nil, "Nanoseconds since midnight.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.tracking_number = ProtoField.new("Tracking Number", "nasdaq.psxequities.bbo.itch.v2.1.2026.trackingnumber", ftypes.UINT16, nil, nil, nil, "NASDAQ internal tracking number")

-- Nasdaq PsxEquities Bbo Itch 2.1.2026 Framing
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.message = ProtoField.new("Message", "nasdaq.psxequities.bbo.itch.v2.1.2026.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.message_header = ProtoField.new("Message Header", "nasdaq.psxequities.bbo.itch.v2.1.2026.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.packet = ProtoField.new("Packet", "nasdaq.psxequities.bbo.itch.v2.1.2026.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.psxequities.bbo.itch.v2.1.2026.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- Nasdaq PsxEquities Bbo 2.1.2026 Session Messages
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.psxequities.bbo.itch.v2.1.2026.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.psxequities.bbo.itch.v2.1.2026.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- Nasdaq PsxEquities Bbo 2.1.2026 Application Messages
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.mwcb_decline_level_message = ProtoField.new("Mwcb Decline Level Message", "nasdaq.psxequities.bbo.itch.v2.1.2026.mwcbdeclinelevelmessage", ftypes.STRING, nil, nil, nil, "Informs data recipients what the daily MWCB breach points are set to for the current trading day.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.mwcb_status_message = ProtoField.new("Mwcb Status Message", "nasdaq.psxequities.bbo.itch.v2.1.2026.mwcbstatusmessage", ftypes.STRING, nil, nil, nil, "Informs data recipients when a MWCB has breached one of the established levels")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.operational_halt_message = ProtoField.new("Operational Halt Message", "nasdaq.psxequities.bbo.itch.v2.1.2026.operationalhaltmessage", ftypes.STRING, nil, nil, nil, "Nasdaq uses this administrative message to indicate the current trading status of the three market centers operated by Nasdaq.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.quotation_message = ProtoField.new("Quotation Message", "nasdaq.psxequities.bbo.itch.v2.1.2026.quotationmessage", ftypes.STRING, nil, nil, nil, "PSX BBO will broadcast a real-time update every time that the exchange’s best bid and offer quote is updated during the trading day.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.reg_sho_short_sale_price_test_restricted_indicator_message = ProtoField.new("Reg Sho Short Sale Price Test Restricted Indicator Message", "nasdaq.psxequities.bbo.itch.v2.1.2026.regshoshortsalepricetestrestrictedindicatormessage", ftypes.STRING, nil, nil, nil, "Nasdaq processes orders based on the most Reg SHO Restriction status value.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.stock_directory_message = ProtoField.new("Stock Directory Message", "nasdaq.psxequities.bbo.itch.v2.1.2026.stockdirectorymessage", ftypes.STRING, nil, nil, nil, "Market data vendors should process this message to populate the Financial Status Indicator (required display field) and the Market Category (recommended display field) for Nasdaq-listed issues.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.stock_trading_action_message = ProtoField.new("Stock Trading Action Message", "nasdaq.psxequities.bbo.itch.v2.1.2026.stocktradingactionmessage", ftypes.STRING, nil, nil, nil, "Nasdaq uses this administrative message to indicate the current trading status of a security to the trading community.")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.psxequities.bbo.itch.v2.1.2026.systemeventmessage", ftypes.STRING, nil, nil, nil, "Used to signal key market or data feed control events")

-- Nasdaq PsxEquities Bbo Itch 2.1.2026 Generated Fields
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.message_index = ProtoField.new("Message Index", "nasdaq.psxequities.bbo.itch.v2.1.2026.messageindex", ftypes.UINT16)
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.psxequities.bbo.itch.v2.1.2026.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Nasdaq PsxEquities Bbo Itch 2.1.2026 Formatting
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
nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq PsxEquities Bbo Itch 2.1.2026 Element Dissection Options
show.structs = true
show.headers = true
show.application_messages = true
show.indexes = true
show.sequences = true

-- Register Nasdaq PsxEquities Bbo Itch 2.1.2026 Show Options
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_psxequities_bbo_itch_v2_1_2026.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_psxequities_bbo_itch_v2_1_2026.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_psxequities_bbo_itch_v2_1_2026.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_psxequities_bbo_itch_v2_1_2026.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_psxequities_bbo_itch_v2_1_2026.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_psxequities_bbo_itch_v2_1_2026.prefs.show_headers then
    show.headers = omi_nasdaq_psxequities_bbo_itch_v2_1_2026.prefs.show_headers
  end
  if show.structs ~= omi_nasdaq_psxequities_bbo_itch_v2_1_2026.prefs.show_structs then
    show.structs = omi_nasdaq_psxequities_bbo_itch_v2_1_2026.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_psxequities_bbo_itch_v2_1_2026.prefs.show_indexes then
    show.indexes = omi_nasdaq_psxequities_bbo_itch_v2_1_2026.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_psxequities_bbo_itch_v2_1_2026.prefs.show_sequences then
    show.sequences = omi_nasdaq_psxequities_bbo_itch_v2_1_2026.prefs.show_sequences
  end
  if nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp_format ~= omi_nasdaq_psxequities_bbo_itch_v2_1_2026.prefs.timestamp_format then
    nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp_format = omi_nasdaq_psxequities_bbo_itch_v2_1_2026.prefs.timestamp_format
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
-- Nasdaq PsxEquities Bbo Itch 2.1.2026 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Authenticity: Denotes if an issue or quoting participant record is set-up in NASDAQ systems in a
-- live/production, test, or demo state. Please note that firms should only show live issues and
-- quoting participants on public quotation displays.

nasdaq_psxequities_bbo_itch_v2_1_2026.authenticity = {}

-- Size: Authenticity
nasdaq_psxequities_bbo_itch_v2_1_2026.authenticity.size = 1

-- Parse: Authenticity
nasdaq_psxequities_bbo_itch_v2_1_2026.authenticity.parse = TvbRange.string

-- Display: Authenticity
nasdaq_psxequities_bbo_itch_v2_1_2026.authenticity.labels = {
  ["P"] = "Authenticity: Live Production (P)",
  ["T"] = "Authenticity: Test (T)",
}

nasdaq_psxequities_bbo_itch_v2_1_2026.authenticity.display = function(value)
  return nasdaq_psxequities_bbo_itch_v2_1_2026.authenticity.labels[value] or "Authenticity: Unknown("..value..")"
end

-- Dissect: Authenticity
nasdaq_psxequities_bbo_itch_v2_1_2026.authenticity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.authenticity.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.authenticity.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.authenticity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.authenticity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bbo Security Class: Indicates the primary listing market for the stock.

nasdaq_psxequities_bbo_itch_v2_1_2026.bbo_security_class = {}

-- Size: Bbo Security Class
nasdaq_psxequities_bbo_itch_v2_1_2026.bbo_security_class.size = 1

-- Parse: Bbo Security Class
nasdaq_psxequities_bbo_itch_v2_1_2026.bbo_security_class.parse = TvbRange.string

-- Display: Bbo Security Class
nasdaq_psxequities_bbo_itch_v2_1_2026.bbo_security_class.labels = {
  ["Q"] = "Bbo Security Class: Nasdaq Listed Issue (Q)",
  ["N"] = "Bbo Security Class: Nyse (N)",
  ["A"] = "Bbo Security Class: Nyse American (A)",
  ["P"] = "Bbo Security Class: Nyse Arca (P)",
  ["M"] = "Bbo Security Class: Nyse Texas (M)",
  ["Z"] = "Bbo Security Class: Bats (Z)",
  ["V"] = "Bbo Security Class: Investors Exchange Llc (V)",
}

nasdaq_psxequities_bbo_itch_v2_1_2026.bbo_security_class.display = function(value)
  return nasdaq_psxequities_bbo_itch_v2_1_2026.bbo_security_class.labels[value] or "Bbo Security Class: Unknown("..value..")"
end

-- Dissect: Bbo Security Class
nasdaq_psxequities_bbo_itch_v2_1_2026.bbo_security_class.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.bbo_security_class.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.bbo_security_class.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.bbo_security_class.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.bbo_security_class, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Price: The highest price for market buy order(s) in the PSX system.

nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_price = {}

-- Size: Best Bid Price
nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_price.size = 4

-- Parse: Best Bid Price
nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_price.parse = TvbRange.uint

-- Display: Best Bid Price
nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_price.display = function(value)
  return "Best Bid Price: "..value
end

-- Translate: Best Bid Price
nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Best Bid Price
nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_price.parse(range)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_price.translate(raw)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.best_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Size: Denotes the aggregated number of shares available for display within the PSX
-- market center system at the PSX best bid Price.

nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_size = {}

-- Size: Best Bid Size
nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_size.size = 4

-- Parse: Best Bid Size
nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_size.parse = TvbRange.uint

-- Display: Best Bid Size
nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_size.display = function(value)
  return "Best Bid Size: "..value
end

-- Dissect: Best Bid Size
nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_size.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_size.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.best_bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Price: The lowest price for market sell order(s) in the PSX system.

nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_price = {}

-- Size: Best Offer Price
nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_price.size = 4

-- Parse: Best Offer Price
nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_price.parse = TvbRange.uint

-- Display: Best Offer Price
nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_price.display = function(value)
  return "Best Offer Price: "..value
end

-- Translate: Best Offer Price
nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Best Offer Price
nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_price.parse(range)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_price.translate(raw)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.best_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Size: Denotes the aggregated number of shares available for display within the PSX
-- market center system at the PSX best Offer Price.

nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_size = {}

-- Size: Best Offer Size
nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_size.size = 4

-- Parse: Best Offer Size
nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_size.parse = TvbRange.uint

-- Display: Best Offer Size
nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_size.display = function(value)
  return "Best Offer Size: "..value
end

-- Dissect: Best Offer Size
nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_size.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_size.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.best_offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Breached Level: Denotes the MWCB Level that was breached.

nasdaq_psxequities_bbo_itch_v2_1_2026.breached_level = {}

-- Size: Breached Level
nasdaq_psxequities_bbo_itch_v2_1_2026.breached_level.size = 1

-- Parse: Breached Level
nasdaq_psxequities_bbo_itch_v2_1_2026.breached_level.parse = TvbRange.string

-- Display: Breached Level
nasdaq_psxequities_bbo_itch_v2_1_2026.breached_level.labels = {
  ["1"] = "Breached Level: Level 1 (1)",
  ["2"] = "Breached Level: Level 2 (2)",
  ["3"] = "Breached Level: Level 3 (3)",
}

nasdaq_psxequities_bbo_itch_v2_1_2026.breached_level.display = function(value)
  return nasdaq_psxequities_bbo_itch_v2_1_2026.breached_level.labels[value] or "Breached Level: Unknown("..value..")"
end

-- Dissect: Breached Level
nasdaq_psxequities_bbo_itch_v2_1_2026.breached_level.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.breached_level.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.breached_level.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.breached_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.breached_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Trading State: Reflects the current trading state for the issue.

nasdaq_psxequities_bbo_itch_v2_1_2026.current_trading_state = {}

-- Size: Current Trading State
nasdaq_psxequities_bbo_itch_v2_1_2026.current_trading_state.size = 1

-- Parse: Current Trading State
nasdaq_psxequities_bbo_itch_v2_1_2026.current_trading_state.parse = TvbRange.string

-- Display: Current Trading State
nasdaq_psxequities_bbo_itch_v2_1_2026.current_trading_state.labels = {
  ["H"] = "Current Trading State: Halted (H)",
  ["P"] = "Current Trading State: Paused (P)",
  ["Q"] = "Current Trading State: Quotation Only Period (Q)",
  ["T"] = "Current Trading State: Trading (T)",
}

nasdaq_psxequities_bbo_itch_v2_1_2026.current_trading_state.display = function(value)
  return nasdaq_psxequities_bbo_itch_v2_1_2026.current_trading_state.labels[value] or "Current Trading State: Unknown("..value..")"
end

-- Dissect: Current Trading State
nasdaq_psxequities_bbo_itch_v2_1_2026.current_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.current_trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.current_trading_state.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.current_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.current_trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Etp Flag: Indicates whether the security is an exchange traded product (ETP)

nasdaq_psxequities_bbo_itch_v2_1_2026.etp_flag = {}

-- Size: Etp Flag
nasdaq_psxequities_bbo_itch_v2_1_2026.etp_flag.size = 1

-- Parse: Etp Flag
nasdaq_psxequities_bbo_itch_v2_1_2026.etp_flag.parse = TvbRange.string

-- Display: Etp Flag
nasdaq_psxequities_bbo_itch_v2_1_2026.etp_flag.display = function(value)
  if value == "Y" then
    return "Etp Flag: Etp (Y)"
  end
  if value == "N" then
    return "Etp Flag: Not Etp (N)"
  end
  if value == " " then
    return "Etp Flag: Na (<whitespace>)"
  end

  return "Etp Flag: Unknown("..value..")"
end

-- Dissect: Etp Flag
nasdaq_psxequities_bbo_itch_v2_1_2026.etp_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.etp_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.etp_flag.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.etp_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.etp_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Etp Leverage Factor: Leverage Factor is rounded to the nearest integer below, e.g. leverage
-- factor 1 would represent leverage factors of 1 to 1.99. This field is used for LULD Tier I price
-- band calculation purposes. ETP Leverage Factor currently not supported for Non-Nasdaq listed
-- ETP’s.

nasdaq_psxequities_bbo_itch_v2_1_2026.etp_leverage_factor = {}

-- Size: Etp Leverage Factor
nasdaq_psxequities_bbo_itch_v2_1_2026.etp_leverage_factor.size = 4

-- Parse: Etp Leverage Factor
nasdaq_psxequities_bbo_itch_v2_1_2026.etp_leverage_factor.parse = TvbRange.uint

-- Display: Etp Leverage Factor
nasdaq_psxequities_bbo_itch_v2_1_2026.etp_leverage_factor.display = function(value)
  return "Etp Leverage Factor: "..value
end

-- Dissect: Etp Leverage Factor
nasdaq_psxequities_bbo_itch_v2_1_2026.etp_leverage_factor.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.etp_leverage_factor.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.etp_leverage_factor.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.etp_leverage_factor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.etp_leverage_factor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: Denotes the type of event for which the message is being generated

nasdaq_psxequities_bbo_itch_v2_1_2026.event_code = {}

-- Size: Event Code
nasdaq_psxequities_bbo_itch_v2_1_2026.event_code.size = 1

-- Parse: Event Code
nasdaq_psxequities_bbo_itch_v2_1_2026.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_psxequities_bbo_itch_v2_1_2026.event_code.labels = {
  ["o"] = "Event Code: Start Of Gth Transmissions (o)",
  ["O"] = "Event Code: Start Of Primary Transmissions (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Market Hours (Q)",
  ["M"] = "Event Code: End Of Market Hours (M)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
}

nasdaq_psxequities_bbo_itch_v2_1_2026.event_code.display = function(value)
  return nasdaq_psxequities_bbo_itch_v2_1_2026.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_psxequities_bbo_itch_v2_1_2026.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.event_code.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Status Indicator: For NASDAQ-listed issues, this field indicates when a firm is not in
-- compliance with NASDAQ continued listing requirements.

nasdaq_psxequities_bbo_itch_v2_1_2026.financial_status_indicator = {}

-- Size: Financial Status Indicator
nasdaq_psxequities_bbo_itch_v2_1_2026.financial_status_indicator.size = 1

-- Parse: Financial Status Indicator
nasdaq_psxequities_bbo_itch_v2_1_2026.financial_status_indicator.parse = TvbRange.string

-- Display: Financial Status Indicator
nasdaq_psxequities_bbo_itch_v2_1_2026.financial_status_indicator.display = function(value)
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
    return "Financial Status Indicator: Creations And Redemptions Suspended (C)"
  end
  if value == "N" then
    return "Financial Status Indicator: Normal (N)"
  end
  if value == " " then
    return "Financial Status Indicator: Na (<whitespace>)"
  end

  return "Financial Status Indicator: Unknown("..value..")"
end

-- Dissect: Financial Status Indicator
nasdaq_psxequities_bbo_itch_v2_1_2026.financial_status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.financial_status_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.financial_status_indicator.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.financial_status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.financial_status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inverse Indicator: Indicates the directional relationship between the ETP and underlying index.
-- Example: An ETP Leverage Factor of 3 and an Inverse value of ‘Y’ indicates the ETP will decrease
-- by a value of 3.

nasdaq_psxequities_bbo_itch_v2_1_2026.inverse_indicator = {}

-- Size: Inverse Indicator
nasdaq_psxequities_bbo_itch_v2_1_2026.inverse_indicator.size = 1

-- Parse: Inverse Indicator
nasdaq_psxequities_bbo_itch_v2_1_2026.inverse_indicator.parse = TvbRange.string

-- Display: Inverse Indicator
nasdaq_psxequities_bbo_itch_v2_1_2026.inverse_indicator.labels = {
  ["Y"] = "Inverse Indicator: Inverse Etp (Y)",
  ["N"] = "Inverse Indicator: Not Inverse Etp (N)",
}

nasdaq_psxequities_bbo_itch_v2_1_2026.inverse_indicator.display = function(value)
  return nasdaq_psxequities_bbo_itch_v2_1_2026.inverse_indicator.labels[value] or "Inverse Indicator: Unknown("..value..")"
end

-- Dissect: Inverse Indicator
nasdaq_psxequities_bbo_itch_v2_1_2026.inverse_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.inverse_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.inverse_indicator.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.inverse_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.inverse_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Flag: Indicates if the NASDAQ security is set up for IPO release. This field is intended to
-- help NASDAQ market participant firms comply with FINRA Rule 5131(b).

nasdaq_psxequities_bbo_itch_v2_1_2026.ipo_flag = {}

-- Size: Ipo Flag
nasdaq_psxequities_bbo_itch_v2_1_2026.ipo_flag.size = 1

-- Parse: Ipo Flag
nasdaq_psxequities_bbo_itch_v2_1_2026.ipo_flag.parse = TvbRange.string

-- Display: Ipo Flag
nasdaq_psxequities_bbo_itch_v2_1_2026.ipo_flag.display = function(value)
  if value == "Y" then
    return "Ipo Flag: New IPO Security (Y)"
  end
  if value == "N" then
    return "Ipo Flag: Not New IPO Security (N)"
  end
  if value == "Z" then
    return "Ipo Flag: Non Ipo New Listed Security (Z)"
  end
  if value == " " then
    return "Ipo Flag: Na (<whitespace>)"
  end

  return "Ipo Flag: Unknown("..value..")"
end

-- Dissect: Ipo Flag
nasdaq_psxequities_bbo_itch_v2_1_2026.ipo_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.ipo_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.ipo_flag.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.ipo_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.ipo_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Classification: Identifies the security class for the issue as assigned by NASDAQ. See
-- Appendix for allowable values.

nasdaq_psxequities_bbo_itch_v2_1_2026.issue_classification = {}

-- Size: Issue Classification
nasdaq_psxequities_bbo_itch_v2_1_2026.issue_classification.size = 1

-- Parse: Issue Classification
nasdaq_psxequities_bbo_itch_v2_1_2026.issue_classification.parse = TvbRange.string

-- Display: Issue Classification
nasdaq_psxequities_bbo_itch_v2_1_2026.issue_classification.display = function(value)
  return "Issue Classification: "..value
end

-- Dissect: Issue Classification
nasdaq_psxequities_bbo_itch_v2_1_2026.issue_classification.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.issue_classification.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.issue_classification.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.issue_classification.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.issue_classification, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Sub Type: Identifies the security sub-type for the issue as assigned by NASDAQ. See
-- Appendix for allowable values.

nasdaq_psxequities_bbo_itch_v2_1_2026.issue_sub_type = {}

-- Size: Issue Sub Type
nasdaq_psxequities_bbo_itch_v2_1_2026.issue_sub_type.size = 2

-- Display: Issue Sub Type
nasdaq_psxequities_bbo_itch_v2_1_2026.issue_sub_type.display = function(value)
  return "Issue Sub Type: "..value
end

-- Dissect: Issue Sub Type
nasdaq_psxequities_bbo_itch_v2_1_2026.issue_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.issue_sub_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.issue_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.issue_sub_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Level 1: Denotes the MWCB Level 1 Value.

nasdaq_psxequities_bbo_itch_v2_1_2026.level_1 = {}

-- Size: Level 1
nasdaq_psxequities_bbo_itch_v2_1_2026.level_1.size = 8

-- Parse: Level 1
nasdaq_psxequities_bbo_itch_v2_1_2026.level_1.parse = TvbRange.uint64

-- Display: Level 1
nasdaq_psxequities_bbo_itch_v2_1_2026.level_1.display = function(value)
  return "Level 1: "..value
end

-- Translate: Level 1
nasdaq_psxequities_bbo_itch_v2_1_2026.level_1.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Level 1
nasdaq_psxequities_bbo_itch_v2_1_2026.level_1.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.level_1.size
  local range = buffer(offset, length)
  local raw = nasdaq_psxequities_bbo_itch_v2_1_2026.level_1.parse(range)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.level_1.translate(raw)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.level_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.level_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Level 2: Denotes the MWCB Level 2 Value.

nasdaq_psxequities_bbo_itch_v2_1_2026.level_2 = {}

-- Size: Level 2
nasdaq_psxequities_bbo_itch_v2_1_2026.level_2.size = 8

-- Parse: Level 2
nasdaq_psxequities_bbo_itch_v2_1_2026.level_2.parse = TvbRange.uint64

-- Display: Level 2
nasdaq_psxequities_bbo_itch_v2_1_2026.level_2.display = function(value)
  return "Level 2: "..value
end

-- Translate: Level 2
nasdaq_psxequities_bbo_itch_v2_1_2026.level_2.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Level 2
nasdaq_psxequities_bbo_itch_v2_1_2026.level_2.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.level_2.size
  local range = buffer(offset, length)
  local raw = nasdaq_psxequities_bbo_itch_v2_1_2026.level_2.parse(range)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.level_2.translate(raw)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.level_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.level_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Level 3: Denotes the MWCB Level 3 Value.

nasdaq_psxequities_bbo_itch_v2_1_2026.level_3 = {}

-- Size: Level 3
nasdaq_psxequities_bbo_itch_v2_1_2026.level_3.size = 8

-- Parse: Level 3
nasdaq_psxequities_bbo_itch_v2_1_2026.level_3.parse = TvbRange.uint64

-- Display: Level 3
nasdaq_psxequities_bbo_itch_v2_1_2026.level_3.display = function(value)
  return "Level 3: "..value
end

-- Translate: Level 3
nasdaq_psxequities_bbo_itch_v2_1_2026.level_3.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Level 3
nasdaq_psxequities_bbo_itch_v2_1_2026.level_3.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.level_3.size
  local range = buffer(offset, length)
  local raw = nasdaq_psxequities_bbo_itch_v2_1_2026.level_3.parse(range)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.level_3.translate(raw)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.level_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.level_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luld Reference Price Tier: Indicates which Limit Up / Limit Down price band calculation parameter
-- is to be used for the instrument.

nasdaq_psxequities_bbo_itch_v2_1_2026.luld_reference_price_tier = {}

-- Size: Luld Reference Price Tier
nasdaq_psxequities_bbo_itch_v2_1_2026.luld_reference_price_tier.size = 1

-- Parse: Luld Reference Price Tier
nasdaq_psxequities_bbo_itch_v2_1_2026.luld_reference_price_tier.parse = TvbRange.string

-- Display: Luld Reference Price Tier
nasdaq_psxequities_bbo_itch_v2_1_2026.luld_reference_price_tier.display = function(value)
  if value == "1" then
    return "Luld Reference Price Tier: Tier 1 (1)"
  end
  if value == "2" then
    return "Luld Reference Price Tier: Tier 2 (2)"
  end
  if value == " " then
    return "Luld Reference Price Tier: Na (<whitespace>)"
  end

  return "Luld Reference Price Tier: Unknown("..value..")"
end

-- Dissect: Luld Reference Price Tier
nasdaq_psxequities_bbo_itch_v2_1_2026.luld_reference_price_tier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.luld_reference_price_tier.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.luld_reference_price_tier.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.luld_reference_price_tier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.luld_reference_price_tier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Category: Indicates Listing market or listing market tier for the issue

nasdaq_psxequities_bbo_itch_v2_1_2026.market_category = {}

-- Size: Market Category
nasdaq_psxequities_bbo_itch_v2_1_2026.market_category.size = 1

-- Parse: Market Category
nasdaq_psxequities_bbo_itch_v2_1_2026.market_category.parse = TvbRange.string

-- Display: Market Category
nasdaq_psxequities_bbo_itch_v2_1_2026.market_category.display = function(value)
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
    return "Market Category: Nyse (N)"
  end
  if value == "A" then
    return "Market Category: Nyse American (A)"
  end
  if value == "P" then
    return "Market Category: Nyse Arca (P)"
  end
  if value == "M" then
    return "Market Category: Nyse Texas (M)"
  end
  if value == "Z" then
    return "Market Category: Bats Bzx (Z)"
  end
  if value == "V" then
    return "Market Category: Investors Exchange Llc (V)"
  end
  if value == "F" then
    return "Market Category: Texas Exchange (F)"
  end
  if value == " " then
    return "Market Category: Na (<whitespace>)"
  end

  return "Market Category: Unknown("..value..")"
end

-- Dissect: Market Category
nasdaq_psxequities_bbo_itch_v2_1_2026.market_category.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.market_category.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.market_category.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.market_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.market_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Code

nasdaq_psxequities_bbo_itch_v2_1_2026.market_code = {}

-- Size: Market Code
nasdaq_psxequities_bbo_itch_v2_1_2026.market_code.size = 1

-- Parse: Market Code
nasdaq_psxequities_bbo_itch_v2_1_2026.market_code.parse = TvbRange.string

-- Display: Market Code
nasdaq_psxequities_bbo_itch_v2_1_2026.market_code.labels = {
  ["Q"] = "Market Code: Nasdaq (Q)",
  ["B"] = "Market Code: Bx (B)",
  ["X"] = "Market Code: Psx (X)",
}

nasdaq_psxequities_bbo_itch_v2_1_2026.market_code.display = function(value)
  return nasdaq_psxequities_bbo_itch_v2_1_2026.market_code.labels[value] or "Market Code: Unknown("..value..")"
end

-- Dissect: Market Code
nasdaq_psxequities_bbo_itch_v2_1_2026.market_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.market_code.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.market_code.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.market_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.market_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_psxequities_bbo_itch_v2_1_2026.message_count = {}

-- Size: Message Count
nasdaq_psxequities_bbo_itch_v2_1_2026.message_count.size = 2

-- Parse: Message Count
nasdaq_psxequities_bbo_itch_v2_1_2026.message_count.parse = TvbRange.uint

-- Display: Message Count
nasdaq_psxequities_bbo_itch_v2_1_2026.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_psxequities_bbo_itch_v2_1_2026.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.message_count.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_psxequities_bbo_itch_v2_1_2026.message_length = {}

-- Size: Message Length
nasdaq_psxequities_bbo_itch_v2_1_2026.message_length.size = 2

-- Parse: Message Length
nasdaq_psxequities_bbo_itch_v2_1_2026.message_length.parse = TvbRange.uint

-- Display: Message Length
nasdaq_psxequities_bbo_itch_v2_1_2026.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_psxequities_bbo_itch_v2_1_2026.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.message_length.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_psxequities_bbo_itch_v2_1_2026.message_type = {}

-- Size: Message Type
nasdaq_psxequities_bbo_itch_v2_1_2026.message_type.size = 1

-- Parse: Message Type
nasdaq_psxequities_bbo_itch_v2_1_2026.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_psxequities_bbo_itch_v2_1_2026.message_type.labels = {
  ["S"] = "Message Type: System Event Message (S)",
  ["R"] = "Message Type: Stock Directory Message (R)",
  ["H"] = "Message Type: Stock Trading Action Message (H)",
  ["Y"] = "Message Type: Reg Sho Short Sale Price Test Restricted Indicator Message (Y)",
  ["V"] = "Message Type: Mwcb Decline Level Message (V)",
  ["W"] = "Message Type: Mwcb Status Message (W)",
  ["h"] = "Message Type: Operational Halt Message (h)",
  ["Q"] = "Message Type: Quotation Message (Q)",
}

nasdaq_psxequities_bbo_itch_v2_1_2026.message_type.display = function(value)
  return nasdaq_psxequities_bbo_itch_v2_1_2026.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_psxequities_bbo_itch_v2_1_2026.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.message_type.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Operational Halt Action: Indicates the current operational halting status of the identified
-- market

nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_action = {}

-- Size: Operational Halt Action
nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_action.size = 1

-- Parse: Operational Halt Action
nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_action.parse = TvbRange.string

-- Display: Operational Halt Action
nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_action.labels = {
  ["H"] = "Operational Halt Action: Halted (H)",
  ["T"] = "Operational Halt Action: Resumed (T)",
}

nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_action.display = function(value)
  return nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_action.labels[value] or "Operational Halt Action: Unknown("..value..")"
end

-- Dissect: Operational Halt Action
nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_action.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_action.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_action.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.operational_halt_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: Reflects the Market Ops or MarketWatch code for the trading state change.

nasdaq_psxequities_bbo_itch_v2_1_2026.reason = {}

-- Size: Reason
nasdaq_psxequities_bbo_itch_v2_1_2026.reason.size = 4

-- Display: Reason
nasdaq_psxequities_bbo_itch_v2_1_2026.reason.display = function(value)
  return "Reason: "..value
end

-- Dissect: Reason
nasdaq_psxequities_bbo_itch_v2_1_2026.reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reg Sho Action: Denotes the Reg SHO Short Sale Price Test Restriction status for the issue at the
-- time of the message dissemination

nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_action = {}

-- Size: Reg Sho Action
nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_action.size = 1

-- Parse: Reg Sho Action
nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_action.parse = TvbRange.string

-- Display: Reg Sho Action
nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_action.labels = {
  ["0"] = "Reg Sho Action: No Price Test (0)",
  ["1"] = "Reg Sho Action: Reg Sho Short Sale Price Test Restriction (1)",
  ["2"] = "Reg Sho Action: Test Restriction Remains (2)",
}

nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_action.display = function(value)
  return nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_action.labels[value] or "Reg Sho Action: Unknown("..value..")"
end

-- Dissect: Reg Sho Action
nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_action.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_action.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_action.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.reg_sho_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Denotes the number of shares that represent a round lot for the issue

nasdaq_psxequities_bbo_itch_v2_1_2026.round_lot_size = {}

-- Size: Round Lot Size
nasdaq_psxequities_bbo_itch_v2_1_2026.round_lot_size.size = 4

-- Parse: Round Lot Size
nasdaq_psxequities_bbo_itch_v2_1_2026.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
nasdaq_psxequities_bbo_itch_v2_1_2026.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
nasdaq_psxequities_bbo_itch_v2_1_2026.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.round_lot_size.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.round_lot_size.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lots Only: Indicates if NASDAQ system limits order entry for issue

nasdaq_psxequities_bbo_itch_v2_1_2026.round_lots_only = {}

-- Size: Round Lots Only
nasdaq_psxequities_bbo_itch_v2_1_2026.round_lots_only.size = 1

-- Parse: Round Lots Only
nasdaq_psxequities_bbo_itch_v2_1_2026.round_lots_only.parse = TvbRange.string

-- Display: Round Lots Only
nasdaq_psxequities_bbo_itch_v2_1_2026.round_lots_only.labels = {
  ["Y"] = "Round Lots Only: Round Lots Only (Y)",
  ["N"] = "Round Lots Only: Odd Mixed Allowed (N)",
}

nasdaq_psxequities_bbo_itch_v2_1_2026.round_lots_only.display = function(value)
  return nasdaq_psxequities_bbo_itch_v2_1_2026.round_lots_only.labels[value] or "Round Lots Only: Unknown("..value..")"
end

-- Dissect: Round Lots Only
nasdaq_psxequities_bbo_itch_v2_1_2026.round_lots_only.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.round_lots_only.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.round_lots_only.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.round_lots_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.round_lots_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Class: Indicates the primary listing market for the issue.

nasdaq_psxequities_bbo_itch_v2_1_2026.security_class = {}

-- Size: Security Class
nasdaq_psxequities_bbo_itch_v2_1_2026.security_class.size = 1

-- Parse: Security Class
nasdaq_psxequities_bbo_itch_v2_1_2026.security_class.parse = TvbRange.string

-- Display: Security Class
nasdaq_psxequities_bbo_itch_v2_1_2026.security_class.labels = {
  ["Q"] = "Security Class: Nasdaq Listed Issue (Q)",
  ["N"] = "Security Class: Nyse (N)",
  ["A"] = "Security Class: Nyse American (A)",
  ["P"] = "Security Class: Nyse Arca (P)",
  ["M"] = "Security Class: Nyse Texas (M)",
  ["Z"] = "Security Class: Bats (Z)",
  ["V"] = "Security Class: Iexg (V)",
}

nasdaq_psxequities_bbo_itch_v2_1_2026.security_class.display = function(value)
  return nasdaq_psxequities_bbo_itch_v2_1_2026.security_class.labels[value] or "Security Class: Unknown("..value..")"
end

-- Dissect: Security Class
nasdaq_psxequities_bbo_itch_v2_1_2026.security_class.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.security_class.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.security_class.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.security_class.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.security_class, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

nasdaq_psxequities_bbo_itch_v2_1_2026.sequence_number = {}

-- Size: Sequence Number
nasdaq_psxequities_bbo_itch_v2_1_2026.sequence_number.size = 8

-- Parse: Sequence Number
nasdaq_psxequities_bbo_itch_v2_1_2026.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
nasdaq_psxequities_bbo_itch_v2_1_2026.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_psxequities_bbo_itch_v2_1_2026.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.sequence_number.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

nasdaq_psxequities_bbo_itch_v2_1_2026.session = {}

-- Size: Session
nasdaq_psxequities_bbo_itch_v2_1_2026.session.size = 10

-- Display: Session
nasdaq_psxequities_bbo_itch_v2_1_2026.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
nasdaq_psxequities_bbo_itch_v2_1_2026.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.session.size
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

  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Threshold Indicator: Indicates if a security is subject to mandatory close-out of
-- short sales under SEC Rule 203(b)(3).

nasdaq_psxequities_bbo_itch_v2_1_2026.short_sale_threshold_indicator = {}

-- Size: Short Sale Threshold Indicator
nasdaq_psxequities_bbo_itch_v2_1_2026.short_sale_threshold_indicator.size = 1

-- Parse: Short Sale Threshold Indicator
nasdaq_psxequities_bbo_itch_v2_1_2026.short_sale_threshold_indicator.parse = TvbRange.string

-- Display: Short Sale Threshold Indicator
nasdaq_psxequities_bbo_itch_v2_1_2026.short_sale_threshold_indicator.display = function(value)
  if value == "Y" then
    return "Short Sale Threshold Indicator: Restricted (Y)"
  end
  if value == "N" then
    return "Short Sale Threshold Indicator: Not Restricted (N)"
  end
  if value == " " then
    return "Short Sale Threshold Indicator: Na (<whitespace>)"
  end

  return "Short Sale Threshold Indicator: Unknown("..value..")"
end

-- Dissect: Short Sale Threshold Indicator
nasdaq_psxequities_bbo_itch_v2_1_2026.short_sale_threshold_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.short_sale_threshold_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.short_sale_threshold_indicator.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.short_sale_threshold_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.short_sale_threshold_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock: Denotes the security symbol for the issue in the NASDAQ execution system.

nasdaq_psxequities_bbo_itch_v2_1_2026.stock = {}

-- Size: Stock
nasdaq_psxequities_bbo_itch_v2_1_2026.stock.size = 8

-- Display: Stock
nasdaq_psxequities_bbo_itch_v2_1_2026.stock.display = function(value)
  return "Stock: "..value
end

-- Dissect: Stock
nasdaq_psxequities_bbo_itch_v2_1_2026.stock.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.stock.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.stock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.stock, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Nanoseconds since midnight.

nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp = {}

-- Size: Timestamp
nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.size = 6

-- Parse: Timestamp
nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tracking Number: NASDAQ internal tracking number

nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number = {}

-- Size: Tracking Number
nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.size = 2

-- Parse: Tracking Number
nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.parse = TvbRange.uint

-- Display: Tracking Number
nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.display = function(value)
  return "Tracking Number: "..value
end

-- Dissect: Tracking Number
nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.size
  local range = buffer(offset, length)
  local value = nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.parse(range)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.tracking_number, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq PsxEquities Bbo Itch 2.1.2026
-----------------------------------------------------------------------

-- ***********************************************************************
-- Quotation Message: PSX BBO will broadcast a real-time update every time that the exchange’s best
-- bid and offer quote is updated during the trading day.

nasdaq_psxequities_bbo_itch_v2_1_2026.quotation_message = {}

-- Size: Quotation Message
nasdaq_psxequities_bbo_itch_v2_1_2026.quotation_message.size =
  nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.stock.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.bbo_security_class.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_price.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_size.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_price.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_size.size

-- Display: Quotation Message
nasdaq_psxequities_bbo_itch_v2_1_2026.quotation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quotation Message
nasdaq_psxequities_bbo_itch_v2_1_2026.quotation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_psxequities_bbo_itch_v2_1_2026.stock.dissect(buffer, index, packet, parent)

  -- Bbo Security Class: Alpha
  index, bbo_security_class = nasdaq_psxequities_bbo_itch_v2_1_2026.bbo_security_class.dissect(buffer, index, packet, parent)

  -- Best Bid Price: Price (4)
  index, best_bid_price = nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_price.dissect(buffer, index, packet, parent)

  -- Best Bid Size: Integer
  index, best_bid_size = nasdaq_psxequities_bbo_itch_v2_1_2026.best_bid_size.dissect(buffer, index, packet, parent)

  -- Best Offer Price: Price (4)
  index, best_offer_price = nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_price.dissect(buffer, index, packet, parent)

  -- Best Offer Size: Integer
  index, best_offer_size = nasdaq_psxequities_bbo_itch_v2_1_2026.best_offer_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quotation Message
nasdaq_psxequities_bbo_itch_v2_1_2026.quotation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.quotation_message, buffer(offset, 0))
    local index = nasdaq_psxequities_bbo_itch_v2_1_2026.quotation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_psxequities_bbo_itch_v2_1_2026.quotation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_psxequities_bbo_itch_v2_1_2026.quotation_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Operational Halt Message: Nasdaq uses this administrative message to indicate the current trading
-- status of the three market centers operated by Nasdaq.

nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_message = {}

-- Size: Operational Halt Message
nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_message.size =
  nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.stock.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.market_code.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_action.size

-- Display: Operational Halt Message
nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Operational Halt Message
nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_psxequities_bbo_itch_v2_1_2026.stock.dissect(buffer, index, packet, parent)

  -- Market Code: Alpha
  index, market_code = nasdaq_psxequities_bbo_itch_v2_1_2026.market_code.dissect(buffer, index, packet, parent)

  -- Operational Halt Action: Alpha
  index, operational_halt_action = nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Operational Halt Message
nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.operational_halt_message, buffer(offset, 0))
    local index = nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mwcb Status Message: Informs data recipients when a MWCB has breached one of the established
-- levels

nasdaq_psxequities_bbo_itch_v2_1_2026.mwcb_status_message = {}

-- Size: Mwcb Status Message
nasdaq_psxequities_bbo_itch_v2_1_2026.mwcb_status_message.size =
  nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.breached_level.size

-- Display: Mwcb Status Message
nasdaq_psxequities_bbo_itch_v2_1_2026.mwcb_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mwcb Status Message
nasdaq_psxequities_bbo_itch_v2_1_2026.mwcb_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Breached Level: Alpha
  index, breached_level = nasdaq_psxequities_bbo_itch_v2_1_2026.breached_level.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mwcb Status Message
nasdaq_psxequities_bbo_itch_v2_1_2026.mwcb_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.mwcb_status_message, buffer(offset, 0))
    local index = nasdaq_psxequities_bbo_itch_v2_1_2026.mwcb_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_psxequities_bbo_itch_v2_1_2026.mwcb_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_psxequities_bbo_itch_v2_1_2026.mwcb_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mwcb Decline Level Message: Informs data recipients what the daily MWCB breach points are set to
-- for the current trading day.

nasdaq_psxequities_bbo_itch_v2_1_2026.mwcb_decline_level_message = {}

-- Size: Mwcb Decline Level Message
nasdaq_psxequities_bbo_itch_v2_1_2026.mwcb_decline_level_message.size =
  nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.level_1.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.level_2.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.level_3.size

-- Display: Mwcb Decline Level Message
nasdaq_psxequities_bbo_itch_v2_1_2026.mwcb_decline_level_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mwcb Decline Level Message
nasdaq_psxequities_bbo_itch_v2_1_2026.mwcb_decline_level_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Level 1: Price (8)
  index, level_1 = nasdaq_psxequities_bbo_itch_v2_1_2026.level_1.dissect(buffer, index, packet, parent)

  -- Level 2: Price (8)
  index, level_2 = nasdaq_psxequities_bbo_itch_v2_1_2026.level_2.dissect(buffer, index, packet, parent)

  -- Level 3: Price (8)
  index, level_3 = nasdaq_psxequities_bbo_itch_v2_1_2026.level_3.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mwcb Decline Level Message
nasdaq_psxequities_bbo_itch_v2_1_2026.mwcb_decline_level_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.mwcb_decline_level_message, buffer(offset, 0))
    local index = nasdaq_psxequities_bbo_itch_v2_1_2026.mwcb_decline_level_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_psxequities_bbo_itch_v2_1_2026.mwcb_decline_level_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_psxequities_bbo_itch_v2_1_2026.mwcb_decline_level_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reg Sho Short Sale Price Test Restricted Indicator Message: Nasdaq processes orders based on the
-- most Reg SHO Restriction status value.

nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_short_sale_price_test_restricted_indicator_message = {}

-- Size: Reg Sho Short Sale Price Test Restricted Indicator Message
nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_short_sale_price_test_restricted_indicator_message.size =
  nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.stock.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_action.size

-- Display: Reg Sho Short Sale Price Test Restricted Indicator Message
nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_short_sale_price_test_restricted_indicator_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reg Sho Short Sale Price Test Restricted Indicator Message
nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_short_sale_price_test_restricted_indicator_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_psxequities_bbo_itch_v2_1_2026.stock.dissect(buffer, index, packet, parent)

  -- Reg Sho Action: Alpha
  index, reg_sho_action = nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reg Sho Short Sale Price Test Restricted Indicator Message
nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_short_sale_price_test_restricted_indicator_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.reg_sho_short_sale_price_test_restricted_indicator_message, buffer(offset, 0))
    local index = nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_short_sale_price_test_restricted_indicator_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_short_sale_price_test_restricted_indicator_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_short_sale_price_test_restricted_indicator_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Trading Action Message: Nasdaq uses this administrative message to indicate the current
-- trading status of a security to the trading community.

nasdaq_psxequities_bbo_itch_v2_1_2026.stock_trading_action_message = {}

-- Size: Stock Trading Action Message
nasdaq_psxequities_bbo_itch_v2_1_2026.stock_trading_action_message.size =
  nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.stock.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.security_class.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.current_trading_state.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.reason.size

-- Display: Stock Trading Action Message
nasdaq_psxequities_bbo_itch_v2_1_2026.stock_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Trading Action Message
nasdaq_psxequities_bbo_itch_v2_1_2026.stock_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_psxequities_bbo_itch_v2_1_2026.stock.dissect(buffer, index, packet, parent)

  -- Security Class: Alpha
  index, security_class = nasdaq_psxequities_bbo_itch_v2_1_2026.security_class.dissect(buffer, index, packet, parent)

  -- Current Trading State: Alpha
  index, current_trading_state = nasdaq_psxequities_bbo_itch_v2_1_2026.current_trading_state.dissect(buffer, index, packet, parent)

  -- Reason: Alpha
  index, reason = nasdaq_psxequities_bbo_itch_v2_1_2026.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Trading Action Message
nasdaq_psxequities_bbo_itch_v2_1_2026.stock_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.stock_trading_action_message, buffer(offset, 0))
    local index = nasdaq_psxequities_bbo_itch_v2_1_2026.stock_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_psxequities_bbo_itch_v2_1_2026.stock_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_psxequities_bbo_itch_v2_1_2026.stock_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Directory Message: Market data vendors should process this message to populate the
-- Financial Status Indicator (required display field) and the Market Category (recommended display
-- field) for Nasdaq-listed issues.

nasdaq_psxequities_bbo_itch_v2_1_2026.stock_directory_message = {}

-- Size: Stock Directory Message
nasdaq_psxequities_bbo_itch_v2_1_2026.stock_directory_message.size =
  nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.stock.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.market_category.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.financial_status_indicator.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.round_lot_size.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.round_lots_only.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.issue_classification.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.issue_sub_type.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.authenticity.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.short_sale_threshold_indicator.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.ipo_flag.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.luld_reference_price_tier.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.etp_flag.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.etp_leverage_factor.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.inverse_indicator.size

-- Display: Stock Directory Message
nasdaq_psxequities_bbo_itch_v2_1_2026.stock_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Directory Message
nasdaq_psxequities_bbo_itch_v2_1_2026.stock_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_psxequities_bbo_itch_v2_1_2026.stock.dissect(buffer, index, packet, parent)

  -- Market Category: Alpha
  index, market_category = nasdaq_psxequities_bbo_itch_v2_1_2026.market_category.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Alpha
  index, financial_status_indicator = nasdaq_psxequities_bbo_itch_v2_1_2026.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Integer
  index, round_lot_size = nasdaq_psxequities_bbo_itch_v2_1_2026.round_lot_size.dissect(buffer, index, packet, parent)

  -- Round Lots Only: Alpha
  index, round_lots_only = nasdaq_psxequities_bbo_itch_v2_1_2026.round_lots_only.dissect(buffer, index, packet, parent)

  -- Issue Classification: Alpha
  index, issue_classification = nasdaq_psxequities_bbo_itch_v2_1_2026.issue_classification.dissect(buffer, index, packet, parent)

  -- Issue Sub Type: Alpha
  index, issue_sub_type = nasdaq_psxequities_bbo_itch_v2_1_2026.issue_sub_type.dissect(buffer, index, packet, parent)

  -- Authenticity: Alpha
  index, authenticity = nasdaq_psxequities_bbo_itch_v2_1_2026.authenticity.dissect(buffer, index, packet, parent)

  -- Short Sale Threshold Indicator: Alpha
  index, short_sale_threshold_indicator = nasdaq_psxequities_bbo_itch_v2_1_2026.short_sale_threshold_indicator.dissect(buffer, index, packet, parent)

  -- Ipo Flag: Alpha
  index, ipo_flag = nasdaq_psxequities_bbo_itch_v2_1_2026.ipo_flag.dissect(buffer, index, packet, parent)

  -- Luld Reference Price Tier: Alpha
  index, luld_reference_price_tier = nasdaq_psxequities_bbo_itch_v2_1_2026.luld_reference_price_tier.dissect(buffer, index, packet, parent)

  -- Etp Flag: Alpha
  index, etp_flag = nasdaq_psxequities_bbo_itch_v2_1_2026.etp_flag.dissect(buffer, index, packet, parent)

  -- Etp Leverage Factor: Integer
  index, etp_leverage_factor = nasdaq_psxequities_bbo_itch_v2_1_2026.etp_leverage_factor.dissect(buffer, index, packet, parent)

  -- Inverse Indicator: Alpha
  index, inverse_indicator = nasdaq_psxequities_bbo_itch_v2_1_2026.inverse_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Directory Message
nasdaq_psxequities_bbo_itch_v2_1_2026.stock_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.stock_directory_message, buffer(offset, 0))
    local index = nasdaq_psxequities_bbo_itch_v2_1_2026.stock_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_psxequities_bbo_itch_v2_1_2026.stock_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_psxequities_bbo_itch_v2_1_2026.stock_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: Used to signal key market or data feed control events

nasdaq_psxequities_bbo_itch_v2_1_2026.system_event_message = {}

-- Size: System Event Message
nasdaq_psxequities_bbo_itch_v2_1_2026.system_event_message.size =
  nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.event_code.size

-- Display: System Event Message
nasdaq_psxequities_bbo_itch_v2_1_2026.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_psxequities_bbo_itch_v2_1_2026.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_psxequities_bbo_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_psxequities_bbo_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nasdaq_psxequities_bbo_itch_v2_1_2026.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_psxequities_bbo_itch_v2_1_2026.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_psxequities_bbo_itch_v2_1_2026.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_psxequities_bbo_itch_v2_1_2026.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_psxequities_bbo_itch_v2_1_2026.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nasdaq_psxequities_bbo_itch_v2_1_2026.payload = {}

-- Dispatch: Payload
nasdaq_psxequities_bbo_itch_v2_1_2026.payload.dispatch = {
  ["S"] = nasdaq_psxequities_bbo_itch_v2_1_2026.system_event_message.dissect,
  ["R"] = nasdaq_psxequities_bbo_itch_v2_1_2026.stock_directory_message.dissect,
  ["H"] = nasdaq_psxequities_bbo_itch_v2_1_2026.stock_trading_action_message.dissect,
  ["Y"] = nasdaq_psxequities_bbo_itch_v2_1_2026.reg_sho_short_sale_price_test_restricted_indicator_message.dissect,
  ["V"] = nasdaq_psxequities_bbo_itch_v2_1_2026.mwcb_decline_level_message.dissect,
  ["W"] = nasdaq_psxequities_bbo_itch_v2_1_2026.mwcb_status_message.dissect,
  ["h"] = nasdaq_psxequities_bbo_itch_v2_1_2026.operational_halt_message.dissect,
  ["Q"] = nasdaq_psxequities_bbo_itch_v2_1_2026.quotation_message.dissect,
}

-- Dissect: Payload
nasdaq_psxequities_bbo_itch_v2_1_2026.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_psxequities_bbo_itch_v2_1_2026.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

nasdaq_psxequities_bbo_itch_v2_1_2026.message_header = {}

-- Size: Message Header
nasdaq_psxequities_bbo_itch_v2_1_2026.message_header.size =
  nasdaq_psxequities_bbo_itch_v2_1_2026.message_length.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.message_type.size

-- Display: Message Header
nasdaq_psxequities_bbo_itch_v2_1_2026.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_psxequities_bbo_itch_v2_1_2026.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_psxequities_bbo_itch_v2_1_2026.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 8 values
  index, message_type = nasdaq_psxequities_bbo_itch_v2_1_2026.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_psxequities_bbo_itch_v2_1_2026.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.message_header, buffer(offset, 0))
    local index = nasdaq_psxequities_bbo_itch_v2_1_2026.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_psxequities_bbo_itch_v2_1_2026.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_psxequities_bbo_itch_v2_1_2026.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

nasdaq_psxequities_bbo_itch_v2_1_2026.message = {}

-- Read runtime size of: Message
nasdaq_psxequities_bbo_itch_v2_1_2026.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
nasdaq_psxequities_bbo_itch_v2_1_2026.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_psxequities_bbo_itch_v2_1_2026.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_psxequities_bbo_itch_v2_1_2026.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.message_sequence_number, UInt64.new(nasdaq_psxequities_bbo_itch_v2_1_2026.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_psxequities_bbo_itch_v2_1_2026.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 8 branches
  index = nasdaq_psxequities_bbo_itch_v2_1_2026.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nasdaq_psxequities_bbo_itch_v2_1_2026.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_psxequities_bbo_itch_v2_1_2026.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.message, buffer(offset, 0))
    local current = nasdaq_psxequities_bbo_itch_v2_1_2026.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_psxequities_bbo_itch_v2_1_2026.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_psxequities_bbo_itch_v2_1_2026.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

nasdaq_psxequities_bbo_itch_v2_1_2026.end_of_session = {}

-- Display: End Of Session
nasdaq_psxequities_bbo_itch_v2_1_2026.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_psxequities_bbo_itch_v2_1_2026.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

nasdaq_psxequities_bbo_itch_v2_1_2026.heartbeat = {}

-- Display: Heartbeat
nasdaq_psxequities_bbo_itch_v2_1_2026.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_psxequities_bbo_itch_v2_1_2026.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_psxequities_bbo_itch_v2_1_2026.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_psxequities_bbo_itch_v2_1_2026.messages = {}

-- Dispatch: Messages
nasdaq_psxequities_bbo_itch_v2_1_2026.messages.dispatch = {
  [0] = nasdaq_psxequities_bbo_itch_v2_1_2026.heartbeat.dissect,
  [65535] = nasdaq_psxequities_bbo_itch_v2_1_2026.end_of_session.dissect,
}

-- Dissect: Messages
nasdaq_psxequities_bbo_itch_v2_1_2026.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_psxequities_bbo_itch_v2_1_2026.messages.dispatch[message_count]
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
    offset = nasdaq_psxequities_bbo_itch_v2_1_2026.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

nasdaq_psxequities_bbo_itch_v2_1_2026.packet_header = {}

-- Size: Packet Header
nasdaq_psxequities_bbo_itch_v2_1_2026.packet_header.size =
  nasdaq_psxequities_bbo_itch_v2_1_2026.session.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.sequence_number.size + 
  nasdaq_psxequities_bbo_itch_v2_1_2026.message_count.size

-- Display: Packet Header
nasdaq_psxequities_bbo_itch_v2_1_2026.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_psxequities_bbo_itch_v2_1_2026.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_psxequities_bbo_itch_v2_1_2026.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_psxequities_bbo_itch_v2_1_2026.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_psxequities_bbo_itch_v2_1_2026.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_psxequities_bbo_itch_v2_1_2026.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_psxequities_bbo_itch_v2_1_2026.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_psxequities_bbo_itch_v2_1_2026.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_psxequities_bbo_itch_v2_1_2026.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_psxequities_bbo_itch_v2_1_2026.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

nasdaq_psxequities_bbo_itch_v2_1_2026.packet = {}

-- Verify required size of Udp packet
nasdaq_psxequities_bbo_itch_v2_1_2026.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_psxequities_bbo_itch_v2_1_2026.packet_header.size
end

-- Dissect Packet
nasdaq_psxequities_bbo_itch_v2_1_2026.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_psxequities_bbo_itch_v2_1_2026.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = nasdaq_psxequities_bbo_itch_v2_1_2026.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nasdaq_psxequities_bbo_itch_v2_1_2026.init()
end

-- Dissector for Nasdaq PsxEquities Bbo Itch 2.1.2026
function omi_nasdaq_psxequities_bbo_itch_v2_1_2026.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_psxequities_bbo_itch_v2_1_2026.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_psxequities_bbo_itch_v2_1_2026, buffer(), omi_nasdaq_psxequities_bbo_itch_v2_1_2026.description, "("..buffer:len().." Bytes)")
  return nasdaq_psxequities_bbo_itch_v2_1_2026.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq PsxEquities Bbo Itch 2.1.2026 (Udp)
local function omi_nasdaq_psxequities_bbo_itch_v2_1_2026_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_psxequities_bbo_itch_v2_1_2026.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_psxequities_bbo_itch_v2_1_2026
  omi_nasdaq_psxequities_bbo_itch_v2_1_2026.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nasdaq PsxEquities Bbo Itch 2.1.2026
omi_nasdaq_psxequities_bbo_itch_v2_1_2026:register_heuristic("udp", omi_nasdaq_psxequities_bbo_itch_v2_1_2026_udp_heuristic)

-- Register Nasdaq PsxEquities Bbo Itch 2.1.2026 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_psxequities_bbo_itch_v2_1_2026)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 2.1.2026
--   Date: Thursday, June 11, 2026
--   Specification: 6-11-26_NQ_QBBO_Specification_1.pdf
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
