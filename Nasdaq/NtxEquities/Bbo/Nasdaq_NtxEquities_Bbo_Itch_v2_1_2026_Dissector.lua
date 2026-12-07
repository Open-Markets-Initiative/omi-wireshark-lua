-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NtxEquities Bbo Itch 2.1.2026 Protocol
local omi_nasdaq_ntxequities_bbo_itch_v2_1_2026 = Proto("Omi.Nasdaq.NtxEquities.Bbo.Itch.v2.1.2026", "Nasdaq NtxEquities Bbo Itch 2.1.2026")

-- Protocol table
local nasdaq_ntxequities_bbo_itch_v2_1_2026 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NtxEquities Bbo Itch 2.1.2026 Fields
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.authenticity = ProtoField.new("Authenticity", "nasdaq.ntxequities.bbo.itch.v2.1.2026.authenticity", ftypes.STRING, nil, nil, nil, "Denotes if an issue or quoting participant record is set-up in Nasdaq systems in a live/production, test, or demo state.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.best_bid_price = ProtoField.new("Best Bid Price", "nasdaq.ntxequities.bbo.itch.v2.1.2026.bestbidprice", ftypes.DOUBLE, nil, nil, nil, "Denotes the best bid price, or the highest price for market buy order(s) in the execution system.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.best_bid_size = ProtoField.new("Best Bid Size", "nasdaq.ntxequities.bbo.itch.v2.1.2026.bestbidsize", ftypes.UINT32, nil, nil, nil, "Denotes the aggregated number of shares available for display within the execution system at the best bid price.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.best_offer_price = ProtoField.new("Best Offer Price", "nasdaq.ntxequities.bbo.itch.v2.1.2026.bestofferprice", ftypes.DOUBLE, nil, nil, nil, "Denotes the Nasdaq exchange's best offer price, or the lowest price for market sell order(s) in the execution system.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.best_offer_size = ProtoField.new("Best Offer Size", "nasdaq.ntxequities.bbo.itch.v2.1.2026.bestoffersize", ftypes.UINT32, nil, nil, nil, "Denotes the aggregated number of shares available for display within the execution system at the best offer price.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.breached_level = ProtoField.new("Breached Level", "nasdaq.ntxequities.bbo.itch.v2.1.2026.breachedlevel", ftypes.STRING, nil, nil, nil, "Denotes the MWCB Level that was breached.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.current_trading_state = ProtoField.new("Current Trading State", "nasdaq.ntxequities.bbo.itch.v2.1.2026.currenttradingstate", ftypes.STRING, nil, nil, nil, "Reflects the current trading state for the issue.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.etp_flag = ProtoField.new("Etp Flag", "nasdaq.ntxequities.bbo.itch.v2.1.2026.etpflag", ftypes.STRING, nil, nil, nil, "Indicates whether the security is an exchange traded product (ETP).")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.etp_leverage_factor = ProtoField.new("Etp Leverage Factor", "nasdaq.ntxequities.bbo.itch.v2.1.2026.etpleveragefactor", ftypes.UINT32, nil, nil, nil, "Tracks the integral relationship of the ETP to the underlying index.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.event_code = ProtoField.new("Event Code", "nasdaq.ntxequities.bbo.itch.v2.1.2026.eventcode", ftypes.STRING, nil, nil, nil, "Denotes the type of event for which the message is being generated.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.financial_status_indicator = ProtoField.new("Financial Status Indicator", "nasdaq.ntxequities.bbo.itch.v2.1.2026.financialstatusindicator", ftypes.STRING, nil, nil, nil, "For Nasdaq-listed issues, this field indicates when a firm is not in compliance with Nasdaq continued listing requirements.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.interest_flag = ProtoField.new("Interest Flag", "nasdaq.ntxequities.bbo.itch.v2.1.2026.interestflag", ftypes.STRING, nil, nil, nil, "Indicates the type of price improvement available")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.inverse_indicator = ProtoField.new("Inverse Indicator", "nasdaq.ntxequities.bbo.itch.v2.1.2026.inverseindicator", ftypes.STRING, nil, nil, nil, "Indicates the directional relationship between the ETP and underlying index.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.ipo_flag = ProtoField.new("Ipo Flag", "nasdaq.ntxequities.bbo.itch.v2.1.2026.ipoflag", ftypes.STRING, nil, nil, nil, "Indicates if the Nasdaq security is set up for IPO release.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.ipo_price = ProtoField.new("Ipo Price", "nasdaq.ntxequities.bbo.itch.v2.1.2026.ipoprice", ftypes.DOUBLE, nil, nil, nil, "Denotes the IPO price to be used for intraday net change calculations.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.ipo_quotation_release_qualifier = ProtoField.new("Ipo Quotation Release Qualifier", "nasdaq.ntxequities.bbo.itch.v2.1.2026.ipoquotationreleasequalifier", ftypes.STRING, nil, nil, nil, "Denotes the IPO release qualifier")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.ipo_quotation_release_time = ProtoField.new("Ipo Quotation Release Time", "nasdaq.ntxequities.bbo.itch.v2.1.2026.ipoquotationreleasetime", ftypes.UINT32, nil, nil, nil, "Denotes the IPO release time, in seconds since midnight, for quotation to the nearest second.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.issue_classification = ProtoField.new("Issue Classification", "nasdaq.ntxequities.bbo.itch.v2.1.2026.issueclassification", ftypes.STRING, nil, nil, nil, "Identifies the security class for the issue as assigned by Nasdaq. See Appendix for allowable values.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.issue_sub_type = ProtoField.new("Issue Sub Type", "nasdaq.ntxequities.bbo.itch.v2.1.2026.issuesubtype", ftypes.STRING, nil, nil, nil, "Identifies the security sub-type for the issue as assigned by Nasdaq. See Appendix for allowable values.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.level_1 = ProtoField.new("Level 1", "nasdaq.ntxequities.bbo.itch.v2.1.2026.level1", ftypes.DOUBLE, nil, nil, nil, "Denotes the MWCB Level 1 Value.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.level_2 = ProtoField.new("Level 2", "nasdaq.ntxequities.bbo.itch.v2.1.2026.level2", ftypes.DOUBLE, nil, nil, nil, "Denotes the MWCB Level 2 Value.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.level_3 = ProtoField.new("Level 3", "nasdaq.ntxequities.bbo.itch.v2.1.2026.level3", ftypes.DOUBLE, nil, nil, nil, "Denotes the MWCB Level 3 Value.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.luld_reference_price_tier = ProtoField.new("Luld Reference Price Tier", "nasdaq.ntxequities.bbo.itch.v2.1.2026.luldreferencepricetier", ftypes.STRING, nil, nil, nil, "Indicates which Limit Up / Limit Down price band calculation parameter is to be used for the instrument.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.market_category = ProtoField.new("Market Category", "nasdaq.ntxequities.bbo.itch.v2.1.2026.marketcategory", ftypes.STRING, nil, nil, nil, "Indicates Listing market or listing market tier for the issue")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.market_code = ProtoField.new("Market Code", "nasdaq.ntxequities.bbo.itch.v2.1.2026.marketcode", ftypes.STRING, nil, nil, nil, "Identifies the applicable Nasdaq market center")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.message_count = ProtoField.new("Message Count", "nasdaq.ntxequities.bbo.itch.v2.1.2026.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.message_length = ProtoField.new("Message Length", "nasdaq.ntxequities.bbo.itch.v2.1.2026.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.message_type = ProtoField.new("Message Type", "nasdaq.ntxequities.bbo.itch.v2.1.2026.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.operational_halt_action = ProtoField.new("Operational Halt Action", "nasdaq.ntxequities.bbo.itch.v2.1.2026.operationalhaltaction", ftypes.STRING, nil, nil, nil, "Denotes the operational halt action")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.reason = ProtoField.new("Reason", "nasdaq.ntxequities.bbo.itch.v2.1.2026.reason", ftypes.STRING, nil, nil, nil, "Reflects the Market Ops or MarketWatch code for the trading state change.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.reg_sho_action = ProtoField.new("Reg Sho Action", "nasdaq.ntxequities.bbo.itch.v2.1.2026.regshoaction", ftypes.STRING, nil, nil, nil, "Denotes the Reg SHO Short Sale Price Test Restriction status for the issue at the time of the message dissemination.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.round_lot_size = ProtoField.new("Round Lot Size", "nasdaq.ntxequities.bbo.itch.v2.1.2026.roundlotsize", ftypes.UINT32, nil, nil, nil, "Indicates the number of shares that represent a round lot for the issue")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.round_lots_only = ProtoField.new("Round Lots Only", "nasdaq.ntxequities.bbo.itch.v2.1.2026.roundlotsonly", ftypes.STRING, nil, nil, nil, "Indicates if Nasdaq system limits order entry for issue")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.security_class = ProtoField.new("Security Class", "nasdaq.ntxequities.bbo.itch.v2.1.2026.securityclass", ftypes.STRING, nil, nil, nil, "Indicates the primary listing market for the issue.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.ntxequities.bbo.itch.v2.1.2026.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.session = ProtoField.new("Session", "nasdaq.ntxequities.bbo.itch.v2.1.2026.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.short_sale_threshold_indicator = ProtoField.new("Short Sale Threshold Indicator", "nasdaq.ntxequities.bbo.itch.v2.1.2026.shortsalethresholdindicator", ftypes.STRING, nil, nil, nil, "Indicates if a security is subject to mandatory close-out of short sales under SEC Rule 203(b)(3).")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.stock = ProtoField.new("Stock", "nasdaq.ntxequities.bbo.itch.v2.1.2026.stock", ftypes.STRING, nil, nil, nil, "Denotes the security symbol for the issue in the execution system.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.time_stamp = ProtoField.new("Time Stamp", "nasdaq.ntxequities.bbo.itch.v2.1.2026.timestamp", ftypes.UINT64)
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.tracking = ProtoField.new("Tracking", "nasdaq.ntxequities.bbo.itch.v2.1.2026.tracking", ftypes.UINT16, nil, nil, nil, "Nasdaq internal tracking number")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.tracking_number = ProtoField.new("Tracking Number", "nasdaq.ntxequities.bbo.itch.v2.1.2026.trackingnumber", ftypes.UINT16, nil, nil, nil, "Nasdaq internal tracking number")

-- Nasdaq NtxEquities Bbo Itch 2.1.2026 Framing
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.message = ProtoField.new("Message", "nasdaq.ntxequities.bbo.itch.v2.1.2026.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.message_header = ProtoField.new("Message Header", "nasdaq.ntxequities.bbo.itch.v2.1.2026.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.packet = ProtoField.new("Packet", "nasdaq.ntxequities.bbo.itch.v2.1.2026.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.ntxequities.bbo.itch.v2.1.2026.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- Nasdaq NtxEquities Bbo 2.1.2026 Application Messages
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.bbo_quotation_message = ProtoField.new("Bbo Quotation Message", "nasdaq.ntxequities.bbo.itch.v2.1.2026.bboquotationmessage", ftypes.STRING, nil, nil, nil, "BBO products will broadcast a real-time update every time that the exchange's best bid and offer quote is updated during the trading day.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.ipo_quoting_period_update_message = ProtoField.new("Ipo Quoting Period Update Message", "nasdaq.ntxequities.bbo.itch.v2.1.2026.ipoquotingperiodupdatemessage", ftypes.STRING, nil, nil, nil, "Indicates the anticipated IPO quotation release time of a security.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.mwcb_breach_message = ProtoField.new("Mwcb Breach Message", "nasdaq.ntxequities.bbo.itch.v2.1.2026.mwcbbreachmessage", ftypes.STRING, nil, nil, nil, "Informs data recipients when a MWCB has breached one of the established levels")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.mwcb_decline_level_message = ProtoField.new("Mwcb Decline Level Message", "nasdaq.ntxequities.bbo.itch.v2.1.2026.mwcbdeclinelevelmessage", ftypes.STRING, nil, nil, nil, "Informs data recipients what the daily MWCB breach points are set to for the current trading day.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.operational_halt_message = ProtoField.new("Operational Halt Message", "nasdaq.ntxequities.bbo.itch.v2.1.2026.operationalhaltmessage", ftypes.STRING, nil, nil, nil, "The Exchange uses this message to indicate the current Operational Status of a security to the trading community.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.price_improvement_message = ProtoField.new("Price Improvement Message", "nasdaq.ntxequities.bbo.itch.v2.1.2026.priceimprovementmessage", ftypes.STRING, nil, nil, nil, "Indicates a retail interest indication of the Bid, Ask or both the Bid and Ask for Nasdaq-listed securities.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.reg_sho_restriction_message = ProtoField.new("Reg Sho Restriction Message", "nasdaq.ntxequities.bbo.itch.v2.1.2026.regshorestrictionmessage", ftypes.STRING, nil, nil, nil, "Nasdaq introduced the Reg SHO Short Sale Price Test Restricted Indicator message format.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.stock_directory_message = ProtoField.new("Stock Directory Message", "nasdaq.ntxequities.bbo.itch.v2.1.2026.stockdirectorymessage", ftypes.STRING, nil, nil, nil, "At the start of each trading day, Nasdaq disseminates stock directory messages for all active symbols in its market center system.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.stock_trading_action_message = ProtoField.new("Stock Trading Action Message", "nasdaq.ntxequities.bbo.itch.v2.1.2026.stocktradingactionmessage", ftypes.STRING, nil, nil, nil, "Nasdaq uses this administrative message to indicate the current trading status of a security to the trading community.")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.ntxequities.bbo.itch.v2.1.2026.systemeventmessage", ftypes.STRING, nil, nil, nil, "The System Event message is used to signal key market or data feed control events.")

-- Nasdaq NtxEquities Bbo 2.1.2026 Session Messages
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.ntxequities.bbo.itch.v2.1.2026.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.ntxequities.bbo.itch.v2.1.2026.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- Nasdaq NtxEquities Bbo Itch 2.1.2026 Generated Fields
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.message_index = ProtoField.new("Message Index", "nasdaq.ntxequities.bbo.itch.v2.1.2026.messageindex", ftypes.UINT16)
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.ntxequities.bbo.itch.v2.1.2026.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Nasdaq NtxEquities Bbo Itch 2.1.2026 Formatting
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
nasdaq_ntxequities_bbo_itch_v2_1_2026.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq NtxEquities Bbo Itch 2.1.2026 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Nasdaq NtxEquities Bbo Itch 2.1.2026 Show Options
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.prefs.show_headers then
    show.headers = omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.prefs.show_headers
  end
  if show.structs ~= omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.prefs.show_structs then
    show.structs = omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.prefs.show_indexes then
    show.indexes = omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.prefs.show_sequences then
    show.sequences = omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.prefs.show_sequences
  end
  if nasdaq_ntxequities_bbo_itch_v2_1_2026.timestamp_format ~= omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.prefs.timestamp_format then
    nasdaq_ntxequities_bbo_itch_v2_1_2026.timestamp_format = omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.prefs.timestamp_format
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
-- Nasdaq NtxEquities Bbo Itch 2.1.2026 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Authenticity: Denotes if an issue or quoting participant record is set-up in Nasdaq systems in a
-- live/production, test, or demo state.

nasdaq_ntxequities_bbo_itch_v2_1_2026.authenticity = {}

-- Size: Authenticity
nasdaq_ntxequities_bbo_itch_v2_1_2026.authenticity.size = 1

-- Parse: Authenticity
nasdaq_ntxequities_bbo_itch_v2_1_2026.authenticity.parse = TvbRange.string

-- Display: Authenticity
nasdaq_ntxequities_bbo_itch_v2_1_2026.authenticity.labels = {
  ["P"] = "Authenticity: Live Production (P)",
  ["T"] = "Authenticity: Test (T)",
}

nasdaq_ntxequities_bbo_itch_v2_1_2026.authenticity.display = function(value)
  return nasdaq_ntxequities_bbo_itch_v2_1_2026.authenticity.labels[value] or "Authenticity: Unknown("..value..")"
end

-- Dissect: Authenticity
nasdaq_ntxequities_bbo_itch_v2_1_2026.authenticity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.authenticity.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.authenticity.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.authenticity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.authenticity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Price: Denotes the best bid price, or the highest price for market buy order(s) in the
-- execution system.

nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_price = {}

-- Size: Best Bid Price
nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_price.size = 4

-- Parse: Best Bid Price
nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_price.parse = TvbRange.uint

-- Display: Best Bid Price
nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_price.display = function(value)
  return "Best Bid Price: "..value
end

-- Translate: Best Bid Price
nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Best Bid Price
nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_price.parse(range)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_price.translate(raw)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.best_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Size: Denotes the aggregated number of shares available for display within the execution
-- system at the best bid price.

nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_size = {}

-- Size: Best Bid Size
nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_size.size = 4

-- Parse: Best Bid Size
nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_size.parse = TvbRange.uint

-- Display: Best Bid Size
nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_size.display = function(value)
  return "Best Bid Size: "..value
end

-- Dissect: Best Bid Size
nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_size.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_size.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.best_bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Price: Denotes the Nasdaq exchange's best offer price, or the lowest price for market
-- sell order(s) in the execution system.

nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_price = {}

-- Size: Best Offer Price
nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_price.size = 4

-- Parse: Best Offer Price
nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_price.parse = TvbRange.uint

-- Display: Best Offer Price
nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_price.display = function(value)
  return "Best Offer Price: "..value
end

-- Translate: Best Offer Price
nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Best Offer Price
nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_price.parse(range)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_price.translate(raw)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.best_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Size: Denotes the aggregated number of shares available for display within the
-- execution system at the best offer price.

nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_size = {}

-- Size: Best Offer Size
nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_size.size = 4

-- Parse: Best Offer Size
nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_size.parse = TvbRange.uint

-- Display: Best Offer Size
nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_size.display = function(value)
  return "Best Offer Size: "..value
end

-- Dissect: Best Offer Size
nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_size.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_size.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.best_offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Breached Level: Denotes the MWCB Level that was breached.

nasdaq_ntxequities_bbo_itch_v2_1_2026.breached_level = {}

-- Size: Breached Level
nasdaq_ntxequities_bbo_itch_v2_1_2026.breached_level.size = 1

-- Parse: Breached Level
nasdaq_ntxequities_bbo_itch_v2_1_2026.breached_level.parse = TvbRange.string

-- Display: Breached Level
nasdaq_ntxequities_bbo_itch_v2_1_2026.breached_level.labels = {
  ["1"] = "Breached Level: Level 1 (1)",
  ["2"] = "Breached Level: Level 2 (2)",
  ["3"] = "Breached Level: Level 3 (3)",
}

nasdaq_ntxequities_bbo_itch_v2_1_2026.breached_level.display = function(value)
  return nasdaq_ntxequities_bbo_itch_v2_1_2026.breached_level.labels[value] or "Breached Level: Unknown("..value..")"
end

-- Dissect: Breached Level
nasdaq_ntxequities_bbo_itch_v2_1_2026.breached_level.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.breached_level.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.breached_level.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.breached_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.breached_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Trading State: Reflects the current trading state for the issue.

nasdaq_ntxequities_bbo_itch_v2_1_2026.current_trading_state = {}

-- Size: Current Trading State
nasdaq_ntxequities_bbo_itch_v2_1_2026.current_trading_state.size = 1

-- Parse: Current Trading State
nasdaq_ntxequities_bbo_itch_v2_1_2026.current_trading_state.parse = TvbRange.string

-- Display: Current Trading State
nasdaq_ntxequities_bbo_itch_v2_1_2026.current_trading_state.labels = {
  ["H"] = "Current Trading State: Halted Paused (H)",
  ["Q"] = "Current Trading State: Quotation Only (Q)",
  ["P"] = "Current Trading State: Paused (P)",
  ["T"] = "Current Trading State: Trading (T)",
}

nasdaq_ntxequities_bbo_itch_v2_1_2026.current_trading_state.display = function(value)
  return nasdaq_ntxequities_bbo_itch_v2_1_2026.current_trading_state.labels[value] or "Current Trading State: Unknown("..value..")"
end

-- Dissect: Current Trading State
nasdaq_ntxequities_bbo_itch_v2_1_2026.current_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.current_trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.current_trading_state.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.current_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.current_trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Etp Flag: Indicates whether the security is an exchange traded product (ETP).

nasdaq_ntxequities_bbo_itch_v2_1_2026.etp_flag = {}

-- Size: Etp Flag
nasdaq_ntxequities_bbo_itch_v2_1_2026.etp_flag.size = 1

-- Parse: Etp Flag
nasdaq_ntxequities_bbo_itch_v2_1_2026.etp_flag.parse = TvbRange.string

-- Display: Etp Flag
nasdaq_ntxequities_bbo_itch_v2_1_2026.etp_flag.display = function(value)
  if value == "Y" then
    return "Etp Flag: Etp (Y)"
  end
  if value == "N" then
    return "Etp Flag: Not Etp (N)"
  end
  if value == " " then
    return "Etp Flag: Not Available (<whitespace>)"
  end

  return "Etp Flag: Unknown("..value..")"
end

-- Dissect: Etp Flag
nasdaq_ntxequities_bbo_itch_v2_1_2026.etp_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.etp_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.etp_flag.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.etp_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.etp_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Etp Leverage Factor: Tracks the integral relationship of the ETP to the underlying index.

nasdaq_ntxequities_bbo_itch_v2_1_2026.etp_leverage_factor = {}

-- Size: Etp Leverage Factor
nasdaq_ntxequities_bbo_itch_v2_1_2026.etp_leverage_factor.size = 4

-- Parse: Etp Leverage Factor
nasdaq_ntxequities_bbo_itch_v2_1_2026.etp_leverage_factor.parse = TvbRange.uint

-- Display: Etp Leverage Factor
nasdaq_ntxequities_bbo_itch_v2_1_2026.etp_leverage_factor.display = function(value)
  return "Etp Leverage Factor: "..value
end

-- Dissect: Etp Leverage Factor
nasdaq_ntxequities_bbo_itch_v2_1_2026.etp_leverage_factor.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.etp_leverage_factor.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.etp_leverage_factor.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.etp_leverage_factor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.etp_leverage_factor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: Denotes the type of event for which the message is being generated.

nasdaq_ntxequities_bbo_itch_v2_1_2026.event_code = {}

-- Size: Event Code
nasdaq_ntxequities_bbo_itch_v2_1_2026.event_code.size = 1

-- Parse: Event Code
nasdaq_ntxequities_bbo_itch_v2_1_2026.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_ntxequities_bbo_itch_v2_1_2026.event_code.labels = {
  ["o"] = "Event Code: Start Of Gth Transmissions (o)",
  ["O"] = "Event Code: Start Of Primary Transmissions (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Market Hours (Q)",
  ["M"] = "Event Code: End Of Market Hours (M)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Transmissions (C)",
}

nasdaq_ntxequities_bbo_itch_v2_1_2026.event_code.display = function(value)
  return nasdaq_ntxequities_bbo_itch_v2_1_2026.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_ntxequities_bbo_itch_v2_1_2026.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.event_code.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Status Indicator: For Nasdaq-listed issues, this field indicates when a firm is not in
-- compliance with Nasdaq continued listing requirements.

nasdaq_ntxequities_bbo_itch_v2_1_2026.financial_status_indicator = {}

-- Size: Financial Status Indicator
nasdaq_ntxequities_bbo_itch_v2_1_2026.financial_status_indicator.size = 1

-- Parse: Financial Status Indicator
nasdaq_ntxequities_bbo_itch_v2_1_2026.financial_status_indicator.parse = TvbRange.string

-- Display: Financial Status Indicator
nasdaq_ntxequities_bbo_itch_v2_1_2026.financial_status_indicator.display = function(value)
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
    return "Financial Status Indicator: Creations Andor Redemptions Suspended (C)"
  end
  if value == "N" then
    return "Financial Status Indicator: Normal (N)"
  end
  if value == " " then
    return "Financial Status Indicator: Not Available (<whitespace>)"
  end

  return "Financial Status Indicator: Unknown("..value..")"
end

-- Dissect: Financial Status Indicator
nasdaq_ntxequities_bbo_itch_v2_1_2026.financial_status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.financial_status_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.financial_status_indicator.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.financial_status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.financial_status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Interest Flag: Indicates the type of price improvement available

nasdaq_ntxequities_bbo_itch_v2_1_2026.interest_flag = {}

-- Size: Interest Flag
nasdaq_ntxequities_bbo_itch_v2_1_2026.interest_flag.size = 1

-- Parse: Interest Flag
nasdaq_ntxequities_bbo_itch_v2_1_2026.interest_flag.parse = TvbRange.string

-- Display: Interest Flag
nasdaq_ntxequities_bbo_itch_v2_1_2026.interest_flag.labels = {
  ["B"] = "Interest Flag: Buy Side (B)",
  ["S"] = "Interest Flag: Sell Side (S)",
  ["A"] = "Interest Flag: Both Sides (A)",
  ["N"] = "Interest Flag: No Pi Available (N)",
}

nasdaq_ntxequities_bbo_itch_v2_1_2026.interest_flag.display = function(value)
  return nasdaq_ntxequities_bbo_itch_v2_1_2026.interest_flag.labels[value] or "Interest Flag: Unknown("..value..")"
end

-- Dissect: Interest Flag
nasdaq_ntxequities_bbo_itch_v2_1_2026.interest_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.interest_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.interest_flag.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.interest_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.interest_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inverse Indicator: Indicates the directional relationship between the ETP and underlying index.

nasdaq_ntxequities_bbo_itch_v2_1_2026.inverse_indicator = {}

-- Size: Inverse Indicator
nasdaq_ntxequities_bbo_itch_v2_1_2026.inverse_indicator.size = 1

-- Parse: Inverse Indicator
nasdaq_ntxequities_bbo_itch_v2_1_2026.inverse_indicator.parse = TvbRange.string

-- Display: Inverse Indicator
nasdaq_ntxequities_bbo_itch_v2_1_2026.inverse_indicator.labels = {
  ["Y"] = "Inverse Indicator: Inverse Etp (Y)",
  ["N"] = "Inverse Indicator: Not Inverse Etp (N)",
}

nasdaq_ntxequities_bbo_itch_v2_1_2026.inverse_indicator.display = function(value)
  return nasdaq_ntxequities_bbo_itch_v2_1_2026.inverse_indicator.labels[value] or "Inverse Indicator: Unknown("..value..")"
end

-- Dissect: Inverse Indicator
nasdaq_ntxequities_bbo_itch_v2_1_2026.inverse_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.inverse_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.inverse_indicator.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.inverse_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.inverse_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Flag: Indicates if the Nasdaq security is set up for IPO release.

nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_flag = {}

-- Size: Ipo Flag
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_flag.size = 1

-- Parse: Ipo Flag
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_flag.parse = TvbRange.string

-- Display: Ipo Flag
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_flag.display = function(value)
  if value == "Y" then
    return "Ipo Flag: Ipo Security (Y)"
  end
  if value == "N" then
    return "Ipo Flag: Not Ipo Security (N)"
  end
  if value == "Z" then
    return "Ipo Flag: Non Ipo New Listed Security (Z)"
  end
  if value == " " then
    return "Ipo Flag: Not Available (<whitespace>)"
  end

  return "Ipo Flag: Unknown("..value..")"
end

-- Dissect: Ipo Flag
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_flag.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.ipo_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Price: Denotes the IPO price to be used for intraday net change calculations.

nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_price = {}

-- Size: Ipo Price
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_price.size = 4

-- Parse: Ipo Price
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_price.parse = TvbRange.uint

-- Display: Ipo Price
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_price.display = function(value)
  return "Ipo Price: "..value
end

-- Translate: Ipo Price
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Ipo Price
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_price.parse(range)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_price.translate(raw)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.ipo_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Quotation Release Qualifier: Denotes the IPO release qualifier

nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_qualifier = {}

-- Size: Ipo Quotation Release Qualifier
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_qualifier.size = 1

-- Parse: Ipo Quotation Release Qualifier
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_qualifier.parse = TvbRange.string

-- Display: Ipo Quotation Release Qualifier
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_qualifier.labels = {
  ["A"] = "Ipo Quotation Release Qualifier: Anticipated Quotation Release Time (A)",
  ["C"] = "Ipo Quotation Release Qualifier: Ipo Release Canceled Postponed (C)",
}

nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_qualifier.display = function(value)
  return nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_qualifier.labels[value] or "Ipo Quotation Release Qualifier: Unknown("..value..")"
end

-- Dissect: Ipo Quotation Release Qualifier
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_qualifier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_qualifier.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_qualifier.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_qualifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.ipo_quotation_release_qualifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Quotation Release Time: Denotes the IPO release time, in seconds since midnight, for
-- quotation to the nearest second.

nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_time = {}

-- Size: Ipo Quotation Release Time
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_time.size = 4

-- Parse: Ipo Quotation Release Time
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_time.parse = TvbRange.uint

-- Display: Ipo Quotation Release Time
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_time.display = function(value)
  return "Ipo Quotation Release Time: "..value
end

-- Dissect: Ipo Quotation Release Time
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_time.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_time.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_time.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.ipo_quotation_release_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Classification: Identifies the security class for the issue as assigned by Nasdaq. See
-- Appendix for allowable values.

nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_classification = {}

-- Size: Issue Classification
nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_classification.size = 1

-- Parse: Issue Classification
nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_classification.parse = TvbRange.string

-- Display: Issue Classification
nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_classification.labels = {
  ["A"] = "Issue Classification: American Depositary Share (A)",
  ["B"] = "Issue Classification: Bond (B)",
  ["C"] = "Issue Classification: Common Stock (C)",
  ["F"] = "Issue Classification: Depository Receipt (F)",
  ["I"] = "Issue Classification: Sec 144 A (I)",
  ["L"] = "Issue Classification: Limited Partnership (L)",
  ["N"] = "Issue Classification: Notes (N)",
  ["O"] = "Issue Classification: Ordinary Share (O)",
  ["P"] = "Issue Classification: Preferred Stock (P)",
  ["Q"] = "Issue Classification: Other Securities (Q)",
  ["R"] = "Issue Classification: Right (R)",
  ["S"] = "Issue Classification: Shares Of Beneficial Interest (S)",
  ["T"] = "Issue Classification: Convertible Debenture (T)",
  ["U"] = "Issue Classification: Unit (U)",
  ["V"] = "Issue Classification: Units Benif Int (V)",
  ["W"] = "Issue Classification: Warrant (W)",
}

nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_classification.display = function(value)
  return nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_classification.labels[value] or "Issue Classification: Unknown("..value..")"
end

-- Dissect: Issue Classification
nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_classification.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_classification.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_classification.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_classification.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.issue_classification, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Sub Type: Identifies the security sub-type for the issue as assigned by Nasdaq. See
-- Appendix for allowable values.

nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_sub_type = {}

-- Size: Issue Sub Type
nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_sub_type.size = 2

-- Display: Issue Sub Type
nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_sub_type.labels = {
  ["A"] = "Issue Sub Type: Preferred Trust Securities (A)",
  ["AI"] = "Issue Sub Type: Alpha Index Et Ns (AI)",
  ["B"] = "Issue Sub Type: Index Based Derivative (B)",
  ["C"] = "Issue Sub Type: Common Shares (C)",
  ["CB"] = "Issue Sub Type: Commodity Based Trust Shares (CB)",
  ["CF"] = "Issue Sub Type: Commodity Futures Trust Shares (CF)",
  ["CL"] = "Issue Sub Type: Commodity Linked Securities (CL)",
  ["CM"] = "Issue Sub Type: Commodity Index Trust Shares (CM)",
  ["CO"] = "Issue Sub Type: Collateralized Mortgage Obligation (CO)",
  ["CT"] = "Issue Sub Type: Currency Trust Shares (CT)",
  ["CU"] = "Issue Sub Type: Commodity Currency Linked Securities (CU)",
  ["CW"] = "Issue Sub Type: Currency Warrants (CW)",
  ["D"] = "Issue Sub Type: Global Depositary Shares (D)",
  ["E"] = "Issue Sub Type: Etf Portfolio Depositary Receipt (E)",
  ["EG"] = "Issue Sub Type: Equity Gold Shares (EG)",
  ["EI"] = "Issue Sub Type: Etn Equity Index Linked Securities (EI)",
  ["EM"] = "Issue Sub Type: Exchange Traded Managed Funds (EM)",
  ["EN"] = "Issue Sub Type: Exchange Traded Notes (EN)",
  ["EU"] = "Issue Sub Type: Equity Units (EU)",
  ["F"] = "Issue Sub Type: Holdrs (F)",
  ["FI"] = "Issue Sub Type: Etn Fixed Income Linked Securities (FI)",
  ["FL"] = "Issue Sub Type: Etn Futures Linked Securities (FL)",
  ["G"] = "Issue Sub Type: Global Shares (G)",
  ["I"] = "Issue Sub Type: Etf Index Fund Shares (I)",
  ["IR"] = "Issue Sub Type: Interest Rate (IR)",
  ["IW"] = "Issue Sub Type: Index Warrant (IW)",
  ["IX"] = "Issue Sub Type: Index Linked Exchangeable Notes (IX)",
  ["J"] = "Issue Sub Type: Corporate Backed Trust Security (J)",
  ["L"] = "Issue Sub Type: Contingent Litigation Right (L)",
  ["LL"] = "Issue Sub Type: Limited Liability Company (LL)",
  ["M"] = "Issue Sub Type: Equity Based Derivative (M)",
  ["MF"] = "Issue Sub Type: Managed Fund Shares (MF)",
  ["ML"] = "Issue Sub Type: Etn Multi Factor Index Linked Securities (ML)",
  ["MT"] = "Issue Sub Type: Managed Trust Securities (MT)",
  ["N"] = "Issue Sub Type: Ny Registry Shares (N)",
  ["O"] = "Issue Sub Type: Open Ended Mutual Fund (O)",
  ["P"] = "Issue Sub Type: Privately Held Security (P)",
  ["PP"] = "Issue Sub Type: Poison Pill (PP)",
  ["PU"] = "Issue Sub Type: Partnership Units (PU)",
  ["Q"] = "Issue Sub Type: Closed End Funds (Q)",
  ["R"] = "Issue Sub Type: Reg S (R)",
  ["RC"] = "Issue Sub Type: Commodity Redeemable Commodity Linked Securities (RC)",
  ["RF"] = "Issue Sub Type: Etn Redeemable Futures Linked Securities (RF)",
  ["RT"] = "Issue Sub Type: Reit (RT)",
  ["RU"] = "Issue Sub Type: Commodity Redeemable Currency Linked Securities (RU)",
  ["S"] = "Issue Sub Type: Seed (S)",
  ["SC"] = "Issue Sub Type: Spot Rate Closing (SC)",
  ["SI"] = "Issue Sub Type: Spot Rate Intraday (SI)",
  ["T"] = "Issue Sub Type: Tracking Stock (T)",
  ["TC"] = "Issue Sub Type: Trust Certificates (TC)",
  ["TU"] = "Issue Sub Type: Trust Units (TU)",
  ["U"] = "Issue Sub Type: Portal (U)",
  ["V"] = "Issue Sub Type: Contingent Value Right (V)",
  ["W"] = "Issue Sub Type: Trust Issued Receipts (W)",
  ["WC"] = "Issue Sub Type: World Currency Option (WC)",
  ["X"] = "Issue Sub Type: Trust (X)",
  ["Y"] = "Issue Sub Type: Other (Y)",
  ["Z"] = "Issue Sub Type: Not Applicable (Z)",
}

nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_sub_type.display = function(value)
  return nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_sub_type.labels[value] or "Issue Sub Type: Unknown("..value..")"
end

-- Dissect: Issue Sub Type
nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_sub_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.issue_sub_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Level 1: Denotes the MWCB Level 1 Value.

nasdaq_ntxequities_bbo_itch_v2_1_2026.level_1 = {}

-- Size: Level 1
nasdaq_ntxequities_bbo_itch_v2_1_2026.level_1.size = 8

-- Parse: Level 1
nasdaq_ntxequities_bbo_itch_v2_1_2026.level_1.parse = TvbRange.uint64

-- Display: Level 1
nasdaq_ntxequities_bbo_itch_v2_1_2026.level_1.display = function(value)
  return "Level 1: "..value
end

-- Translate: Level 1
nasdaq_ntxequities_bbo_itch_v2_1_2026.level_1.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Level 1
nasdaq_ntxequities_bbo_itch_v2_1_2026.level_1.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.level_1.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxequities_bbo_itch_v2_1_2026.level_1.parse(range)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.level_1.translate(raw)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.level_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.level_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Level 2: Denotes the MWCB Level 2 Value.

nasdaq_ntxequities_bbo_itch_v2_1_2026.level_2 = {}

-- Size: Level 2
nasdaq_ntxequities_bbo_itch_v2_1_2026.level_2.size = 8

-- Parse: Level 2
nasdaq_ntxequities_bbo_itch_v2_1_2026.level_2.parse = TvbRange.uint64

-- Display: Level 2
nasdaq_ntxequities_bbo_itch_v2_1_2026.level_2.display = function(value)
  return "Level 2: "..value
end

-- Translate: Level 2
nasdaq_ntxequities_bbo_itch_v2_1_2026.level_2.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Level 2
nasdaq_ntxequities_bbo_itch_v2_1_2026.level_2.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.level_2.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxequities_bbo_itch_v2_1_2026.level_2.parse(range)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.level_2.translate(raw)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.level_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.level_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Level 3: Denotes the MWCB Level 3 Value.

nasdaq_ntxequities_bbo_itch_v2_1_2026.level_3 = {}

-- Size: Level 3
nasdaq_ntxequities_bbo_itch_v2_1_2026.level_3.size = 8

-- Parse: Level 3
nasdaq_ntxequities_bbo_itch_v2_1_2026.level_3.parse = TvbRange.uint64

-- Display: Level 3
nasdaq_ntxequities_bbo_itch_v2_1_2026.level_3.display = function(value)
  return "Level 3: "..value
end

-- Translate: Level 3
nasdaq_ntxequities_bbo_itch_v2_1_2026.level_3.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Level 3
nasdaq_ntxequities_bbo_itch_v2_1_2026.level_3.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.level_3.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxequities_bbo_itch_v2_1_2026.level_3.parse(range)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.level_3.translate(raw)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.level_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.level_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luld Reference Price Tier: Indicates which Limit Up / Limit Down price band calculation parameter
-- is to be used for the instrument.

nasdaq_ntxequities_bbo_itch_v2_1_2026.luld_reference_price_tier = {}

-- Size: Luld Reference Price Tier
nasdaq_ntxequities_bbo_itch_v2_1_2026.luld_reference_price_tier.size = 1

-- Parse: Luld Reference Price Tier
nasdaq_ntxequities_bbo_itch_v2_1_2026.luld_reference_price_tier.parse = TvbRange.string

-- Display: Luld Reference Price Tier
nasdaq_ntxequities_bbo_itch_v2_1_2026.luld_reference_price_tier.display = function(value)
  if value == "1" then
    return "Luld Reference Price Tier: Tier 1 Nms Stocks And Select Et Ps (1)"
  end
  if value == "2" then
    return "Luld Reference Price Tier: Tier 2 Nms Stocks (2)"
  end
  if value == " " then
    return "Luld Reference Price Tier: Not Available (<whitespace>)"
  end

  return "Luld Reference Price Tier: Unknown("..value..")"
end

-- Dissect: Luld Reference Price Tier
nasdaq_ntxequities_bbo_itch_v2_1_2026.luld_reference_price_tier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.luld_reference_price_tier.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.luld_reference_price_tier.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.luld_reference_price_tier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.luld_reference_price_tier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Category: Indicates Listing market or listing market tier for the issue

nasdaq_ntxequities_bbo_itch_v2_1_2026.market_category = {}

-- Size: Market Category
nasdaq_ntxequities_bbo_itch_v2_1_2026.market_category.size = 1

-- Parse: Market Category
nasdaq_ntxequities_bbo_itch_v2_1_2026.market_category.parse = TvbRange.string

-- Display: Market Category
nasdaq_ntxequities_bbo_itch_v2_1_2026.market_category.display = function(value)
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
    return "Market Category: New York Stock Exchange (N)"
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
    return "Market Category: Bats Bzx Exchange (Z)"
  end
  if value == "V" then
    return "Market Category: Investors Exchange Llc (V)"
  end
  if value == "F" then
    return "Market Category: Texas Exchange (F)"
  end
  if value == " " then
    return "Market Category: Not Available (<whitespace>)"
  end

  return "Market Category: Unknown("..value..")"
end

-- Dissect: Market Category
nasdaq_ntxequities_bbo_itch_v2_1_2026.market_category.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.market_category.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.market_category.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.market_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.market_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Code: Identifies the applicable Nasdaq market center

nasdaq_ntxequities_bbo_itch_v2_1_2026.market_code = {}

-- Size: Market Code
nasdaq_ntxequities_bbo_itch_v2_1_2026.market_code.size = 1

-- Parse: Market Code
nasdaq_ntxequities_bbo_itch_v2_1_2026.market_code.parse = TvbRange.string

-- Display: Market Code
nasdaq_ntxequities_bbo_itch_v2_1_2026.market_code.labels = {
  ["Q"] = "Market Code: Nasdaq (Q)",
  ["B"] = "Market Code: Bx (B)",
  ["X"] = "Market Code: Psx (X)",
}

nasdaq_ntxequities_bbo_itch_v2_1_2026.market_code.display = function(value)
  return nasdaq_ntxequities_bbo_itch_v2_1_2026.market_code.labels[value] or "Market Code: Unknown("..value..")"
end

-- Dissect: Market Code
nasdaq_ntxequities_bbo_itch_v2_1_2026.market_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.market_code.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.market_code.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.market_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.market_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_ntxequities_bbo_itch_v2_1_2026.message_count = {}

-- Size: Message Count
nasdaq_ntxequities_bbo_itch_v2_1_2026.message_count.size = 2

-- Parse: Message Count
nasdaq_ntxequities_bbo_itch_v2_1_2026.message_count.parse = TvbRange.uint

-- Display: Message Count
nasdaq_ntxequities_bbo_itch_v2_1_2026.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_ntxequities_bbo_itch_v2_1_2026.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.message_count.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_ntxequities_bbo_itch_v2_1_2026.message_length = {}

-- Size: Message Length
nasdaq_ntxequities_bbo_itch_v2_1_2026.message_length.size = 2

-- Parse: Message Length
nasdaq_ntxequities_bbo_itch_v2_1_2026.message_length.parse = TvbRange.uint

-- Display: Message Length
nasdaq_ntxequities_bbo_itch_v2_1_2026.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_ntxequities_bbo_itch_v2_1_2026.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.message_length.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_ntxequities_bbo_itch_v2_1_2026.message_type = {}

-- Size: Message Type
nasdaq_ntxequities_bbo_itch_v2_1_2026.message_type.size = 1

-- Parse: Message Type
nasdaq_ntxequities_bbo_itch_v2_1_2026.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_ntxequities_bbo_itch_v2_1_2026.message_type.labels = {
  ["S"] = "Message Type: System Event Message (S)",
  ["R"] = "Message Type: Stock Directory Message (R)",
  ["H"] = "Message Type: Stock Trading Action Message (H)",
  ["Y"] = "Message Type: Reg Sho Restriction Message (Y)",
  ["V"] = "Message Type: Mwcb Decline Level Message (V)",
  ["W"] = "Message Type: Mwcb Breach Message (W)",
  ["h"] = "Message Type: Operational Halt Message (h)",
  ["Q"] = "Message Type: Bbo Quotation Message (Q)",
  ["N"] = "Message Type: Price Improvement Message (N)",
  ["K"] = "Message Type: Ipo Quoting Period Update Message (K)",
}

nasdaq_ntxequities_bbo_itch_v2_1_2026.message_type.display = function(value)
  return nasdaq_ntxequities_bbo_itch_v2_1_2026.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_ntxequities_bbo_itch_v2_1_2026.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.message_type.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Operational Halt Action: Denotes the operational halt action

nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_action = {}

-- Size: Operational Halt Action
nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_action.size = 1

-- Parse: Operational Halt Action
nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_action.parse = TvbRange.string

-- Display: Operational Halt Action
nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_action.labels = {
  ["H"] = "Operational Halt Action: Halted (H)",
  ["T"] = "Operational Halt Action: Resumed (T)",
}

nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_action.display = function(value)
  return nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_action.labels[value] or "Operational Halt Action: Unknown("..value..")"
end

-- Dissect: Operational Halt Action
nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_action.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_action.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_action.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.operational_halt_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: Reflects the Market Ops or MarketWatch code for the trading state change.

nasdaq_ntxequities_bbo_itch_v2_1_2026.reason = {}

-- Size: Reason
nasdaq_ntxequities_bbo_itch_v2_1_2026.reason.size = 4

-- Display: Reason
nasdaq_ntxequities_bbo_itch_v2_1_2026.reason.display = function(value)
  if value == "T1" then
    return "Reason: Halt News Pending (T1)"
  end
  if value == "T2" then
    return "Reason: Halt News Disseminated (T2)"
  end
  if value == "T5" then
    return "Reason: Single Security Trading Pause In Affect (T5)"
  end
  if value == "T6" then
    return "Reason: Regulatory Halt (T6)"
  end
  if value == "T8" then
    return "Reason: Halt Etf (T8)"
  end
  if value == "T12" then
    return "Reason: Trading Halted (T12)"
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
    return "Reason: Operations Halt (O1)"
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
    return "Reason: Single Security Trading Pause Quotation Only Period (T7)"
  end
  if value == "R4" then
    return "Reason: Qualifications Issues Reviewed Resolved (R4)"
  end
  if value == "R9" then
    return "Reason: Filing Requirements Satisfied Resolved (R9)"
  end
  if value == "C3" then
    return "Reason: Issuer News Not Forthcoming (C3)"
  end
  if value == "C4" then
    return "Reason: Qualifications Halt Ended (C4)"
  end
  if value == "C9" then
    return "Reason: Qualifications Halt Concluded (C9)"
  end
  if value == "C11" then
    return "Reason: Trade Halt Concluded By Other Regulatory Auth (C11)"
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
nasdaq_ntxequities_bbo_itch_v2_1_2026.reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reg Sho Action: Denotes the Reg SHO Short Sale Price Test Restriction status for the issue at the
-- time of the message dissemination.

nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_action = {}

-- Size: Reg Sho Action
nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_action.size = 1

-- Parse: Reg Sho Action
nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_action.parse = TvbRange.string

-- Display: Reg Sho Action
nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_action.labels = {
  ["0"] = "Reg Sho Action: No Price Test (0)",
  ["1"] = "Reg Sho Action: Restriction In Effect (1)",
  ["2"] = "Reg Sho Action: Restriction Remains (2)",
}

nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_action.display = function(value)
  return nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_action.labels[value] or "Reg Sho Action: Unknown("..value..")"
end

-- Dissect: Reg Sho Action
nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_action.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_action.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_action.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.reg_sho_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Indicates the number of shares that represent a round lot for the issue

nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lot_size = {}

-- Size: Round Lot Size
nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lot_size.size = 4

-- Parse: Round Lot Size
nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lot_size.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lot_size.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lots Only: Indicates if Nasdaq system limits order entry for issue

nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lots_only = {}

-- Size: Round Lots Only
nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lots_only.size = 1

-- Parse: Round Lots Only
nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lots_only.parse = TvbRange.string

-- Display: Round Lots Only
nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lots_only.labels = {
  ["Y"] = "Round Lots Only: Round Lots Only (Y)",
  ["N"] = "Round Lots Only: No Restrictions (N)",
}

nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lots_only.display = function(value)
  return nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lots_only.labels[value] or "Round Lots Only: Unknown("..value..")"
end

-- Dissect: Round Lots Only
nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lots_only.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lots_only.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lots_only.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lots_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.round_lots_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Class: Indicates the primary listing market for the issue.

nasdaq_ntxequities_bbo_itch_v2_1_2026.security_class = {}

-- Size: Security Class
nasdaq_ntxequities_bbo_itch_v2_1_2026.security_class.size = 1

-- Parse: Security Class
nasdaq_ntxequities_bbo_itch_v2_1_2026.security_class.parse = TvbRange.string

-- Display: Security Class
nasdaq_ntxequities_bbo_itch_v2_1_2026.security_class.labels = {
  ["Q"] = "Security Class: Nasdaq Listed Issue (Q)",
  ["N"] = "Security Class: Nyse (N)",
  ["A"] = "Security Class: Nyse American (A)",
  ["P"] = "Security Class: Nyse Arca (P)",
  ["M"] = "Security Class: Nyse Texas (M)",
  ["Z"] = "Security Class: Bats (Z)",
  ["V"] = "Security Class: Iexg (V)",
}

nasdaq_ntxequities_bbo_itch_v2_1_2026.security_class.display = function(value)
  return nasdaq_ntxequities_bbo_itch_v2_1_2026.security_class.labels[value] or "Security Class: Unknown("..value..")"
end

-- Dissect: Security Class
nasdaq_ntxequities_bbo_itch_v2_1_2026.security_class.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.security_class.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.security_class.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.security_class.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.security_class, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

nasdaq_ntxequities_bbo_itch_v2_1_2026.sequence_number = {}

-- Size: Sequence Number
nasdaq_ntxequities_bbo_itch_v2_1_2026.sequence_number.size = 8

-- Parse: Sequence Number
nasdaq_ntxequities_bbo_itch_v2_1_2026.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
nasdaq_ntxequities_bbo_itch_v2_1_2026.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_ntxequities_bbo_itch_v2_1_2026.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.sequence_number.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

nasdaq_ntxequities_bbo_itch_v2_1_2026.session = {}

-- Size: Session
nasdaq_ntxequities_bbo_itch_v2_1_2026.session.size = 10

-- Display: Session
nasdaq_ntxequities_bbo_itch_v2_1_2026.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
nasdaq_ntxequities_bbo_itch_v2_1_2026.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.session.size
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

  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Threshold Indicator: Indicates if a security is subject to mandatory close-out of
-- short sales under SEC Rule 203(b)(3).

nasdaq_ntxequities_bbo_itch_v2_1_2026.short_sale_threshold_indicator = {}

-- Size: Short Sale Threshold Indicator
nasdaq_ntxequities_bbo_itch_v2_1_2026.short_sale_threshold_indicator.size = 1

-- Parse: Short Sale Threshold Indicator
nasdaq_ntxequities_bbo_itch_v2_1_2026.short_sale_threshold_indicator.parse = TvbRange.string

-- Display: Short Sale Threshold Indicator
nasdaq_ntxequities_bbo_itch_v2_1_2026.short_sale_threshold_indicator.display = function(value)
  if value == "Y" then
    return "Short Sale Threshold Indicator: Restricted (Y)"
  end
  if value == "N" then
    return "Short Sale Threshold Indicator: Not Restricted (N)"
  end
  if value == " " then
    return "Short Sale Threshold Indicator: Not Available (<whitespace>)"
  end

  return "Short Sale Threshold Indicator: Unknown("..value..")"
end

-- Dissect: Short Sale Threshold Indicator
nasdaq_ntxequities_bbo_itch_v2_1_2026.short_sale_threshold_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.short_sale_threshold_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.short_sale_threshold_indicator.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.short_sale_threshold_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.short_sale_threshold_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock: Denotes the security symbol for the issue in the execution system.

nasdaq_ntxequities_bbo_itch_v2_1_2026.stock = {}

-- Size: Stock
nasdaq_ntxequities_bbo_itch_v2_1_2026.stock.size = 8

-- Display: Stock
nasdaq_ntxequities_bbo_itch_v2_1_2026.stock.display = function(value)
  return "Stock: "..value
end

-- Dissect: Stock
nasdaq_ntxequities_bbo_itch_v2_1_2026.stock.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.stock.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.stock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.stock, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Stamp

nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp = {}

-- Size: Time Stamp
nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.size = 6

-- Parse: Time Stamp
nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.parse = TvbRange.uint64

-- Display: Time Stamp
nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nasdaq_ntxequities_bbo_itch_v2_1_2026.timestamp_format == 0 then
    return "Time Stamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_ntxequities_bbo_itch_v2_1_2026.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_ntxequities_bbo_itch_v2_1_2026.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Time Stamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = nasdaq_ntxequities_bbo_itch_v2_1_2026.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Time Stamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Time Stamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Time Stamp
nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.time_stamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tracking: Nasdaq internal tracking number

nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking = {}

-- Size: Tracking
nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking.size = 2

-- Parse: Tracking
nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking.parse = TvbRange.uint

-- Display: Tracking
nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking.display = function(value)
  return "Tracking: "..value
end

-- Dissect: Tracking
nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.tracking, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tracking Number: Nasdaq internal tracking number

nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number = {}

-- Size: Tracking Number
nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.size = 2

-- Parse: Tracking Number
nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.parse = TvbRange.uint

-- Display: Tracking Number
nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.display = function(value)
  return "Tracking Number: "..value
end

-- Dissect: Tracking Number
nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.parse(range)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.tracking_number, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NtxEquities Bbo Itch 2.1.2026
-----------------------------------------------------------------------

-- ***********************************************************************
-- Ipo Quoting Period Update Message: Indicates the anticipated IPO quotation release time of a
-- security.

nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quoting_period_update_message = {}

-- Size: Ipo Quoting Period Update Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quoting_period_update_message.size =
  nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.stock.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_time.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_qualifier.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_price.size

-- Display: Ipo Quoting Period Update Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quoting_period_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ipo Quoting Period Update Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quoting_period_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking: Integer
  index, tracking = nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking.dissect(buffer, index, packet, parent)

  -- Time Stamp: Timestamp
  index, time_stamp = nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_ntxequities_bbo_itch_v2_1_2026.stock.dissect(buffer, index, packet, parent)

  -- Ipo Quotation Release Time: Integer
  index, ipo_quotation_release_time = nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_time.dissect(buffer, index, packet, parent)

  -- Ipo Quotation Release Qualifier: Alphanumeric
  index, ipo_quotation_release_qualifier = nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quotation_release_qualifier.dissect(buffer, index, packet, parent)

  -- Ipo Price: Price (4)
  index, ipo_price = nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ipo Quoting Period Update Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quoting_period_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.ipo_quoting_period_update_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quoting_period_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quoting_period_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quoting_period_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Improvement Message: Indicates a retail interest indication of the Bid, Ask or both the Bid
-- and Ask for Nasdaq-listed securities.

nasdaq_ntxequities_bbo_itch_v2_1_2026.price_improvement_message = {}

-- Size: Price Improvement Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.price_improvement_message.size =
  nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.stock.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.interest_flag.size

-- Display: Price Improvement Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.price_improvement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Improvement Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.price_improvement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking: Integer
  index, tracking = nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking.dissect(buffer, index, packet, parent)

  -- Time Stamp: Timestamp
  index, time_stamp = nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_ntxequities_bbo_itch_v2_1_2026.stock.dissect(buffer, index, packet, parent)

  -- Interest Flag: Alphanumeric
  index, interest_flag = nasdaq_ntxequities_bbo_itch_v2_1_2026.interest_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Improvement Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.price_improvement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.price_improvement_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_bbo_itch_v2_1_2026.price_improvement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.price_improvement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_bbo_itch_v2_1_2026.price_improvement_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bbo Quotation Message: BBO products will broadcast a real-time update every time that the
-- exchange's best bid and offer quote is updated during the trading day.

nasdaq_ntxequities_bbo_itch_v2_1_2026.bbo_quotation_message = {}

-- Size: Bbo Quotation Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.bbo_quotation_message.size =
  nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.stock.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.security_class.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_price.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_size.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_price.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_size.size

-- Display: Bbo Quotation Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.bbo_quotation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bbo Quotation Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.bbo_quotation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Time Stamp: Timestamp
  index, time_stamp = nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_ntxequities_bbo_itch_v2_1_2026.stock.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_ntxequities_bbo_itch_v2_1_2026.security_class.dissect(buffer, index, packet, parent)

  -- Best Bid Price: Price (4)
  index, best_bid_price = nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_price.dissect(buffer, index, packet, parent)

  -- Best Bid Size: Integer
  index, best_bid_size = nasdaq_ntxequities_bbo_itch_v2_1_2026.best_bid_size.dissect(buffer, index, packet, parent)

  -- Best Offer Price: Price (4)
  index, best_offer_price = nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_price.dissect(buffer, index, packet, parent)

  -- Best Offer Size: Integer
  index, best_offer_size = nasdaq_ntxequities_bbo_itch_v2_1_2026.best_offer_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bbo Quotation Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.bbo_quotation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.bbo_quotation_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_bbo_itch_v2_1_2026.bbo_quotation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.bbo_quotation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_bbo_itch_v2_1_2026.bbo_quotation_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Operational Halt Message: The Exchange uses this message to indicate the current Operational
-- Status of a security to the trading community.

nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_message = {}

-- Size: Operational Halt Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_message.size =
  nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.stock.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.market_code.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_action.size

-- Display: Operational Halt Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Operational Halt Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Time Stamp: Timestamp
  index, time_stamp = nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_ntxequities_bbo_itch_v2_1_2026.stock.dissect(buffer, index, packet, parent)

  -- Market Code: Alpha
  index, market_code = nasdaq_ntxequities_bbo_itch_v2_1_2026.market_code.dissect(buffer, index, packet, parent)

  -- Operational Halt Action: Alpha
  index, operational_halt_action = nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Operational Halt Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.operational_halt_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mwcb Breach Message: Informs data recipients when a MWCB has breached one of the established
-- levels

nasdaq_ntxequities_bbo_itch_v2_1_2026.mwcb_breach_message = {}

-- Size: Mwcb Breach Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.mwcb_breach_message.size =
  nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.breached_level.size

-- Display: Mwcb Breach Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.mwcb_breach_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mwcb Breach Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.mwcb_breach_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Time Stamp: Timestamp
  index, time_stamp = nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.dissect(buffer, index, packet, parent)

  -- Breached Level: Alphanumeric
  index, breached_level = nasdaq_ntxequities_bbo_itch_v2_1_2026.breached_level.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mwcb Breach Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.mwcb_breach_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.mwcb_breach_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_bbo_itch_v2_1_2026.mwcb_breach_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.mwcb_breach_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_bbo_itch_v2_1_2026.mwcb_breach_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mwcb Decline Level Message: Informs data recipients what the daily MWCB breach points are set to
-- for the current trading day.

nasdaq_ntxequities_bbo_itch_v2_1_2026.mwcb_decline_level_message = {}

-- Size: Mwcb Decline Level Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.mwcb_decline_level_message.size =
  nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.level_1.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.level_2.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.level_3.size

-- Display: Mwcb Decline Level Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.mwcb_decline_level_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mwcb Decline Level Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.mwcb_decline_level_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Time Stamp: Timestamp
  index, time_stamp = nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.dissect(buffer, index, packet, parent)

  -- Level 1: Price (8)
  index, level_1 = nasdaq_ntxequities_bbo_itch_v2_1_2026.level_1.dissect(buffer, index, packet, parent)

  -- Level 2: Price (8)
  index, level_2 = nasdaq_ntxequities_bbo_itch_v2_1_2026.level_2.dissect(buffer, index, packet, parent)

  -- Level 3: Price (8)
  index, level_3 = nasdaq_ntxequities_bbo_itch_v2_1_2026.level_3.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mwcb Decline Level Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.mwcb_decline_level_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.mwcb_decline_level_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_bbo_itch_v2_1_2026.mwcb_decline_level_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.mwcb_decline_level_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_bbo_itch_v2_1_2026.mwcb_decline_level_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reg Sho Restriction Message: Nasdaq introduced the Reg SHO Short Sale Price Test Restricted
-- Indicator message format.

nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_restriction_message = {}

-- Size: Reg Sho Restriction Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_restriction_message.size =
  nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.stock.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_action.size

-- Display: Reg Sho Restriction Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_restriction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reg Sho Restriction Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_restriction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Time Stamp: Timestamp
  index, time_stamp = nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_ntxequities_bbo_itch_v2_1_2026.stock.dissect(buffer, index, packet, parent)

  -- Reg Sho Action: Alphanumeric
  index, reg_sho_action = nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reg Sho Restriction Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_restriction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.reg_sho_restriction_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_restriction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_restriction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_restriction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Trading Action Message: Nasdaq uses this administrative message to indicate the current
-- trading status of a security to the trading community.

nasdaq_ntxequities_bbo_itch_v2_1_2026.stock_trading_action_message = {}

-- Size: Stock Trading Action Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.stock_trading_action_message.size =
  nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.stock.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.security_class.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.current_trading_state.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.reason.size

-- Display: Stock Trading Action Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.stock_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Trading Action Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.stock_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Time Stamp: Timestamp
  index, time_stamp = nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_ntxequities_bbo_itch_v2_1_2026.stock.dissect(buffer, index, packet, parent)

  -- Security Class: Alphanumeric
  index, security_class = nasdaq_ntxequities_bbo_itch_v2_1_2026.security_class.dissect(buffer, index, packet, parent)

  -- Current Trading State: Alphanumeric
  index, current_trading_state = nasdaq_ntxequities_bbo_itch_v2_1_2026.current_trading_state.dissect(buffer, index, packet, parent)

  -- Reason: Alphanumeric
  index, reason = nasdaq_ntxequities_bbo_itch_v2_1_2026.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Trading Action Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.stock_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.stock_trading_action_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_bbo_itch_v2_1_2026.stock_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.stock_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_bbo_itch_v2_1_2026.stock_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Directory Message: At the start of each trading day, Nasdaq disseminates stock directory
-- messages for all active symbols in its market center system.

nasdaq_ntxequities_bbo_itch_v2_1_2026.stock_directory_message = {}

-- Size: Stock Directory Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.stock_directory_message.size =
  nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.stock.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.market_category.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.financial_status_indicator.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lot_size.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lots_only.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_classification.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_sub_type.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.authenticity.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.short_sale_threshold_indicator.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_flag.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.luld_reference_price_tier.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.etp_flag.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.etp_leverage_factor.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.inverse_indicator.size

-- Display: Stock Directory Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.stock_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Directory Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.stock_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Time Stamp: Timestamp
  index, time_stamp = nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_ntxequities_bbo_itch_v2_1_2026.stock.dissect(buffer, index, packet, parent)

  -- Market Category: Alpha
  index, market_category = nasdaq_ntxequities_bbo_itch_v2_1_2026.market_category.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Alpha
  index, financial_status_indicator = nasdaq_ntxequities_bbo_itch_v2_1_2026.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Integer
  index, round_lot_size = nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lot_size.dissect(buffer, index, packet, parent)

  -- Round Lots Only: Alpha
  index, round_lots_only = nasdaq_ntxequities_bbo_itch_v2_1_2026.round_lots_only.dissect(buffer, index, packet, parent)

  -- Issue Classification: Alpha
  index, issue_classification = nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_classification.dissect(buffer, index, packet, parent)

  -- Issue Sub Type: Alpha
  index, issue_sub_type = nasdaq_ntxequities_bbo_itch_v2_1_2026.issue_sub_type.dissect(buffer, index, packet, parent)

  -- Authenticity: Alpha
  index, authenticity = nasdaq_ntxequities_bbo_itch_v2_1_2026.authenticity.dissect(buffer, index, packet, parent)

  -- Short Sale Threshold Indicator: Alpha
  index, short_sale_threshold_indicator = nasdaq_ntxequities_bbo_itch_v2_1_2026.short_sale_threshold_indicator.dissect(buffer, index, packet, parent)

  -- Ipo Flag: Alpha
  index, ipo_flag = nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_flag.dissect(buffer, index, packet, parent)

  -- Luld Reference Price Tier: Alpha
  index, luld_reference_price_tier = nasdaq_ntxequities_bbo_itch_v2_1_2026.luld_reference_price_tier.dissect(buffer, index, packet, parent)

  -- Etp Flag: Alpha
  index, etp_flag = nasdaq_ntxequities_bbo_itch_v2_1_2026.etp_flag.dissect(buffer, index, packet, parent)

  -- Etp Leverage Factor: Integer
  index, etp_leverage_factor = nasdaq_ntxequities_bbo_itch_v2_1_2026.etp_leverage_factor.dissect(buffer, index, packet, parent)

  -- Inverse Indicator: Alpha
  index, inverse_indicator = nasdaq_ntxequities_bbo_itch_v2_1_2026.inverse_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Directory Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.stock_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.stock_directory_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_bbo_itch_v2_1_2026.stock_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.stock_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_bbo_itch_v2_1_2026.stock_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The System Event message is used to signal key market or data feed control
-- events.

nasdaq_ntxequities_bbo_itch_v2_1_2026.system_event_message = {}

-- Size: System Event Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.system_event_message.size =
  nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.event_code.size

-- Display: System Event Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxequities_bbo_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Time Stamp: Timestamp
  index, time_stamp = nasdaq_ntxequities_bbo_itch_v2_1_2026.time_stamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alphanumeric
  index, event_code = nasdaq_ntxequities_bbo_itch_v2_1_2026.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_bbo_itch_v2_1_2026.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_bbo_itch_v2_1_2026.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nasdaq_ntxequities_bbo_itch_v2_1_2026.payload = {}

-- Dispatch: Payload
nasdaq_ntxequities_bbo_itch_v2_1_2026.payload.dispatch = {
  ["S"] = nasdaq_ntxequities_bbo_itch_v2_1_2026.system_event_message.dissect,
  ["R"] = nasdaq_ntxequities_bbo_itch_v2_1_2026.stock_directory_message.dissect,
  ["H"] = nasdaq_ntxequities_bbo_itch_v2_1_2026.stock_trading_action_message.dissect,
  ["Y"] = nasdaq_ntxequities_bbo_itch_v2_1_2026.reg_sho_restriction_message.dissect,
  ["V"] = nasdaq_ntxequities_bbo_itch_v2_1_2026.mwcb_decline_level_message.dissect,
  ["W"] = nasdaq_ntxequities_bbo_itch_v2_1_2026.mwcb_breach_message.dissect,
  ["h"] = nasdaq_ntxequities_bbo_itch_v2_1_2026.operational_halt_message.dissect,
  ["Q"] = nasdaq_ntxequities_bbo_itch_v2_1_2026.bbo_quotation_message.dissect,
  ["N"] = nasdaq_ntxequities_bbo_itch_v2_1_2026.price_improvement_message.dissect,
  ["K"] = nasdaq_ntxequities_bbo_itch_v2_1_2026.ipo_quoting_period_update_message.dissect,
}

-- Dissect: Payload
nasdaq_ntxequities_bbo_itch_v2_1_2026.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_ntxequities_bbo_itch_v2_1_2026.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

nasdaq_ntxequities_bbo_itch_v2_1_2026.message_header = {}

-- Size: Message Header
nasdaq_ntxequities_bbo_itch_v2_1_2026.message_header.size =
  nasdaq_ntxequities_bbo_itch_v2_1_2026.message_length.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.message_type.size

-- Display: Message Header
nasdaq_ntxequities_bbo_itch_v2_1_2026.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_ntxequities_bbo_itch_v2_1_2026.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_ntxequities_bbo_itch_v2_1_2026.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 10 values
  index, message_type = nasdaq_ntxequities_bbo_itch_v2_1_2026.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_ntxequities_bbo_itch_v2_1_2026.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.message_header, buffer(offset, 0))
    local index = nasdaq_ntxequities_bbo_itch_v2_1_2026.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_bbo_itch_v2_1_2026.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

nasdaq_ntxequities_bbo_itch_v2_1_2026.message = {}

-- Read runtime size of: Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_ntxequities_bbo_itch_v2_1_2026.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.message_sequence_number, UInt64.new(nasdaq_ntxequities_bbo_itch_v2_1_2026.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_ntxequities_bbo_itch_v2_1_2026.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 10 branches
  index = nasdaq_ntxequities_bbo_itch_v2_1_2026.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nasdaq_ntxequities_bbo_itch_v2_1_2026.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_ntxequities_bbo_itch_v2_1_2026.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.message, buffer(offset, 0))
    local current = nasdaq_ntxequities_bbo_itch_v2_1_2026.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_ntxequities_bbo_itch_v2_1_2026.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

nasdaq_ntxequities_bbo_itch_v2_1_2026.end_of_session = {}

-- Display: End Of Session
nasdaq_ntxequities_bbo_itch_v2_1_2026.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_ntxequities_bbo_itch_v2_1_2026.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

nasdaq_ntxequities_bbo_itch_v2_1_2026.heartbeat = {}

-- Display: Heartbeat
nasdaq_ntxequities_bbo_itch_v2_1_2026.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_ntxequities_bbo_itch_v2_1_2026.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_ntxequities_bbo_itch_v2_1_2026.messages = {}

-- Dispatch: Messages
nasdaq_ntxequities_bbo_itch_v2_1_2026.messages.dispatch = {
  [0] = nasdaq_ntxequities_bbo_itch_v2_1_2026.heartbeat.dissect,
  [65535] = nasdaq_ntxequities_bbo_itch_v2_1_2026.end_of_session.dissect,
}

-- Dissect: Messages
nasdaq_ntxequities_bbo_itch_v2_1_2026.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_ntxequities_bbo_itch_v2_1_2026.messages.dispatch[message_count]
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
    offset = nasdaq_ntxequities_bbo_itch_v2_1_2026.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

nasdaq_ntxequities_bbo_itch_v2_1_2026.packet_header = {}

-- Size: Packet Header
nasdaq_ntxequities_bbo_itch_v2_1_2026.packet_header.size =
  nasdaq_ntxequities_bbo_itch_v2_1_2026.session.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.sequence_number.size + 
  nasdaq_ntxequities_bbo_itch_v2_1_2026.message_count.size

-- Display: Packet Header
nasdaq_ntxequities_bbo_itch_v2_1_2026.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_ntxequities_bbo_itch_v2_1_2026.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_ntxequities_bbo_itch_v2_1_2026.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_ntxequities_bbo_itch_v2_1_2026.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_ntxequities_bbo_itch_v2_1_2026.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_ntxequities_bbo_itch_v2_1_2026.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_ntxequities_bbo_itch_v2_1_2026.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_ntxequities_bbo_itch_v2_1_2026.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_bbo_itch_v2_1_2026.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_bbo_itch_v2_1_2026.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

nasdaq_ntxequities_bbo_itch_v2_1_2026.packet = {}

-- Verify required size of Udp packet
nasdaq_ntxequities_bbo_itch_v2_1_2026.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_ntxequities_bbo_itch_v2_1_2026.packet_header.size
end

-- Dissect Packet
nasdaq_ntxequities_bbo_itch_v2_1_2026.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_ntxequities_bbo_itch_v2_1_2026.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = nasdaq_ntxequities_bbo_itch_v2_1_2026.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.init()
end

-- Dissector for Nasdaq NtxEquities Bbo Itch 2.1.2026
function omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_ntxequities_bbo_itch_v2_1_2026, buffer(), omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.description, "("..buffer:len().." Bytes)")
  return nasdaq_ntxequities_bbo_itch_v2_1_2026.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NtxEquities Bbo Itch 2.1.2026 (Udp)
local function omi_nasdaq_ntxequities_bbo_itch_v2_1_2026_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_ntxequities_bbo_itch_v2_1_2026.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_ntxequities_bbo_itch_v2_1_2026
  omi_nasdaq_ntxequities_bbo_itch_v2_1_2026.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nasdaq NtxEquities Bbo Itch 2.1.2026
omi_nasdaq_ntxequities_bbo_itch_v2_1_2026:register_heuristic("udp", omi_nasdaq_ntxequities_bbo_itch_v2_1_2026_udp_heuristic)

-- Register Nasdaq NtxEquities Bbo Itch 2.1.2026 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_ntxequities_bbo_itch_v2_1_2026)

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
