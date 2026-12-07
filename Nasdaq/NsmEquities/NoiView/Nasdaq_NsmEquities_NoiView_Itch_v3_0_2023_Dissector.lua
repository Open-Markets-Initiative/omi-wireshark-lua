-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NsmEquities NoiView Itch 3.0.2023 Protocol
local omi_nasdaq_nsmequities_noiview_itch_v3_0_2023 = Proto("Omi.Nasdaq.NsmEquities.NoiView.Itch.v3.0.2023", "Nasdaq NsmEquities NoiView Itch 3.0.2023")

-- Protocol table
local nasdaq_nsmequities_noiview_itch_v3_0_2023 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NsmEquities NoiView Itch 3.0.2023 Fields
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.authenticity = ProtoField.new("Authenticity", "nasdaq.nsmequities.noiview.itch.v3.0.2023.authenticity", ftypes.STRING, nil, nil, nil, "Denotes if an issue or quoting participant record is set-up in NASDAQ systems in a live/production, test, or demo state. Please note that firms should only show live issues and quoting participants on public quotation displays.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.cross_price = ProtoField.new("Cross Price", "nasdaq.nsmequities.noiview.itch.v3.0.2023.crossprice", ftypes.DOUBLE, nil, nil, nil, "The price at which the cross occurred. Refer to Data Types for field processing notes.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.cross_type = ProtoField.new("Cross Type", "nasdaq.nsmequities.noiview.itch.v3.0.2023.crosstype", ftypes.STRING, nil, nil, nil, "Denotes the type of Nasdaq cross for which the NOII message is being generated")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.current_reference_price = ProtoField.new("Current Reference Price", "nasdaq.nsmequities.noiview.itch.v3.0.2023.currentreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Indicates price at which the NOII shares are being calculated.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.current_trading_state = ProtoField.new("Current Trading State", "nasdaq.nsmequities.noiview.itch.v3.0.2023.currenttradingstate", ftypes.STRING, nil, nil, nil, "Reflects the current trading state for the issue")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.etp_flag = ProtoField.new("Etp Flag", "nasdaq.nsmequities.noiview.itch.v3.0.2023.etpflag", ftypes.STRING, nil, nil, nil, "Indicates whether the security is an exchange traded product (ETP):")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.etp_leverage_factor = ProtoField.new("Etp Leverage Factor", "nasdaq.nsmequities.noiview.itch.v3.0.2023.etpleveragefactor", ftypes.UINT32, nil, nil, nil, "Tracks the integral relationship of the ETP to the underlying index. Leverage Factor is rounded to the nearest integer. ETP Leverage Factor currently not supported for Non-Nasdaq listed ETPs.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.event_code = ProtoField.new("Event Code", "nasdaq.nsmequities.noiview.itch.v3.0.2023.eventcode", ftypes.STRING, nil, nil, nil, "System Event Codes")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.far_price = ProtoField.new("Far Price", "nasdaq.nsmequities.noiview.itch.v3.0.2023.farprice", ftypes.DOUBLE, nil, nil, nil, "A hypothetical auction-clearing price for cross orders only.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.financial_status_indicator = ProtoField.new("Financial Status Indicator", "nasdaq.nsmequities.noiview.itch.v3.0.2023.financialstatusindicator", ftypes.STRING, nil, nil, nil, "For NASDAQ-listed issues, this field indicates when a firm is not in compliance with NASDAQ continued listing requirements.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.imbalance_direction = ProtoField.new("Imbalance Direction", "nasdaq.nsmequities.noiview.itch.v3.0.2023.imbalancedirection", ftypes.STRING, nil, nil, nil, "Indicates the market side of the imbalance")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.imbalance_shares = ProtoField.new("Imbalance Shares", "nasdaq.nsmequities.noiview.itch.v3.0.2023.imbalanceshares", ftypes.UINT64, nil, nil, nil, "Number of shares not paired at the Current Reference Price.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.inverse_indicator = ProtoField.new("Inverse Indicator", "nasdaq.nsmequities.noiview.itch.v3.0.2023.inverseindicator", ftypes.STRING, nil, nil, nil, "Indicates the directional relationship between the ETP and underlying index. Example: An ETP Leverage Factor of 3 and an Inverse value of ‘Y’ indicates the ETP will decrease by a value of 3.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.ipo_flag = ProtoField.new("Ipo Flag", "nasdaq.nsmequities.noiview.itch.v3.0.2023.ipoflag", ftypes.STRING, nil, nil, nil, "Indicates if the NASDAQ security is set up for IPO release. This field is intended to help NASDAQ market participant firms comply with FINRA Rule 5131(b).")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.ipo_price = ProtoField.new("Ipo Price", "nasdaq.nsmequities.noiview.itch.v3.0.2023.ipoprice", ftypes.DOUBLE, nil, nil, nil, "Denotes the IPO price to be used for intraday net change calculations.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.ipo_quotation_release_qualifier = ProtoField.new("Ipo Quotation Release Qualifier", "nasdaq.nsmequities.noiview.itch.v3.0.2023.ipoquotationreleasequalifier", ftypes.STRING, nil, nil, nil, "IPO Quotation Release Qualifier Code")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.ipo_quotation_release_time = ProtoField.new("Ipo Quotation Release Time", "nasdaq.nsmequities.noiview.itch.v3.0.2023.ipoquotationreleasetime", ftypes.UINT32, nil, nil, nil, "Denotes the IPO release time for quotation to the nearest second. Format: HHMMSS")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.issue_classification = ProtoField.new("Issue Classification", "nasdaq.nsmequities.noiview.itch.v3.0.2023.issueclassification", ftypes.STRING, nil, nil, nil, "Identifies the security class for the issue as assigned by NASDAQ. See Appendix for allowable values.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.issue_sub_type = ProtoField.new("Issue Sub Type", "nasdaq.nsmequities.noiview.itch.v3.0.2023.issuesubtype", ftypes.STRING, nil, nil, nil, "Identifies the security sub-type for the issue as assigned by NASDAQ. See Appendix for allowable values.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.lower_price_range_collar = ProtoField.new("Lower Price Range Collar", "nasdaq.nsmequities.noiview.itch.v3.0.2023.lowerpricerangecollar", ftypes.DOUBLE, nil, nil, nil, "Indicates the price of the Lower Auction Collar Threshold")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.luld_reference_price_tier = ProtoField.new("Luld Reference Price Tier", "nasdaq.nsmequities.noiview.itch.v3.0.2023.luldreferencepricetier", ftypes.STRING, nil, nil, nil, "Indicates which Limit Up / Limit Down price band calculation parameter is to be used for the instrument.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.market_category = ProtoField.new("Market Category", "nasdaq.nsmequities.noiview.itch.v3.0.2023.marketcategory", ftypes.STRING, nil, nil, nil, "Indicates Listing market or listing market tier for the issue")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.match_number = ProtoField.new("Match Number", "nasdaq.nsmequities.noiview.itch.v3.0.2023.matchnumber", ftypes.UINT64, nil, nil, nil, "The Nasdaq generated day-unique Match Number of this execution.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.maximum_allowable_price = ProtoField.new("Maximum Allowable Price", "nasdaq.nsmequities.noiview.itch.v3.0.2023.maximumallowableprice", ftypes.DOUBLE, nil, nil, nil, "80% above Registration Statement Highest Price")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.message_count = ProtoField.new("Message Count", "nasdaq.nsmequities.noiview.itch.v3.0.2023.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.message_length = ProtoField.new("Message Length", "nasdaq.nsmequities.noiview.itch.v3.0.2023.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.message_type = ProtoField.new("Message Type", "nasdaq.nsmequities.noiview.itch.v3.0.2023.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.minimum_allowable_price = ProtoField.new("Minimum Allowable Price", "nasdaq.nsmequities.noiview.itch.v3.0.2023.minimumallowableprice", ftypes.DOUBLE, nil, nil, nil, "20% below Registration Statement Lower Price")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.near_execution_price = ProtoField.new("Near Execution Price", "nasdaq.nsmequities.noiview.itch.v3.0.2023.nearexecutionprice", ftypes.DOUBLE, nil, nil, nil, "The current reference price when the DLCR volatility test has successfully passed")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.near_execution_time = ProtoField.new("Near Execution Time", "nasdaq.nsmequities.noiview.itch.v3.0.2023.nearexecutiontime", ftypes.UINT64, nil, nil, nil, "The time at which the near execution price was set")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.near_price = ProtoField.new("Near Price", "nasdaq.nsmequities.noiview.itch.v3.0.2023.nearprice", ftypes.DOUBLE, nil, nil, nil, "A hypothetical auction-clearing price for cross orders as well as continuous orders.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.open_eligibility_status = ProtoField.new("Open Eligibility Status", "nasdaq.nsmequities.noiview.itch.v3.0.2023.openeligibilitystatus", ftypes.STRING, nil, nil, nil, "Indicates if the security is eligible to be released for trading")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.paired_shares = ProtoField.new("Paired Shares", "nasdaq.nsmequities.noiview.itch.v3.0.2023.pairedshares", ftypes.UINT64, nil, nil, nil, "Indicates the total number of shares that are eligible to be matched at the Current Reference Price.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.price_variation_indicator = ProtoField.new("Price Variation Indicator", "nasdaq.nsmequities.noiview.itch.v3.0.2023.pricevariationindicator", ftypes.STRING, nil, nil, nil, "This field indicates the absolute value of the percentage of deviation of the Near Indicative Clearing Price to the nearest Current Reference Price.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.reason = ProtoField.new("Reason", "nasdaq.nsmequities.noiview.itch.v3.0.2023.reason", ftypes.STRING, nil, nil, nil, "Reflects the Market Ops or MarketWatch code for the trading state change.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.reg_sho_action = ProtoField.new("Reg Sho Action", "nasdaq.nsmequities.noiview.itch.v3.0.2023.regshoaction", ftypes.STRING, nil, nil, nil, "Denotes the Reg SHO Short Sale Price Test Restriction status for the issue at the time of the message dissemination")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.round_lot_size = ProtoField.new("Round Lot Size", "nasdaq.nsmequities.noiview.itch.v3.0.2023.roundlotsize", ftypes.UINT32, nil, nil, nil, "Denotes the number of shares that represent a round lot for the issue")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.round_lots_only = ProtoField.new("Round Lots Only", "nasdaq.nsmequities.noiview.itch.v3.0.2023.roundlotsonly", ftypes.STRING, nil, nil, nil, "Indicates if NASDAQ system limits order entry for issue")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.nsmequities.noiview.itch.v3.0.2023.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.session = ProtoField.new("Session", "nasdaq.nsmequities.noiview.itch.v3.0.2023.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.shares = ProtoField.new("Shares", "nasdaq.nsmequities.noiview.itch.v3.0.2023.shares", ftypes.UINT64, nil, nil, nil, "The number of shares matched in the Nasdaq Cross.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.short_sale_threshold_indicator = ProtoField.new("Short Sale Threshold Indicator", "nasdaq.nsmequities.noiview.itch.v3.0.2023.shortsalethresholdindicator", ftypes.STRING, nil, nil, nil, "Indicates if a security is subject to mandatory close-out of short sales under SEC Rule 203(b)(3).")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.stock = ProtoField.new("Stock", "nasdaq.nsmequities.noiview.itch.v3.0.2023.stock", ftypes.STRING, nil, nil, nil, "Denotes the security symbol for the issue in the NASDAQ execution system.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.nsmequities.noiview.itch.v3.0.2023.timestamp", ftypes.UINT64, nil, nil, nil, "Time at which the system event was generated.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.tracking_number = ProtoField.new("Tracking Number", "nasdaq.nsmequities.noiview.itch.v3.0.2023.trackingnumber", ftypes.UINT16, nil, nil, nil, "NASDAQ internal tracking number")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.upper_price_range_collar = ProtoField.new("Upper Price Range Collar", "nasdaq.nsmequities.noiview.itch.v3.0.2023.upperpricerangecollar", ftypes.DOUBLE, nil, nil, nil, "Indicates the price of the Upper Auction Collar Threshold")

-- Nasdaq NsmEquities NoiView Itch 3.0.2023 Framing
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.message = ProtoField.new("Message", "nasdaq.nsmequities.noiview.itch.v3.0.2023.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.message_header = ProtoField.new("Message Header", "nasdaq.nsmequities.noiview.itch.v3.0.2023.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.packet = ProtoField.new("Packet", "nasdaq.nsmequities.noiview.itch.v3.0.2023.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.nsmequities.noiview.itch.v3.0.2023.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- Nasdaq NsmEquities NoiView 3.0.2023 Application Messages
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.cross_trade_message = ProtoField.new("Cross Trade Message", "nasdaq.nsmequities.noiview.itch.v3.0.2023.crosstrademessage", ftypes.STRING, nil, nil, nil, "Cross Trade message indicates that Nasdaq has completed its cross process for a specific security. Nasdaq sends out a Cross Trade message for all active issues in the system following the Opening, Closing and EMC cross events. Firms may use the Cross Trade message to determine when the cross for each security has been completed.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.direct_listing_with_capital_raise_message = ProtoField.new("Direct Listing With Capital Raise Message", "nasdaq.nsmequities.noiview.itch.v3.0.2023.directlistingwithcapitalraisemessage", ftypes.STRING, nil, nil, nil, "Disseminated only for Direct Listing with Capital Raise (DLCR) securities, once per second once the DLCR volatility test has successfully passed.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.ipo_quoting_period_update_message = ProtoField.new("Ipo Quoting Period Update Message", "nasdaq.nsmequities.noiview.itch.v3.0.2023.ipoquotingperiodupdatemessage", ftypes.STRING, nil, nil, nil, "Indicates the anticipated IPO quotation release time of a security.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.noii_message = ProtoField.new("Noii Message", "nasdaq.nsmequities.noiview.itch.v3.0.2023.noiimessage", ftypes.STRING, nil, nil, nil, "Nasdaq disseminates NOII data at 5-second intervals in the minutes leading up to the Nasdaq Opening and Closing Crosses as well as the IPO/Halt Crosses")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.reg_sho_restriction_message = ProtoField.new("Reg Sho Restriction Message", "nasdaq.nsmequities.noiview.itch.v3.0.2023.regshorestrictionmessage", ftypes.STRING, nil, nil, nil, "NASDAQ processes orders based on the most Reg SHO Restriction status value.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.stock_directory_message = ProtoField.new("Stock Directory Message", "nasdaq.nsmequities.noiview.itch.v3.0.2023.stockdirectorymessage", ftypes.STRING, nil, nil, nil, "At the start of each trading day, Nasdaq disseminates stock directory messages for all active symbols in the Nasdaq execution system.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.stock_trading_action_message = ProtoField.new("Stock Trading Action Message", "nasdaq.nsmequities.noiview.itch.v3.0.2023.stocktradingactionmessage", ftypes.STRING, nil, nil, nil, "NASDAQ uses this administrative message to indicate the current trading status of a security to the trading community.")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.nsmequities.noiview.itch.v3.0.2023.systemeventmessage", ftypes.STRING, nil, nil, nil, "Reflects the number of seconds past midnight that the Timestamp message was generated.")

-- Nasdaq NsmEquities NoiView 3.0.2023 Session Messages
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.nsmequities.noiview.itch.v3.0.2023.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.nsmequities.noiview.itch.v3.0.2023.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- Nasdaq NsmEquities NoiView Itch 3.0.2023 Generated Fields
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.message_index = ProtoField.new("Message Index", "nasdaq.nsmequities.noiview.itch.v3.0.2023.messageindex", ftypes.UINT16)
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.nsmequities.noiview.itch.v3.0.2023.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Nasdaq NsmEquities NoiView Itch 3.0.2023 Formatting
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
nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq NsmEquities NoiView Itch 3.0.2023 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Nasdaq NsmEquities NoiView Itch 3.0.2023 Show Options
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.prefs.show_headers then
    show.headers = omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.prefs.show_headers
  end
  if show.structs ~= omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.prefs.show_structs then
    show.structs = omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.prefs.show_indexes then
    show.indexes = omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.prefs.show_sequences then
    show.sequences = omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.prefs.show_sequences
  end
  if nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp_format ~= omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.prefs.timestamp_format then
    nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp_format = omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.prefs.timestamp_format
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
-- Nasdaq NsmEquities NoiView Itch 3.0.2023 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Authenticity: Denotes if an issue or quoting participant record is set-up in NASDAQ systems in a
-- live/production, test, or demo state. Please note that firms should only show live issues and
-- quoting participants on public quotation displays.

nasdaq_nsmequities_noiview_itch_v3_0_2023.authenticity = {}

-- Size: Authenticity
nasdaq_nsmequities_noiview_itch_v3_0_2023.authenticity.size = 1

-- Parse: Authenticity
nasdaq_nsmequities_noiview_itch_v3_0_2023.authenticity.parse = TvbRange.string

-- Display: Authenticity
nasdaq_nsmequities_noiview_itch_v3_0_2023.authenticity.labels = {
  ["P"] = "Authenticity: Live Production (P)",
  ["T"] = "Authenticity: Test (T)",
}

nasdaq_nsmequities_noiview_itch_v3_0_2023.authenticity.display = function(value)
  return nasdaq_nsmequities_noiview_itch_v3_0_2023.authenticity.labels[value] or "Authenticity: Unknown("..value..")"
end

-- Dissect: Authenticity
nasdaq_nsmequities_noiview_itch_v3_0_2023.authenticity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.authenticity.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.authenticity.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.authenticity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.authenticity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Price: The price at which the cross occurred. Refer to Data Types for field processing
-- notes.

nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_price = {}

-- Size: Cross Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_price.size = 4

-- Parse: Cross Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_price.parse = TvbRange.uint

-- Display: Cross Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_price.display = function(value)
  return "Cross Price: "..value
end

-- Translate: Cross Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Cross Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_price.parse(range)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_price.translate(raw)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.cross_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Type: Denotes the type of Nasdaq cross for which the NOII message is being generated

nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_type = {}

-- Size: Cross Type
nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_type.size = 1

-- Parse: Cross Type
nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_type.parse = TvbRange.string

-- Display: Cross Type
nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_type.labels = {
  ["O"] = "Cross Type: Opening Cross (O)",
  ["C"] = "Cross Type: Closing Cross (C)",
  ["H"] = "Cross Type: Cross Halted Or Paused (H)",
}

nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_type.display = function(value)
  return nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_type.labels[value] or "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_type.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.cross_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Reference Price: Indicates price at which the NOII shares are being calculated.

nasdaq_nsmequities_noiview_itch_v3_0_2023.current_reference_price = {}

-- Size: Current Reference Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.current_reference_price.size = 4

-- Parse: Current Reference Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.current_reference_price.parse = TvbRange.uint

-- Display: Current Reference Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.current_reference_price.display = function(value)
  return "Current Reference Price: "..value
end

-- Translate: Current Reference Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.current_reference_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Current Reference Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.current_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.current_reference_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_noiview_itch_v3_0_2023.current_reference_price.parse(range)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.current_reference_price.translate(raw)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.current_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.current_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Trading State: Reflects the current trading state for the issue

nasdaq_nsmequities_noiview_itch_v3_0_2023.current_trading_state = {}

-- Size: Current Trading State
nasdaq_nsmequities_noiview_itch_v3_0_2023.current_trading_state.size = 1

-- Parse: Current Trading State
nasdaq_nsmequities_noiview_itch_v3_0_2023.current_trading_state.parse = TvbRange.string

-- Display: Current Trading State
nasdaq_nsmequities_noiview_itch_v3_0_2023.current_trading_state.labels = {
  ["H"] = "Current Trading State: Halted (H)",
  ["P"] = "Current Trading State: Paused (P)",
  ["T"] = "Current Trading State: Trading (T)",
}

nasdaq_nsmequities_noiview_itch_v3_0_2023.current_trading_state.display = function(value)
  return nasdaq_nsmequities_noiview_itch_v3_0_2023.current_trading_state.labels[value] or "Current Trading State: Unknown("..value..")"
end

-- Dissect: Current Trading State
nasdaq_nsmequities_noiview_itch_v3_0_2023.current_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.current_trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.current_trading_state.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.current_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.current_trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Etp Flag: Indicates whether the security is an exchange traded product (ETP):

nasdaq_nsmequities_noiview_itch_v3_0_2023.etp_flag = {}

-- Size: Etp Flag
nasdaq_nsmequities_noiview_itch_v3_0_2023.etp_flag.size = 1

-- Parse: Etp Flag
nasdaq_nsmequities_noiview_itch_v3_0_2023.etp_flag.parse = TvbRange.string

-- Display: Etp Flag
nasdaq_nsmequities_noiview_itch_v3_0_2023.etp_flag.display = function(value)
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
nasdaq_nsmequities_noiview_itch_v3_0_2023.etp_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.etp_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.etp_flag.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.etp_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.etp_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Etp Leverage Factor: Tracks the integral relationship of the ETP to the underlying index.
-- Leverage Factor is rounded to the nearest integer. ETP Leverage Factor currently not supported
-- for Non-Nasdaq listed ETPs.

nasdaq_nsmequities_noiview_itch_v3_0_2023.etp_leverage_factor = {}

-- Size: Etp Leverage Factor
nasdaq_nsmequities_noiview_itch_v3_0_2023.etp_leverage_factor.size = 4

-- Parse: Etp Leverage Factor
nasdaq_nsmequities_noiview_itch_v3_0_2023.etp_leverage_factor.parse = TvbRange.uint

-- Display: Etp Leverage Factor
nasdaq_nsmequities_noiview_itch_v3_0_2023.etp_leverage_factor.display = function(value)
  return "Etp Leverage Factor: "..value
end

-- Dissect: Etp Leverage Factor
nasdaq_nsmequities_noiview_itch_v3_0_2023.etp_leverage_factor.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.etp_leverage_factor.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.etp_leverage_factor.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.etp_leverage_factor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.etp_leverage_factor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: System Event Codes

nasdaq_nsmequities_noiview_itch_v3_0_2023.event_code = {}

-- Size: Event Code
nasdaq_nsmequities_noiview_itch_v3_0_2023.event_code.size = 1

-- Parse: Event Code
nasdaq_nsmequities_noiview_itch_v3_0_2023.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_nsmequities_noiview_itch_v3_0_2023.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Market Hours (Q)",
  ["X"] = "Event Code: Clear Noii Opening Cross Data (X)",
  ["M"] = "Event Code: End Of Market Hours (M)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
}

nasdaq_nsmequities_noiview_itch_v3_0_2023.event_code.display = function(value)
  return nasdaq_nsmequities_noiview_itch_v3_0_2023.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_nsmequities_noiview_itch_v3_0_2023.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.event_code.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Far Price: A hypothetical auction-clearing price for cross orders only.

nasdaq_nsmequities_noiview_itch_v3_0_2023.far_price = {}

-- Size: Far Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.far_price.size = 4

-- Parse: Far Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.far_price.parse = TvbRange.uint

-- Display: Far Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.far_price.display = function(value)
  return "Far Price: "..value
end

-- Translate: Far Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.far_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Far Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.far_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.far_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_noiview_itch_v3_0_2023.far_price.parse(range)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.far_price.translate(raw)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.far_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.far_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Status Indicator: For NASDAQ-listed issues, this field indicates when a firm is not in
-- compliance with NASDAQ continued listing requirements.

nasdaq_nsmequities_noiview_itch_v3_0_2023.financial_status_indicator = {}

-- Size: Financial Status Indicator
nasdaq_nsmequities_noiview_itch_v3_0_2023.financial_status_indicator.size = 1

-- Parse: Financial Status Indicator
nasdaq_nsmequities_noiview_itch_v3_0_2023.financial_status_indicator.parse = TvbRange.string

-- Display: Financial Status Indicator
nasdaq_nsmequities_noiview_itch_v3_0_2023.financial_status_indicator.display = function(value)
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
nasdaq_nsmequities_noiview_itch_v3_0_2023.financial_status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.financial_status_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.financial_status_indicator.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.financial_status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.financial_status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Direction: Indicates the market side of the imbalance

nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_direction = {}

-- Size: Imbalance Direction
nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_direction.size = 1

-- Parse: Imbalance Direction
nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_direction.parse = TvbRange.string

-- Display: Imbalance Direction
nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_direction.labels = {
  ["B"] = "Imbalance Direction: Buy Imbalance (B)",
  ["S"] = "Imbalance Direction: Sell Imbalance (S)",
  ["N"] = "Imbalance Direction: No Imbalance (N)",
  ["O"] = "Imbalance Direction: Insufficient Orders (O)",
  ["P"] = "Imbalance Direction: Paused (P)",
}

nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_direction.display = function(value)
  return nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_direction.labels[value] or "Imbalance Direction: Unknown("..value..")"
end

-- Dissect: Imbalance Direction
nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_direction.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_direction.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_direction.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_direction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.imbalance_direction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Shares: Number of shares not paired at the Current Reference Price.

nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_shares = {}

-- Size: Imbalance Shares
nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_shares.size = 8

-- Parse: Imbalance Shares
nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_shares.parse = TvbRange.uint64

-- Display: Imbalance Shares
nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_shares.display = function(value)
  return "Imbalance Shares: "..value
end

-- Dissect: Imbalance Shares
nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_shares.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_shares.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.imbalance_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inverse Indicator: Indicates the directional relationship between the ETP and underlying index.
-- Example: An ETP Leverage Factor of 3 and an Inverse value of ‘Y’ indicates the ETP will decrease
-- by a value of 3.

nasdaq_nsmequities_noiview_itch_v3_0_2023.inverse_indicator = {}

-- Size: Inverse Indicator
nasdaq_nsmequities_noiview_itch_v3_0_2023.inverse_indicator.size = 1

-- Parse: Inverse Indicator
nasdaq_nsmequities_noiview_itch_v3_0_2023.inverse_indicator.parse = TvbRange.string

-- Display: Inverse Indicator
nasdaq_nsmequities_noiview_itch_v3_0_2023.inverse_indicator.labels = {
  ["Y"] = "Inverse Indicator: Inverse Etp (Y)",
  ["N"] = "Inverse Indicator: Not Inverse Etp (N)",
}

nasdaq_nsmequities_noiview_itch_v3_0_2023.inverse_indicator.display = function(value)
  return nasdaq_nsmequities_noiview_itch_v3_0_2023.inverse_indicator.labels[value] or "Inverse Indicator: Unknown("..value..")"
end

-- Dissect: Inverse Indicator
nasdaq_nsmequities_noiview_itch_v3_0_2023.inverse_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.inverse_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.inverse_indicator.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.inverse_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.inverse_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Flag: Indicates if the NASDAQ security is set up for IPO release. This field is intended to
-- help NASDAQ market participant firms comply with FINRA Rule 5131(b).

nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_flag = {}

-- Size: Ipo Flag
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_flag.size = 1

-- Parse: Ipo Flag
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_flag.parse = TvbRange.string

-- Display: Ipo Flag
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_flag.display = function(value)
  if value == "Y" then
    return "Ipo Flag: Set Up For Ipo Release (Y)"
  end
  if value == "N" then
    return "Ipo Flag: Not Set Up For Ipo Release (N)"
  end
  if value == " " then
    return "Ipo Flag: Not Available (<whitespace>)"
  end

  return "Ipo Flag: Unknown("..value..")"
end

-- Dissect: Ipo Flag
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_flag.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.ipo_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Price: Denotes the IPO price to be used for intraday net change calculations.

nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_price = {}

-- Size: Ipo Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_price.size = 4

-- Parse: Ipo Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_price.parse = TvbRange.uint

-- Display: Ipo Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_price.display = function(value)
  return "Ipo Price: "..value
end

-- Translate: Ipo Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Ipo Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_price.parse(range)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_price.translate(raw)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.ipo_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Quotation Release Qualifier: IPO Quotation Release Qualifier Code

nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_qualifier = {}

-- Size: Ipo Quotation Release Qualifier
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_qualifier.size = 1

-- Parse: Ipo Quotation Release Qualifier
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_qualifier.parse = TvbRange.string

-- Display: Ipo Quotation Release Qualifier
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_qualifier.labels = {
  ["A"] = "Ipo Quotation Release Qualifier: Anticipated Quotation Release Time (A)",
  ["C"] = "Ipo Quotation Release Qualifier: Ipo Release Canceled Or Postponed (C)",
}

nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_qualifier.display = function(value)
  return nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_qualifier.labels[value] or "Ipo Quotation Release Qualifier: Unknown("..value..")"
end

-- Dissect: Ipo Quotation Release Qualifier
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_qualifier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_qualifier.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_qualifier.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_qualifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.ipo_quotation_release_qualifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Quotation Release Time: Denotes the IPO release time for quotation to the nearest second.
-- Format: HHMMSS

nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_time = {}

-- Size: Ipo Quotation Release Time
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_time.size = 4

-- Parse: Ipo Quotation Release Time
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_time.parse = TvbRange.uint

-- Display: Ipo Quotation Release Time
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_time.display = function(value)
  local hour = math.floor(value / 10000)
  local minute = math.floor(value / 100) % 100
  local second = value % 100

  return string.format("Ipo Quotation Release Time: %02d:%02d:%02d", hour, minute, second)
end

-- Dissect: Ipo Quotation Release Time
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_time.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_time.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_time.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.ipo_quotation_release_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Classification: Identifies the security class for the issue as assigned by NASDAQ. See
-- Appendix for allowable values.

nasdaq_nsmequities_noiview_itch_v3_0_2023.issue_classification = {}

-- Size: Issue Classification
nasdaq_nsmequities_noiview_itch_v3_0_2023.issue_classification.size = 1

-- Parse: Issue Classification
nasdaq_nsmequities_noiview_itch_v3_0_2023.issue_classification.parse = TvbRange.string

-- Display: Issue Classification
nasdaq_nsmequities_noiview_itch_v3_0_2023.issue_classification.display = function(value)
  return "Issue Classification: "..value
end

-- Dissect: Issue Classification
nasdaq_nsmequities_noiview_itch_v3_0_2023.issue_classification.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.issue_classification.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.issue_classification.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.issue_classification.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.issue_classification, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Sub Type: Identifies the security sub-type for the issue as assigned by NASDAQ. See
-- Appendix for allowable values.

nasdaq_nsmequities_noiview_itch_v3_0_2023.issue_sub_type = {}

-- Size: Issue Sub Type
nasdaq_nsmequities_noiview_itch_v3_0_2023.issue_sub_type.size = 2

-- Display: Issue Sub Type
nasdaq_nsmequities_noiview_itch_v3_0_2023.issue_sub_type.display = function(value)
  return "Issue Sub Type: "..value
end

-- Dissect: Issue Sub Type
nasdaq_nsmequities_noiview_itch_v3_0_2023.issue_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.issue_sub_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.issue_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.issue_sub_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Price Range Collar: Indicates the price of the Lower Auction Collar Threshold

nasdaq_nsmequities_noiview_itch_v3_0_2023.lower_price_range_collar = {}

-- Size: Lower Price Range Collar
nasdaq_nsmequities_noiview_itch_v3_0_2023.lower_price_range_collar.size = 4

-- Parse: Lower Price Range Collar
nasdaq_nsmequities_noiview_itch_v3_0_2023.lower_price_range_collar.parse = TvbRange.uint

-- Display: Lower Price Range Collar
nasdaq_nsmequities_noiview_itch_v3_0_2023.lower_price_range_collar.display = function(value)
  return "Lower Price Range Collar: "..value
end

-- Translate: Lower Price Range Collar
nasdaq_nsmequities_noiview_itch_v3_0_2023.lower_price_range_collar.translate = function(raw)
  return raw/10000
end

-- Dissect: Lower Price Range Collar
nasdaq_nsmequities_noiview_itch_v3_0_2023.lower_price_range_collar.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.lower_price_range_collar.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_noiview_itch_v3_0_2023.lower_price_range_collar.parse(range)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.lower_price_range_collar.translate(raw)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.lower_price_range_collar.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.lower_price_range_collar, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luld Reference Price Tier: Indicates which Limit Up / Limit Down price band calculation parameter
-- is to be used for the instrument.

nasdaq_nsmequities_noiview_itch_v3_0_2023.luld_reference_price_tier = {}

-- Size: Luld Reference Price Tier
nasdaq_nsmequities_noiview_itch_v3_0_2023.luld_reference_price_tier.size = 1

-- Parse: Luld Reference Price Tier
nasdaq_nsmequities_noiview_itch_v3_0_2023.luld_reference_price_tier.parse = TvbRange.string

-- Display: Luld Reference Price Tier
nasdaq_nsmequities_noiview_itch_v3_0_2023.luld_reference_price_tier.display = function(value)
  if value == "1" then
    return "Luld Reference Price Tier: Tier 1 (1)"
  end
  if value == "2" then
    return "Luld Reference Price Tier: Tier 2 (2)"
  end
  if value == " " then
    return "Luld Reference Price Tier: Not Applicable (<whitespace>)"
  end

  return "Luld Reference Price Tier: Unknown("..value..")"
end

-- Dissect: Luld Reference Price Tier
nasdaq_nsmequities_noiview_itch_v3_0_2023.luld_reference_price_tier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.luld_reference_price_tier.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.luld_reference_price_tier.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.luld_reference_price_tier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.luld_reference_price_tier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Category: Indicates Listing market or listing market tier for the issue

nasdaq_nsmequities_noiview_itch_v3_0_2023.market_category = {}

-- Size: Market Category
nasdaq_nsmequities_noiview_itch_v3_0_2023.market_category.size = 1

-- Parse: Market Category
nasdaq_nsmequities_noiview_itch_v3_0_2023.market_category.parse = TvbRange.string

-- Display: Market Category
nasdaq_nsmequities_noiview_itch_v3_0_2023.market_category.display = function(value)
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
    return "Market Category: Nyse Mkt (A)"
  end
  if value == "P" then
    return "Market Category: Nyse Arca (P)"
  end
  if value == "Z" then
    return "Market Category: Bats Z (Z)"
  end
  if value == "V" then
    return "Market Category: Investors Exchange (V)"
  end
  if value == " " then
    return "Market Category: Na (<whitespace>)"
  end

  return "Market Category: Unknown("..value..")"
end

-- Dissect: Market Category
nasdaq_nsmequities_noiview_itch_v3_0_2023.market_category.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.market_category.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.market_category.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.market_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.market_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: The Nasdaq generated day-unique Match Number of this execution.

nasdaq_nsmequities_noiview_itch_v3_0_2023.match_number = {}

-- Size: Match Number
nasdaq_nsmequities_noiview_itch_v3_0_2023.match_number.size = 8

-- Parse: Match Number
nasdaq_nsmequities_noiview_itch_v3_0_2023.match_number.parse = TvbRange.uint64

-- Display: Match Number
nasdaq_nsmequities_noiview_itch_v3_0_2023.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
nasdaq_nsmequities_noiview_itch_v3_0_2023.match_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.match_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.match_number.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maximum Allowable Price: 80% above Registration Statement Highest Price

nasdaq_nsmequities_noiview_itch_v3_0_2023.maximum_allowable_price = {}

-- Size: Maximum Allowable Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.maximum_allowable_price.size = 4

-- Parse: Maximum Allowable Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.maximum_allowable_price.parse = TvbRange.uint

-- Display: Maximum Allowable Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.maximum_allowable_price.display = function(value)
  return "Maximum Allowable Price: "..value
end

-- Translate: Maximum Allowable Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.maximum_allowable_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Maximum Allowable Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.maximum_allowable_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.maximum_allowable_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_noiview_itch_v3_0_2023.maximum_allowable_price.parse(range)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.maximum_allowable_price.translate(raw)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.maximum_allowable_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.maximum_allowable_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_nsmequities_noiview_itch_v3_0_2023.message_count = {}

-- Size: Message Count
nasdaq_nsmequities_noiview_itch_v3_0_2023.message_count.size = 2

-- Parse: Message Count
nasdaq_nsmequities_noiview_itch_v3_0_2023.message_count.parse = TvbRange.uint

-- Display: Message Count
nasdaq_nsmequities_noiview_itch_v3_0_2023.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_nsmequities_noiview_itch_v3_0_2023.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.message_count.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_nsmequities_noiview_itch_v3_0_2023.message_length = {}

-- Size: Message Length
nasdaq_nsmequities_noiview_itch_v3_0_2023.message_length.size = 2

-- Parse: Message Length
nasdaq_nsmequities_noiview_itch_v3_0_2023.message_length.parse = TvbRange.uint

-- Display: Message Length
nasdaq_nsmequities_noiview_itch_v3_0_2023.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_nsmequities_noiview_itch_v3_0_2023.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.message_length.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_nsmequities_noiview_itch_v3_0_2023.message_type = {}

-- Size: Message Type
nasdaq_nsmequities_noiview_itch_v3_0_2023.message_type.size = 1

-- Parse: Message Type
nasdaq_nsmequities_noiview_itch_v3_0_2023.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_nsmequities_noiview_itch_v3_0_2023.message_type.labels = {
  ["S"] = "Message Type: System Event Message (S)",
  ["R"] = "Message Type: Stock Directory Message (R)",
  ["H"] = "Message Type: Stock Trading Action Message (H)",
  ["Y"] = "Message Type: Reg Sho Restriction Message (Y)",
  ["I"] = "Message Type: Noii Message (I)",
  ["Q"] = "Message Type: Cross Trade Message (Q)",
  ["K"] = "Message Type: Ipo Quoting Period Update Message (K)",
  ["O"] = "Message Type: Direct Listing With Capital Raise Message (O)",
}

nasdaq_nsmequities_noiview_itch_v3_0_2023.message_type.display = function(value)
  return nasdaq_nsmequities_noiview_itch_v3_0_2023.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_nsmequities_noiview_itch_v3_0_2023.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.message_type.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Allowable Price: 20% below Registration Statement Lower Price

nasdaq_nsmequities_noiview_itch_v3_0_2023.minimum_allowable_price = {}

-- Size: Minimum Allowable Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.minimum_allowable_price.size = 4

-- Parse: Minimum Allowable Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.minimum_allowable_price.parse = TvbRange.uint

-- Display: Minimum Allowable Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.minimum_allowable_price.display = function(value)
  return "Minimum Allowable Price: "..value
end

-- Translate: Minimum Allowable Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.minimum_allowable_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Minimum Allowable Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.minimum_allowable_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.minimum_allowable_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_noiview_itch_v3_0_2023.minimum_allowable_price.parse(range)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.minimum_allowable_price.translate(raw)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.minimum_allowable_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.minimum_allowable_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Near Execution Price: The current reference price when the DLCR volatility test has successfully
-- passed

nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_price = {}

-- Size: Near Execution Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_price.size = 4

-- Parse: Near Execution Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_price.parse = TvbRange.uint

-- Display: Near Execution Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_price.display = function(value)
  return "Near Execution Price: "..value
end

-- Translate: Near Execution Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Near Execution Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_price.parse(range)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_price.translate(raw)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.near_execution_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Near Execution Time: The time at which the near execution price was set

nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_time = {}

-- Size: Near Execution Time
nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_time.size = 8

-- Parse: Near Execution Time
nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_time.parse = TvbRange.uint64

-- Display: Near Execution Time
nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_time.display = function(value)
  return "Near Execution Time: "..value
end

-- Dissect: Near Execution Time
nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_time.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_time.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_time.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.near_execution_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Near Price: A hypothetical auction-clearing price for cross orders as well as continuous orders.

nasdaq_nsmequities_noiview_itch_v3_0_2023.near_price = {}

-- Size: Near Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.near_price.size = 4

-- Parse: Near Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.near_price.parse = TvbRange.uint

-- Display: Near Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.near_price.display = function(value)
  return "Near Price: "..value
end

-- Translate: Near Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.near_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Near Price
nasdaq_nsmequities_noiview_itch_v3_0_2023.near_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.near_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_noiview_itch_v3_0_2023.near_price.parse(range)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.near_price.translate(raw)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.near_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.near_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Eligibility Status: Indicates if the security is eligible to be released for trading

nasdaq_nsmequities_noiview_itch_v3_0_2023.open_eligibility_status = {}

-- Size: Open Eligibility Status
nasdaq_nsmequities_noiview_itch_v3_0_2023.open_eligibility_status.size = 1

-- Parse: Open Eligibility Status
nasdaq_nsmequities_noiview_itch_v3_0_2023.open_eligibility_status.parse = TvbRange.string

-- Display: Open Eligibility Status
nasdaq_nsmequities_noiview_itch_v3_0_2023.open_eligibility_status.labels = {
  ["N"] = "Open Eligibility Status: Not Eligible (N)",
  ["Y"] = "Open Eligibility Status: Eligible (Y)",
}

nasdaq_nsmequities_noiview_itch_v3_0_2023.open_eligibility_status.display = function(value)
  return nasdaq_nsmequities_noiview_itch_v3_0_2023.open_eligibility_status.labels[value] or "Open Eligibility Status: Unknown("..value..")"
end

-- Dissect: Open Eligibility Status
nasdaq_nsmequities_noiview_itch_v3_0_2023.open_eligibility_status.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.open_eligibility_status.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.open_eligibility_status.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.open_eligibility_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.open_eligibility_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Paired Shares: Indicates the total number of shares that are eligible to be matched at the
-- Current Reference Price.

nasdaq_nsmequities_noiview_itch_v3_0_2023.paired_shares = {}

-- Size: Paired Shares
nasdaq_nsmequities_noiview_itch_v3_0_2023.paired_shares.size = 8

-- Parse: Paired Shares
nasdaq_nsmequities_noiview_itch_v3_0_2023.paired_shares.parse = TvbRange.uint64

-- Display: Paired Shares
nasdaq_nsmequities_noiview_itch_v3_0_2023.paired_shares.display = function(value)
  return "Paired Shares: "..value
end

-- Dissect: Paired Shares
nasdaq_nsmequities_noiview_itch_v3_0_2023.paired_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.paired_shares.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.paired_shares.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.paired_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.paired_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Variation Indicator: This field indicates the absolute value of the percentage of deviation
-- of the Near Indicative Clearing Price to the nearest Current Reference Price.

nasdaq_nsmequities_noiview_itch_v3_0_2023.price_variation_indicator = {}

-- Size: Price Variation Indicator
nasdaq_nsmequities_noiview_itch_v3_0_2023.price_variation_indicator.size = 1

-- Parse: Price Variation Indicator
nasdaq_nsmequities_noiview_itch_v3_0_2023.price_variation_indicator.parse = TvbRange.string

-- Display: Price Variation Indicator
nasdaq_nsmequities_noiview_itch_v3_0_2023.price_variation_indicator.display = function(value)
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
nasdaq_nsmequities_noiview_itch_v3_0_2023.price_variation_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.price_variation_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.price_variation_indicator.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.price_variation_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.price_variation_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: Reflects the Market Ops or MarketWatch code for the trading state change.

nasdaq_nsmequities_noiview_itch_v3_0_2023.reason = {}

-- Size: Reason
nasdaq_nsmequities_noiview_itch_v3_0_2023.reason.size = 4

-- Display: Reason
nasdaq_nsmequities_noiview_itch_v3_0_2023.reason.display = function(value)
  return "Reason: "..value
end

-- Dissect: Reason
nasdaq_nsmequities_noiview_itch_v3_0_2023.reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reg Sho Action: Denotes the Reg SHO Short Sale Price Test Restriction status for the issue at the
-- time of the message dissemination

nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_action = {}

-- Size: Reg Sho Action
nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_action.size = 1

-- Parse: Reg Sho Action
nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_action.parse = TvbRange.string

-- Display: Reg Sho Action
nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_action.labels = {
  ["0"] = "Reg Sho Action: No Price Test (0)",
  ["1"] = "Reg Sho Action: Reg Sho Short Sale Price Test Restriction (1)",
  ["2"] = "Reg Sho Action: Test Restriction Remains (2)",
}

nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_action.display = function(value)
  return nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_action.labels[value] or "Reg Sho Action: Unknown("..value..")"
end

-- Dissect: Reg Sho Action
nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_action.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_action.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_action.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.reg_sho_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Denotes the number of shares that represent a round lot for the issue

nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lot_size = {}

-- Size: Round Lot Size
nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lot_size.size = 4

-- Parse: Round Lot Size
nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lot_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lot_size.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lots Only: Indicates if NASDAQ system limits order entry for issue

nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lots_only = {}

-- Size: Round Lots Only
nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lots_only.size = 1

-- Parse: Round Lots Only
nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lots_only.parse = TvbRange.string

-- Display: Round Lots Only
nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lots_only.labels = {
  ["Y"] = "Round Lots Only: Round Lots Only (Y)",
  ["N"] = "Round Lots Only: No Restrictions (N)",
}

nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lots_only.display = function(value)
  return nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lots_only.labels[value] or "Round Lots Only: Unknown("..value..")"
end

-- Dissect: Round Lots Only
nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lots_only.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lots_only.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lots_only.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lots_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.round_lots_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

nasdaq_nsmequities_noiview_itch_v3_0_2023.sequence_number = {}

-- Size: Sequence Number
nasdaq_nsmequities_noiview_itch_v3_0_2023.sequence_number.size = 8

-- Parse: Sequence Number
nasdaq_nsmequities_noiview_itch_v3_0_2023.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
nasdaq_nsmequities_noiview_itch_v3_0_2023.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_nsmequities_noiview_itch_v3_0_2023.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.sequence_number.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

nasdaq_nsmequities_noiview_itch_v3_0_2023.session = {}

-- Size: Session
nasdaq_nsmequities_noiview_itch_v3_0_2023.session.size = 10

-- Display: Session
nasdaq_nsmequities_noiview_itch_v3_0_2023.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
nasdaq_nsmequities_noiview_itch_v3_0_2023.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.session.size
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

  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares: The number of shares matched in the Nasdaq Cross.

nasdaq_nsmequities_noiview_itch_v3_0_2023.shares = {}

-- Size: Shares
nasdaq_nsmequities_noiview_itch_v3_0_2023.shares.size = 8

-- Parse: Shares
nasdaq_nsmequities_noiview_itch_v3_0_2023.shares.parse = TvbRange.uint64

-- Display: Shares
nasdaq_nsmequities_noiview_itch_v3_0_2023.shares.display = function(value)
  return "Shares: "..value
end

-- Dissect: Shares
nasdaq_nsmequities_noiview_itch_v3_0_2023.shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.shares.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.shares.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Threshold Indicator: Indicates if a security is subject to mandatory close-out of
-- short sales under SEC Rule 203(b)(3).

nasdaq_nsmequities_noiview_itch_v3_0_2023.short_sale_threshold_indicator = {}

-- Size: Short Sale Threshold Indicator
nasdaq_nsmequities_noiview_itch_v3_0_2023.short_sale_threshold_indicator.size = 1

-- Parse: Short Sale Threshold Indicator
nasdaq_nsmequities_noiview_itch_v3_0_2023.short_sale_threshold_indicator.parse = TvbRange.string

-- Display: Short Sale Threshold Indicator
nasdaq_nsmequities_noiview_itch_v3_0_2023.short_sale_threshold_indicator.display = function(value)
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
nasdaq_nsmequities_noiview_itch_v3_0_2023.short_sale_threshold_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.short_sale_threshold_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.short_sale_threshold_indicator.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.short_sale_threshold_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.short_sale_threshold_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock: Denotes the security symbol for the issue in the NASDAQ execution system.

nasdaq_nsmequities_noiview_itch_v3_0_2023.stock = {}

-- Size: Stock
nasdaq_nsmequities_noiview_itch_v3_0_2023.stock.size = 8

-- Display: Stock
nasdaq_nsmequities_noiview_itch_v3_0_2023.stock.display = function(value)
  return "Stock: "..value
end

-- Dissect: Stock
nasdaq_nsmequities_noiview_itch_v3_0_2023.stock.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.stock.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.stock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.stock, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Time at which the system event was generated.

nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp = {}

-- Size: Timestamp
nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.size = 6

-- Parse: Timestamp
nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tracking Number: NASDAQ internal tracking number

nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number = {}

-- Size: Tracking Number
nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.size = 2

-- Parse: Tracking Number
nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.parse = TvbRange.uint

-- Display: Tracking Number
nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.display = function(value)
  return "Tracking Number: "..value
end

-- Dissect: Tracking Number
nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.parse(range)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.tracking_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper Price Range Collar: Indicates the price of the Upper Auction Collar Threshold

nasdaq_nsmequities_noiview_itch_v3_0_2023.upper_price_range_collar = {}

-- Size: Upper Price Range Collar
nasdaq_nsmequities_noiview_itch_v3_0_2023.upper_price_range_collar.size = 4

-- Parse: Upper Price Range Collar
nasdaq_nsmequities_noiview_itch_v3_0_2023.upper_price_range_collar.parse = TvbRange.uint

-- Display: Upper Price Range Collar
nasdaq_nsmequities_noiview_itch_v3_0_2023.upper_price_range_collar.display = function(value)
  return "Upper Price Range Collar: "..value
end

-- Translate: Upper Price Range Collar
nasdaq_nsmequities_noiview_itch_v3_0_2023.upper_price_range_collar.translate = function(raw)
  return raw/10000
end

-- Dissect: Upper Price Range Collar
nasdaq_nsmequities_noiview_itch_v3_0_2023.upper_price_range_collar.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_noiview_itch_v3_0_2023.upper_price_range_collar.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_noiview_itch_v3_0_2023.upper_price_range_collar.parse(range)
  local value = nasdaq_nsmequities_noiview_itch_v3_0_2023.upper_price_range_collar.translate(raw)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.upper_price_range_collar.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.upper_price_range_collar, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NsmEquities NoiView Itch 3.0.2023
-----------------------------------------------------------------------

-- ***********************************************************************
-- Direct Listing With Capital Raise Message: Disseminated only for Direct Listing with Capital
-- Raise (DLCR) securities, once per second once the DLCR volatility test has successfully passed.

nasdaq_nsmequities_noiview_itch_v3_0_2023.direct_listing_with_capital_raise_message = {}

-- Size: Direct Listing With Capital Raise Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.direct_listing_with_capital_raise_message.size =
  nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.stock.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.open_eligibility_status.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.minimum_allowable_price.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.maximum_allowable_price.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_price.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_time.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.lower_price_range_collar.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.upper_price_range_collar.size

-- Display: Direct Listing With Capital Raise Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.direct_listing_with_capital_raise_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Direct Listing With Capital Raise Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.direct_listing_with_capital_raise_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_noiview_itch_v3_0_2023.stock.dissect(buffer, index, packet, parent)

  -- Open Eligibility Status: Alpha
  index, open_eligibility_status = nasdaq_nsmequities_noiview_itch_v3_0_2023.open_eligibility_status.dissect(buffer, index, packet, parent)

  -- Minimum Allowable Price: Price (4)
  index, minimum_allowable_price = nasdaq_nsmequities_noiview_itch_v3_0_2023.minimum_allowable_price.dissect(buffer, index, packet, parent)

  -- Maximum Allowable Price: Price (4)
  index, maximum_allowable_price = nasdaq_nsmequities_noiview_itch_v3_0_2023.maximum_allowable_price.dissect(buffer, index, packet, parent)

  -- Near Execution Price: Price (4)
  index, near_execution_price = nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_price.dissect(buffer, index, packet, parent)

  -- Near Execution Time: Integer
  index, near_execution_time = nasdaq_nsmequities_noiview_itch_v3_0_2023.near_execution_time.dissect(buffer, index, packet, parent)

  -- Lower Price Range Collar: Price (4)
  index, lower_price_range_collar = nasdaq_nsmequities_noiview_itch_v3_0_2023.lower_price_range_collar.dissect(buffer, index, packet, parent)

  -- Upper Price Range Collar: Price (4)
  index, upper_price_range_collar = nasdaq_nsmequities_noiview_itch_v3_0_2023.upper_price_range_collar.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Direct Listing With Capital Raise Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.direct_listing_with_capital_raise_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.direct_listing_with_capital_raise_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_itch_v3_0_2023.direct_listing_with_capital_raise_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.direct_listing_with_capital_raise_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_itch_v3_0_2023.direct_listing_with_capital_raise_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ipo Quoting Period Update Message: Indicates the anticipated IPO quotation release time of a
-- security.

nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quoting_period_update_message = {}

-- Size: Ipo Quoting Period Update Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quoting_period_update_message.size =
  nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.stock.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_time.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_qualifier.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_price.size

-- Display: Ipo Quoting Period Update Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quoting_period_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ipo Quoting Period Update Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quoting_period_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_noiview_itch_v3_0_2023.stock.dissect(buffer, index, packet, parent)

  -- Ipo Quotation Release Time: Integer
  index, ipo_quotation_release_time = nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_time.dissect(buffer, index, packet, parent)

  -- Ipo Quotation Release Qualifier: Alphanumeric
  index, ipo_quotation_release_qualifier = nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quotation_release_qualifier.dissect(buffer, index, packet, parent)

  -- Ipo Price: Price (4)
  index, ipo_price = nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ipo Quoting Period Update Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quoting_period_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.ipo_quoting_period_update_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quoting_period_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quoting_period_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quoting_period_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cross Trade Message: Cross Trade message indicates that Nasdaq has completed its cross process
-- for a specific security. Nasdaq sends out a Cross Trade message for all active issues in the
-- system following the Opening, Closing and EMC cross events. Firms may use the Cross Trade message
-- to determine when the cross for each security has been completed.

nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_trade_message = {}

-- Size: Cross Trade Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_trade_message.size =
  nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.shares.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.stock.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_price.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.match_number.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_type.size

-- Display: Cross Trade Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cross Trade Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.dissect(buffer, index, packet, parent)

  -- Shares: Integer
  index, shares = nasdaq_nsmequities_noiview_itch_v3_0_2023.shares.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_noiview_itch_v3_0_2023.stock.dissect(buffer, index, packet, parent)

  -- Cross Price: Price (4)
  index, cross_price = nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_price.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = nasdaq_nsmequities_noiview_itch_v3_0_2023.match_number.dissect(buffer, index, packet, parent)

  -- Cross Type: Alphanumeric
  index, cross_type = nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cross Trade Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.cross_trade_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Noii Message: Nasdaq disseminates NOII data at 5-second intervals in the minutes leading up to
-- the Nasdaq Opening and Closing Crosses as well as the IPO/Halt Crosses

nasdaq_nsmequities_noiview_itch_v3_0_2023.noii_message = {}

-- Size: Noii Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.noii_message.size =
  nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.paired_shares.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_shares.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_direction.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.stock.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.far_price.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.near_price.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.current_reference_price.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_type.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.price_variation_indicator.size

-- Display: Noii Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.noii_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Noii Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.noii_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.dissect(buffer, index, packet, parent)

  -- Paired Shares: Integer
  index, paired_shares = nasdaq_nsmequities_noiview_itch_v3_0_2023.paired_shares.dissect(buffer, index, packet, parent)

  -- Imbalance Shares: Integer
  index, imbalance_shares = nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_shares.dissect(buffer, index, packet, parent)

  -- Imbalance Direction: Alphanumeric
  index, imbalance_direction = nasdaq_nsmequities_noiview_itch_v3_0_2023.imbalance_direction.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_noiview_itch_v3_0_2023.stock.dissect(buffer, index, packet, parent)

  -- Far Price: Price (4)
  index, far_price = nasdaq_nsmequities_noiview_itch_v3_0_2023.far_price.dissect(buffer, index, packet, parent)

  -- Near Price: Price (4)
  index, near_price = nasdaq_nsmequities_noiview_itch_v3_0_2023.near_price.dissect(buffer, index, packet, parent)

  -- Current Reference Price: Price (4)
  index, current_reference_price = nasdaq_nsmequities_noiview_itch_v3_0_2023.current_reference_price.dissect(buffer, index, packet, parent)

  -- Cross Type: Alphanumeric
  index, cross_type = nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_type.dissect(buffer, index, packet, parent)

  -- Price Variation Indicator: Alphanumeric
  index, price_variation_indicator = nasdaq_nsmequities_noiview_itch_v3_0_2023.price_variation_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Noii Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.noii_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.noii_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_itch_v3_0_2023.noii_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.noii_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_itch_v3_0_2023.noii_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reg Sho Restriction Message: NASDAQ processes orders based on the most Reg SHO Restriction status
-- value.

nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_restriction_message = {}

-- Size: Reg Sho Restriction Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_restriction_message.size =
  nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.stock.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_action.size

-- Display: Reg Sho Restriction Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_restriction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reg Sho Restriction Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_restriction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_noiview_itch_v3_0_2023.stock.dissect(buffer, index, packet, parent)

  -- Reg Sho Action: Alphanumeric
  index, reg_sho_action = nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reg Sho Restriction Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_restriction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.reg_sho_restriction_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_restriction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_restriction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_restriction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Trading Action Message: NASDAQ uses this administrative message to indicate the current
-- trading status of a security to the trading community.

nasdaq_nsmequities_noiview_itch_v3_0_2023.stock_trading_action_message = {}

-- Size: Stock Trading Action Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.stock_trading_action_message.size =
  nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.stock.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.current_trading_state.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.reason.size

-- Display: Stock Trading Action Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.stock_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Trading Action Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.stock_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_noiview_itch_v3_0_2023.stock.dissect(buffer, index, packet, parent)

  -- Current Trading State: Alphanumeric
  index, current_trading_state = nasdaq_nsmequities_noiview_itch_v3_0_2023.current_trading_state.dissect(buffer, index, packet, parent)

  -- Reason: Alphanumeric
  index, reason = nasdaq_nsmequities_noiview_itch_v3_0_2023.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Trading Action Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.stock_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.stock_trading_action_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_itch_v3_0_2023.stock_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.stock_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_itch_v3_0_2023.stock_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Directory Message: At the start of each trading day, Nasdaq disseminates stock directory
-- messages for all active symbols in the Nasdaq execution system.

nasdaq_nsmequities_noiview_itch_v3_0_2023.stock_directory_message = {}

-- Size: Stock Directory Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.stock_directory_message.size =
  nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.stock.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.market_category.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.financial_status_indicator.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lot_size.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lots_only.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.issue_classification.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.issue_sub_type.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.authenticity.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.short_sale_threshold_indicator.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_flag.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.luld_reference_price_tier.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.etp_flag.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.etp_leverage_factor.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.inverse_indicator.size

-- Display: Stock Directory Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.stock_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Directory Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.stock_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_noiview_itch_v3_0_2023.stock.dissect(buffer, index, packet, parent)

  -- Market Category: Alphanumeric
  index, market_category = nasdaq_nsmequities_noiview_itch_v3_0_2023.market_category.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Alphanumeric
  index, financial_status_indicator = nasdaq_nsmequities_noiview_itch_v3_0_2023.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Integer
  index, round_lot_size = nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lot_size.dissect(buffer, index, packet, parent)

  -- Round Lots Only: Alphanumeric
  index, round_lots_only = nasdaq_nsmequities_noiview_itch_v3_0_2023.round_lots_only.dissect(buffer, index, packet, parent)

  -- Issue Classification: Alphanumeric
  index, issue_classification = nasdaq_nsmequities_noiview_itch_v3_0_2023.issue_classification.dissect(buffer, index, packet, parent)

  -- Issue Sub Type: Alphanumeric
  index, issue_sub_type = nasdaq_nsmequities_noiview_itch_v3_0_2023.issue_sub_type.dissect(buffer, index, packet, parent)

  -- Authenticity: Alphanumeric
  index, authenticity = nasdaq_nsmequities_noiview_itch_v3_0_2023.authenticity.dissect(buffer, index, packet, parent)

  -- Short Sale Threshold Indicator: Alphanumeric
  index, short_sale_threshold_indicator = nasdaq_nsmequities_noiview_itch_v3_0_2023.short_sale_threshold_indicator.dissect(buffer, index, packet, parent)

  -- Ipo Flag: Alphanumeric
  index, ipo_flag = nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_flag.dissect(buffer, index, packet, parent)

  -- Luld Reference Price Tier: Alphanumeric
  index, luld_reference_price_tier = nasdaq_nsmequities_noiview_itch_v3_0_2023.luld_reference_price_tier.dissect(buffer, index, packet, parent)

  -- Etp Flag: Alphanumeric
  index, etp_flag = nasdaq_nsmequities_noiview_itch_v3_0_2023.etp_flag.dissect(buffer, index, packet, parent)

  -- Etp Leverage Factor: Integer
  index, etp_leverage_factor = nasdaq_nsmequities_noiview_itch_v3_0_2023.etp_leverage_factor.dissect(buffer, index, packet, parent)

  -- Inverse Indicator: Alphanumeric
  index, inverse_indicator = nasdaq_nsmequities_noiview_itch_v3_0_2023.inverse_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Directory Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.stock_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.stock_directory_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_itch_v3_0_2023.stock_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.stock_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_itch_v3_0_2023.stock_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: Reflects the number of seconds past midnight that the Timestamp message was
-- generated.

nasdaq_nsmequities_noiview_itch_v3_0_2023.system_event_message = {}

-- Size: System Event Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.system_event_message.size =
  nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.event_code.size

-- Display: System Event Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_noiview_itch_v3_0_2023.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nsmequities_noiview_itch_v3_0_2023.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nasdaq_nsmequities_noiview_itch_v3_0_2023.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_itch_v3_0_2023.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_itch_v3_0_2023.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nasdaq_nsmequities_noiview_itch_v3_0_2023.payload = {}

-- Dispatch: Payload
nasdaq_nsmequities_noiview_itch_v3_0_2023.payload.dispatch = {
  ["S"] = nasdaq_nsmequities_noiview_itch_v3_0_2023.system_event_message.dissect,
  ["R"] = nasdaq_nsmequities_noiview_itch_v3_0_2023.stock_directory_message.dissect,
  ["H"] = nasdaq_nsmequities_noiview_itch_v3_0_2023.stock_trading_action_message.dissect,
  ["Y"] = nasdaq_nsmequities_noiview_itch_v3_0_2023.reg_sho_restriction_message.dissect,
  ["I"] = nasdaq_nsmequities_noiview_itch_v3_0_2023.noii_message.dissect,
  ["Q"] = nasdaq_nsmequities_noiview_itch_v3_0_2023.cross_trade_message.dissect,
  ["K"] = nasdaq_nsmequities_noiview_itch_v3_0_2023.ipo_quoting_period_update_message.dissect,
  ["O"] = nasdaq_nsmequities_noiview_itch_v3_0_2023.direct_listing_with_capital_raise_message.dissect,
}

-- Dissect: Payload
nasdaq_nsmequities_noiview_itch_v3_0_2023.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_nsmequities_noiview_itch_v3_0_2023.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

nasdaq_nsmequities_noiview_itch_v3_0_2023.message_header = {}

-- Size: Message Header
nasdaq_nsmequities_noiview_itch_v3_0_2023.message_header.size =
  nasdaq_nsmequities_noiview_itch_v3_0_2023.message_length.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.message_type.size

-- Display: Message Header
nasdaq_nsmequities_noiview_itch_v3_0_2023.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_nsmequities_noiview_itch_v3_0_2023.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_nsmequities_noiview_itch_v3_0_2023.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 8 values
  index, message_type = nasdaq_nsmequities_noiview_itch_v3_0_2023.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_nsmequities_noiview_itch_v3_0_2023.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.message_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_itch_v3_0_2023.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_itch_v3_0_2023.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

nasdaq_nsmequities_noiview_itch_v3_0_2023.message = {}

-- Read runtime size of: Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_nsmequities_noiview_itch_v3_0_2023.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.message_sequence_number, UInt64.new(nasdaq_nsmequities_noiview_itch_v3_0_2023.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_nsmequities_noiview_itch_v3_0_2023.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 8 branches
  index = nasdaq_nsmequities_noiview_itch_v3_0_2023.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nasdaq_nsmequities_noiview_itch_v3_0_2023.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_nsmequities_noiview_itch_v3_0_2023.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.message, buffer(offset, 0))
    local current = nasdaq_nsmequities_noiview_itch_v3_0_2023.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_nsmequities_noiview_itch_v3_0_2023.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

nasdaq_nsmequities_noiview_itch_v3_0_2023.end_of_session = {}

-- Display: End Of Session
nasdaq_nsmequities_noiview_itch_v3_0_2023.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_nsmequities_noiview_itch_v3_0_2023.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

nasdaq_nsmequities_noiview_itch_v3_0_2023.heartbeat = {}

-- Display: Heartbeat
nasdaq_nsmequities_noiview_itch_v3_0_2023.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_nsmequities_noiview_itch_v3_0_2023.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_nsmequities_noiview_itch_v3_0_2023.messages = {}

-- Dispatch: Messages
nasdaq_nsmequities_noiview_itch_v3_0_2023.messages.dispatch = {
  [0] = nasdaq_nsmequities_noiview_itch_v3_0_2023.heartbeat.dissect,
  [65535] = nasdaq_nsmequities_noiview_itch_v3_0_2023.end_of_session.dissect,
}

-- Dissect: Messages
nasdaq_nsmequities_noiview_itch_v3_0_2023.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_nsmequities_noiview_itch_v3_0_2023.messages.dispatch[message_count]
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
    offset = nasdaq_nsmequities_noiview_itch_v3_0_2023.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

nasdaq_nsmequities_noiview_itch_v3_0_2023.packet_header = {}

-- Size: Packet Header
nasdaq_nsmequities_noiview_itch_v3_0_2023.packet_header.size =
  nasdaq_nsmequities_noiview_itch_v3_0_2023.session.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.sequence_number.size + 
  nasdaq_nsmequities_noiview_itch_v3_0_2023.message_count.size

-- Display: Packet Header
nasdaq_nsmequities_noiview_itch_v3_0_2023.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_nsmequities_noiview_itch_v3_0_2023.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_nsmequities_noiview_itch_v3_0_2023.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_nsmequities_noiview_itch_v3_0_2023.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_nsmequities_noiview_itch_v3_0_2023.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_nsmequities_noiview_itch_v3_0_2023.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_nsmequities_noiview_itch_v3_0_2023.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_noiview_itch_v3_0_2023.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_noiview_itch_v3_0_2023.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_noiview_itch_v3_0_2023.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

nasdaq_nsmequities_noiview_itch_v3_0_2023.packet = {}

-- Verify required size of Udp packet
nasdaq_nsmequities_noiview_itch_v3_0_2023.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nsmequities_noiview_itch_v3_0_2023.packet_header.size
end

-- Dissect Packet
nasdaq_nsmequities_noiview_itch_v3_0_2023.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_nsmequities_noiview_itch_v3_0_2023.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = nasdaq_nsmequities_noiview_itch_v3_0_2023.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.init()
end

-- Dissector for Nasdaq NsmEquities NoiView Itch 3.0.2023
function omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_nsmequities_noiview_itch_v3_0_2023, buffer(), omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.description, "("..buffer:len().." Bytes)")
  return nasdaq_nsmequities_noiview_itch_v3_0_2023.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NsmEquities NoiView Itch 3.0.2023 (Udp)
local function omi_nasdaq_nsmequities_noiview_itch_v3_0_2023_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nsmequities_noiview_itch_v3_0_2023.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nsmequities_noiview_itch_v3_0_2023
  omi_nasdaq_nsmequities_noiview_itch_v3_0_2023.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nasdaq NsmEquities NoiView Itch 3.0.2023
omi_nasdaq_nsmequities_noiview_itch_v3_0_2023:register_heuristic("udp", omi_nasdaq_nsmequities_noiview_itch_v3_0_2023_udp_heuristic)

-- Register Nasdaq NsmEquities NoiView Itch 3.0.2023 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_nsmequities_noiview_itch_v3_0_2023)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 3.0.2023
--   Date: Friday, April 28, 2023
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
