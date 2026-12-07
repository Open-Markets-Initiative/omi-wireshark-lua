-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Currenex CurrenexForex Now Cbp 10 Protocol
local omi_currenex_currenexforex_now_cbp_v10 = Proto("Omi.Currenex.CurrenexForex.Now.Cbp.v10", "Currenex CurrenexForex Now Cbp 10")

-- Protocol table
local currenex_currenexforex_now_cbp_v10 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Currenex CurrenexForex Now Cbp 10 Fields
omi_currenex_currenexforex_now_cbp_v10.fields.activity_indicator = ProtoField.new("Activity Indicator", "currenex.currenexforex.now.cbp.v10.activityindicator", ftypes.STRING, nil, nil, nil, "45s")
omi_currenex_currenexforex_now_cbp_v10.fields.amount = ProtoField.new("Amount", "currenex.currenexforex.now.cbp.v10.amount", ftypes.DOUBLE, nil, nil, nil, "Aggregated amount at this level")
omi_currenex_currenexforex_now_cbp_v10.fields.bid = ProtoField.new("Bid", "currenex.currenexforex.now.cbp.v10.bid", ftypes.STRING, nil, nil, nil, "Market level bid")
omi_currenex_currenexforex_now_cbp_v10.fields.bid_price = ProtoField.new("Bid Price", "currenex.currenexforex.now.cbp.v10.bidprice", ftypes.DOUBLE)
omi_currenex_currenexforex_now_cbp_v10.fields.calculation_timestamp_utc = ProtoField.new("Calculation Timestamp", "currenex.currenexforex.now.cbp.v10.calculationtimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Epoch microseconds of WAMR calc")
omi_currenex_currenexforex_now_cbp_v10.fields.calculation_timestamp = ProtoField.new("Calculation Timestamp", "currenex.currenexforex.now.cbp.v10.calculationtimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Epoch microseconds of WAMR calc")
omi_currenex_currenexforex_now_cbp_v10.fields.conf_factor_25 = ProtoField.new("Conf Factor 25", "currenex.currenexforex.now.cbp.v10.conffactor25", ftypes.STRING, nil, nil, nil, "25th percentile confidence factor")
omi_currenex_currenexforex_now_cbp_v10.fields.conf_factor_50 = ProtoField.new("Conf Factor 50", "currenex.currenexforex.now.cbp.v10.conffactor50", ftypes.STRING, nil, nil, nil, "50th percentile confidence factor")
omi_currenex_currenexforex_now_cbp_v10.fields.conf_factor_75 = ProtoField.new("Conf Factor 75", "currenex.currenexforex.now.cbp.v10.conffactor75", ftypes.STRING, nil, nil, nil, "75th percentile confidence factor")
omi_currenex_currenexforex_now_cbp_v10.fields.instrument_id = ProtoField.new("Instrument Id", "currenex.currenexforex.now.cbp.v10.instrumentid", ftypes.STRING, nil, nil, nil, "Currency pair or metal code")
omi_currenex_currenexforex_now_cbp_v10.fields.instrument_index = ProtoField.new("Instrument Index", "currenex.currenexforex.now.cbp.v10.instrumentindex", ftypes.INT16, nil, nil, nil, "Instrument numeric index")
omi_currenex_currenexforex_now_cbp_v10.fields.instrument_type = ProtoField.new("Instrument Type", "currenex.currenexforex.now.cbp.v10.instrumenttype", ftypes.STRING, nil, nil, nil, "1=Foreign Exchange,2=Cash Metals")
omi_currenex_currenexforex_now_cbp_v10.fields.itch_message_end = ProtoField.new("Itch Message End", "currenex.currenexforex.now.cbp.v10.itchmessageend", ftypes.UINT8, nil, nil, nil, "End of Currenex Itch message")
omi_currenex_currenexforex_now_cbp_v10.fields.itch_message_start = ProtoField.new("Itch Message Start", "currenex.currenexforex.now.cbp.v10.itchmessagestart", ftypes.UINT8, nil, nil, nil, "Start of Currenex Itch message")
omi_currenex_currenexforex_now_cbp_v10.fields.level = ProtoField.new("Level", "currenex.currenexforex.now.cbp.v10.level", ftypes.STRING, nil, nil, nil, "Market level")
omi_currenex_currenexforex_now_cbp_v10.fields.message_type = ProtoField.new("Message Type", "currenex.currenexforex.now.cbp.v10.messagetype", ftypes.STRING, nil, nil, nil, "The type of message being sent")
omi_currenex_currenexforex_now_cbp_v10.fields.offer = ProtoField.new("Offer", "currenex.currenexforex.now.cbp.v10.offer", ftypes.STRING, nil, nil, nil, "Market level offer")
omi_currenex_currenexforex_now_cbp_v10.fields.offer_price = ProtoField.new("Offer Price", "currenex.currenexforex.now.cbp.v10.offerprice", ftypes.DOUBLE)
omi_currenex_currenexforex_now_cbp_v10.fields.paid_given_indicator = ProtoField.new("Paid Given Indicator", "currenex.currenexforex.now.cbp.v10.paidgivenindicator", ftypes.STRING, nil, nil, nil, "Paid or given")
omi_currenex_currenexforex_now_cbp_v10.fields.password = ProtoField.new("Password", "currenex.currenexforex.now.cbp.v10.password", ftypes.STRING, nil, nil, nil, "User password")
omi_currenex_currenexforex_now_cbp_v10.fields.price = ProtoField.new("Price", "currenex.currenexforex.now.cbp.v10.price", ftypes.DOUBLE, nil, nil, nil, "WAMR scaled six decimals")
omi_currenex_currenexforex_now_cbp_v10.fields.rate = ProtoField.new("Rate", "currenex.currenexforex.now.cbp.v10.rate", ftypes.DOUBLE, nil, nil, nil, "Trade rate")
omi_currenex_currenexforex_now_cbp_v10.fields.reason_alpha_3 = ProtoField.new("Reason Alpha 3", "currenex.currenexforex.now.cbp.v10.reasonalpha3", ftypes.STRING, nil, nil, nil, "Logout reason code")
omi_currenex_currenexforex_now_cbp_v10.fields.reason_alpha_50 = ProtoField.new("Reason Alpha 50", "currenex.currenexforex.now.cbp.v10.reasonalpha50", ftypes.STRING, nil, nil, nil, "Rejection reason text")
omi_currenex_currenexforex_now_cbp_v10.fields.reject_msg_type = ProtoField.new("Reject Msg Type", "currenex.currenexforex.now.cbp.v10.rejectmsgtype", ftypes.STRING, nil, nil, nil, "Message type rejected")
omi_currenex_currenexforex_now_cbp_v10.fields.sequence_number = ProtoField.new("Sequence Number", "currenex.currenexforex.now.cbp.v10.sequencenumber", ftypes.UINT32, nil, nil, nil, "Directional session based sequence number")
omi_currenex_currenexforex_now_cbp_v10.fields.session_id = ProtoField.new("Session Id", "currenex.currenexforex.now.cbp.v10.sessionid", ftypes.INT32, nil, nil, nil, "Unique session ID")
omi_currenex_currenexforex_now_cbp_v10.fields.settlement_date_utc = ProtoField.new("Settlement Date", "currenex.currenexforex.now.cbp.v10.settlementdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Epoch ms for settlement date")
omi_currenex_currenexforex_now_cbp_v10.fields.settlement_date = ProtoField.new("Settlement Date", "currenex.currenexforex.now.cbp.v10.settlementdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Epoch ms for settlement date")
omi_currenex_currenexforex_now_cbp_v10.fields.size_indicator = ProtoField.new("Size Indicator", "currenex.currenexforex.now.cbp.v10.sizeindicator", ftypes.STRING, nil, nil, nil, "2M")
omi_currenex_currenexforex_now_cbp_v10.fields.subscribe_to_now_depth_of_book = ProtoField.new("Subscribe To Now Depth Of Book", "currenex.currenexforex.now.cbp.v10.subscribetonowdepthofbook", ftypes.STRING, nil, nil, nil, "Subscribe to price updates with full depth of the book")
omi_currenex_currenexforex_now_cbp_v10.fields.subscribe_to_now_mid_activity_indicator = ProtoField.new("Subscribe To Now Mid Activity Indicator", "currenex.currenexforex.now.cbp.v10.subscribetonowmidactivityindicator", ftypes.STRING, nil, nil, nil, "Subscribe to Mid Activity Indicator updates")
omi_currenex_currenexforex_now_cbp_v10.fields.subscribe_to_now_paid_given_with_bucketed_size = ProtoField.new("Subscribe To Now Paid Given With Bucketed Size", "currenex.currenexforex.now.cbp.v10.subscribetonowpaidgivenwithbucketedsize", ftypes.STRING, nil, nil, nil, "Subscribe to now paid/given with bucketed size")
omi_currenex_currenexforex_now_cbp_v10.fields.subscribe_to_now_wamr_with_confidence_factor = ProtoField.new("Subscribe To Now Wamr With Confidence Factor", "currenex.currenexforex.now.cbp.v10.subscribetonowwamrwithconfidencefactor", ftypes.STRING, nil, nil, nil, "Subscribe to WAMR updates with confidence factor")
omi_currenex_currenexforex_now_cbp_v10.fields.subscription_type = ProtoField.new("Subscription Type", "currenex.currenexforex.now.cbp.v10.subscriptiontype", ftypes.STRING, nil, nil, nil, "SubscriptionType")
omi_currenex_currenexforex_now_cbp_v10.fields.timestamp = ProtoField.new("Timestamp", "currenex.currenexforex.now.cbp.v10.timestamp", ftypes.INT32, nil, nil, nil, "Time in milliseconds since midnight GMT")
omi_currenex_currenexforex_now_cbp_v10.fields.transact_time_utc = ProtoField.new("Transact Time", "currenex.currenexforex.now.cbp.v10.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Epoch ms of trade")
omi_currenex_currenexforex_now_cbp_v10.fields.transact_time = ProtoField.new("Transact Time", "currenex.currenexforex.now.cbp.v10.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Epoch ms of trade")
omi_currenex_currenexforex_now_cbp_v10.fields.type = ProtoField.new("Type", "currenex.currenexforex.now.cbp.v10.type", ftypes.STRING, nil, nil, nil, "1=Accepted,2=Rejected")
omi_currenex_currenexforex_now_cbp_v10.fields.user_id = ProtoField.new("User Id", "currenex.currenexforex.now.cbp.v10.userid", ftypes.STRING, nil, nil, nil, "User session login id")

-- Currenex CurrenexForex Now Cbp 10 Framing
omi_currenex_currenexforex_now_cbp_v10.fields.itch_frame = ProtoField.new("Itch Frame", "currenex.currenexforex.now.cbp.v10.itchframe", ftypes.STRING, nil, nil, nil, "One Currenex Itch record, from SOH through ETX")
omi_currenex_currenexforex_now_cbp_v10.fields.message_header = ProtoField.new("Message Header", "currenex.currenexforex.now.cbp.v10.messageheader", ftypes.STRING, nil, nil, nil, "Currenex Itch Market Data Message Header")
omi_currenex_currenexforex_now_cbp_v10.fields.packet = ProtoField.new("Packet", "currenex.currenexforex.now.cbp.v10.packet", ftypes.STRING, nil, nil, nil, "Currenex Itch Udp Packet")

-- Currenex CurrenexForex Now 10 Application Messages
omi_currenex_currenexforex_now_cbp_v10.fields.depth_of_book_message = ProtoField.new("Depth Of Book Message", "currenex.currenexforex.now.cbp.v10.depthofbookmessage", ftypes.STRING, nil, nil, nil, "Depth of book updates up to 20 levels")
omi_currenex_currenexforex_now_cbp_v10.fields.heart_beat_message = ProtoField.new("Heart Beat Message", "currenex.currenexforex.now.cbp.v10.heartbeatmessage", ftypes.STRING, nil, nil, nil, "Keep-alive ping sent every 15 seconds; client must respond")
omi_currenex_currenexforex_now_cbp_v10.fields.instrument_info = ProtoField.new("Instrument Info", "currenex.currenexforex.now.cbp.v10.instrumentinfo", ftypes.STRING, nil, nil, nil, "Definition of a currency or metal instrument")
omi_currenex_currenexforex_now_cbp_v10.fields.instrument_info_ack_message = ProtoField.new("Instrument Info Ack Message", "currenex.currenexforex.now.cbp.v10.instrumentinfoackmessage", ftypes.STRING, nil, nil, nil, "Acknowledge receipt of InstrumentInfo")
omi_currenex_currenexforex_now_cbp_v10.fields.logon_message = ProtoField.new("Logon Message", "currenex.currenexforex.now.cbp.v10.logonmessage", ftypes.STRING, nil, nil, nil, "Client initiates a session by submitting a Logon message to Currenex_NOW")
omi_currenex_currenexforex_now_cbp_v10.fields.logout_message = ProtoField.new("Logout Message", "currenex.currenexforex.now.cbp.v10.logoutmessage", ftypes.STRING, nil, nil, nil, "Terminate a session by sending or receiving a Logout message")
omi_currenex_currenexforex_now_cbp_v10.fields.mass_subscription_reply_message = ProtoField.new("Mass Subscription Reply Message", "currenex.currenexforex.now.cbp.v10.masssubscriptionreplymessage", ftypes.STRING, nil, nil, nil, "Response to MassSubscriptionRequest")
omi_currenex_currenexforex_now_cbp_v10.fields.mass_subscription_request_message = ProtoField.new("Mass Subscription Request Message", "currenex.currenexforex.now.cbp.v10.masssubscriptionrequestmessage", ftypes.STRING, nil, nil, nil, "Subscribe or unsubscribe all instruments at once")
omi_currenex_currenexforex_now_cbp_v10.fields.mid_activity_indicator_message = ProtoField.new("Mid Activity Indicator Message", "currenex.currenexforex.now.cbp.v10.midactivityindicatormessage", ftypes.STRING, nil, nil, nil, "Indicator of mid-rate activity windows")
omi_currenex_currenexforex_now_cbp_v10.fields.paid_given_message = ProtoField.new("Paid Given Message", "currenex.currenexforex.now.cbp.v10.paidgivenmessage", ftypes.STRING, nil, nil, nil, "Latest trade versus liquidity")
omi_currenex_currenexforex_now_cbp_v10.fields.reject_message = ProtoField.new("Reject Message", "currenex.currenexforex.now.cbp.v10.rejectmessage", ftypes.STRING, nil, nil, nil, "Reject incorrectly formatted or invalid messages")
omi_currenex_currenexforex_now_cbp_v10.fields.subscription_reply_message = ProtoField.new("Subscription Reply Message", "currenex.currenexforex.now.cbp.v10.subscriptionreplymessage", ftypes.STRING, nil, nil, nil, "Response to SubscriptionRequest")
omi_currenex_currenexforex_now_cbp_v10.fields.subscription_request_message = ProtoField.new("Subscription Request Message", "currenex.currenexforex.now.cbp.v10.subscriptionrequestmessage", ftypes.STRING, nil, nil, nil, "Request market data for a specific instrument")
omi_currenex_currenexforex_now_cbp_v10.fields.wamr_with_confidence_factor_message = ProtoField.new("Wamr With Confidence Factor Message", "currenex.currenexforex.now.cbp.v10.wamrwithconfidencefactormessage", ftypes.STRING, nil, nil, nil, "Weighted average mid-rate with confidence factors")

-- Currenex CurrenexForex Now Cbp 10 Generated Fields
omi_currenex_currenexforex_now_cbp_v10.fields.level_index = ProtoField.new("Level Index", "currenex.currenexforex.now.cbp.v10.levelindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Currenex CurrenexForex Now Cbp 10 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
currenex_currenexforex_now_cbp_v10.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Currenex CurrenexForex Now Cbp 10 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.delimiters = false
show.indexes = true

-- Register Currenex CurrenexForex Now Cbp 10 Show Options
omi_currenex_currenexforex_now_cbp_v10.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_currenex_currenexforex_now_cbp_v10.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_currenex_currenexforex_now_cbp_v10.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_currenex_currenexforex_now_cbp_v10.prefs.show_delimiters = Pref.bool("Show Delimiters", show.delimiters, "Parse and add Delimiters to protocol tree")
omi_currenex_currenexforex_now_cbp_v10.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_currenex_currenexforex_now_cbp_v10.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_currenex_currenexforex_now_cbp_v10.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_currenex_currenexforex_now_cbp_v10.prefs.show_application_messages then
    show.application_messages = omi_currenex_currenexforex_now_cbp_v10.prefs.show_application_messages
  end
  if show.delimiters ~= omi_currenex_currenexforex_now_cbp_v10.prefs.show_delimiters then
    show.delimiters = omi_currenex_currenexforex_now_cbp_v10.prefs.show_delimiters
  end
  if show.headers ~= omi_currenex_currenexforex_now_cbp_v10.prefs.show_headers then
    show.headers = omi_currenex_currenexforex_now_cbp_v10.prefs.show_headers
  end
  if show.structs ~= omi_currenex_currenexforex_now_cbp_v10.prefs.show_structs then
    show.structs = omi_currenex_currenexforex_now_cbp_v10.prefs.show_structs
  end
  if show.indexes ~= omi_currenex_currenexforex_now_cbp_v10.prefs.show_indexes then
    show.indexes = omi_currenex_currenexforex_now_cbp_v10.prefs.show_indexes
  end
  if currenex_currenexforex_now_cbp_v10.timestamp_format ~= omi_currenex_currenexforex_now_cbp_v10.prefs.timestamp_format then
    currenex_currenexforex_now_cbp_v10.timestamp_format = omi_currenex_currenexforex_now_cbp_v10.prefs.timestamp_format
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
-- Currenex CurrenexForex Now Cbp 10 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Activity Indicator: 45s

currenex_currenexforex_now_cbp_v10.activity_indicator = {}

-- Size: Activity Indicator
currenex_currenexforex_now_cbp_v10.activity_indicator.size = 1

-- Display: Activity Indicator
currenex_currenexforex_now_cbp_v10.activity_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Activity Indicator: No Value"
  end

  return "Activity Indicator: "..value
end

-- Dissect: Activity Indicator
currenex_currenexforex_now_cbp_v10.activity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.activity_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_now_cbp_v10.activity_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.activity_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Amount: Aggregated amount at this level

currenex_currenexforex_now_cbp_v10.amount = {}

-- Size: Amount
currenex_currenexforex_now_cbp_v10.amount.size = 8

-- Parse: Amount
currenex_currenexforex_now_cbp_v10.amount.parse = TvbRange.int64

-- Display: Amount
currenex_currenexforex_now_cbp_v10.amount.display = function(value)
  return "Amount: "..value
end

-- Translate: Amount
currenex_currenexforex_now_cbp_v10.amount.translate = function(raw)
  return raw:tonumber()/100
end

-- Dissect: Amount
currenex_currenexforex_now_cbp_v10.amount.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.amount.size
  local range = buffer(offset, length)
  local raw = currenex_currenexforex_now_cbp_v10.amount.parse(range)
  local value = currenex_currenexforex_now_cbp_v10.amount.translate(raw)
  local display = currenex_currenexforex_now_cbp_v10.amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.amount, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price

currenex_currenexforex_now_cbp_v10.bid_price = {}

-- Size: Bid Price
currenex_currenexforex_now_cbp_v10.bid_price.size = 4

-- Parse: Bid Price
currenex_currenexforex_now_cbp_v10.bid_price.parse = TvbRange.int

-- Display: Bid Price
currenex_currenexforex_now_cbp_v10.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Translate: Bid Price
currenex_currenexforex_now_cbp_v10.bid_price.translate = function(raw)
  return raw/100000
end

-- Dissect: Bid Price
currenex_currenexforex_now_cbp_v10.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.bid_price.size
  local range = buffer(offset, length)
  local raw = currenex_currenexforex_now_cbp_v10.bid_price.parse(range)
  local value = currenex_currenexforex_now_cbp_v10.bid_price.translate(raw)
  local display = currenex_currenexforex_now_cbp_v10.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Calculation Timestamp: Epoch microseconds of WAMR calc

currenex_currenexforex_now_cbp_v10.calculation_timestamp = {}

-- Size: Calculation Timestamp
currenex_currenexforex_now_cbp_v10.calculation_timestamp.size = 8

-- Parse: Calculation Timestamp
currenex_currenexforex_now_cbp_v10.calculation_timestamp.parse = TvbRange.int64

-- Dissect: Calculation Timestamp
currenex_currenexforex_now_cbp_v10.calculation_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.calculation_timestamp.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_now_cbp_v10.calculation_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_currenex_currenexforex_now_cbp_v10.fields.calculation_timestamp
  if currenex_currenexforex_now_cbp_v10.timestamp_format == 3 then field = omi_currenex_currenexforex_now_cbp_v10.fields.calculation_timestamp_utc end

  local seconds = (value / UInt64(1000000)):tonumber()
  local nanos = (value % UInt64(1000000)):tonumber() * 1000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id: Currency pair or metal code

currenex_currenexforex_now_cbp_v10.instrument_id = {}

-- Size: Instrument Id
currenex_currenexforex_now_cbp_v10.instrument_id.size = 20

-- Display: Instrument Id
currenex_currenexforex_now_cbp_v10.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
currenex_currenexforex_now_cbp_v10.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.instrument_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = currenex_currenexforex_now_cbp_v10.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Index: Instrument numeric index

currenex_currenexforex_now_cbp_v10.instrument_index = {}

-- Size: Instrument Index
currenex_currenexforex_now_cbp_v10.instrument_index.size = 2

-- Parse: Instrument Index
currenex_currenexforex_now_cbp_v10.instrument_index.parse = TvbRange.int

-- Display: Instrument Index
currenex_currenexforex_now_cbp_v10.instrument_index.display = function(value)
  return "Instrument Index: "..value
end

-- Dissect: Instrument Index
currenex_currenexforex_now_cbp_v10.instrument_index.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.instrument_index.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_now_cbp_v10.instrument_index.parse(range)
  local display = currenex_currenexforex_now_cbp_v10.instrument_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.instrument_index, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Type: 1=Foreign Exchange,2=Cash Metals

currenex_currenexforex_now_cbp_v10.instrument_type = {}

-- Size: Instrument Type
currenex_currenexforex_now_cbp_v10.instrument_type.size = 1

-- Display: Instrument Type
currenex_currenexforex_now_cbp_v10.instrument_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Instrument Type: No Value"
  end

  if value == "1" then
    return "Instrument Type: Foreign Exchange (1)"
  end
  if value == "2" then
    return "Instrument Type: Cash Metals (2)"
  end

  return "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
currenex_currenexforex_now_cbp_v10.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.instrument_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_now_cbp_v10.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.instrument_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Itch Message End: End of Currenex Itch message

currenex_currenexforex_now_cbp_v10.itch_message_end = {}

-- Size: Itch Message End
currenex_currenexforex_now_cbp_v10.itch_message_end.size = 1

-- Parse: Itch Message End
currenex_currenexforex_now_cbp_v10.itch_message_end.parse = TvbRange.uint

-- Display: Itch Message End
currenex_currenexforex_now_cbp_v10.itch_message_end.display = function(value)
  return "Itch Message End: "..value
end

-- Dissect: Itch Message End
currenex_currenexforex_now_cbp_v10.itch_message_end.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.itch_message_end.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_now_cbp_v10.itch_message_end.parse(range)
  local display = currenex_currenexforex_now_cbp_v10.itch_message_end.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.itch_message_end, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Itch Message Start: Start of Currenex Itch message

currenex_currenexforex_now_cbp_v10.itch_message_start = {}

-- Size: Itch Message Start
currenex_currenexforex_now_cbp_v10.itch_message_start.size = 1

-- Parse: Itch Message Start
currenex_currenexforex_now_cbp_v10.itch_message_start.parse = TvbRange.uint

-- Display: Itch Message Start
currenex_currenexforex_now_cbp_v10.itch_message_start.display = function(value)
  if value == 1 then
    return "Itch Message Start: Soh (1)"
  end

  return "Itch Message Start: Unknown("..value..")"
end

-- Dissect: Itch Message Start
currenex_currenexforex_now_cbp_v10.itch_message_start.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.itch_message_start.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_now_cbp_v10.itch_message_start.parse(range)
  local display = currenex_currenexforex_now_cbp_v10.itch_message_start.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.itch_message_start, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: The type of message being sent

currenex_currenexforex_now_cbp_v10.message_type = {}

-- Size: Message Type
currenex_currenexforex_now_cbp_v10.message_type.size = 1

-- Parse: Message Type
currenex_currenexforex_now_cbp_v10.message_type.parse = TvbRange.string

-- Display: Message Type
currenex_currenexforex_now_cbp_v10.message_type.labels = {
  ["A"] = "Message Type: Logon Message (A)",
  ["B"] = "Message Type: Logout Message (B)",
  ["C"] = "Message Type: Heart Beat Message (C)",
  ["D"] = "Message Type: Instrument Info (D)",
  ["E"] = "Message Type: Instrument Info Ack Message (E)",
  ["X"] = "Message Type: Subscription Request Message (X)",
  ["Y"] = "Message Type: Mass Subscription Request Message (Y)",
  ["G"] = "Message Type: Subscription Reply Message (G)",
  ["Z"] = "Message Type: Mass Subscription Reply Message (Z)",
  ["d"] = "Message Type: Depth Of Book Message (d)",
  ["k"] = "Message Type: Paid Given Message (k)",
  ["r"] = "Message Type: Wamr With Confidence Factor Message (r)",
  ["x"] = "Message Type: Mid Activity Indicator Message (x)",
  ["K"] = "Message Type: Reject Message (K)",
}

currenex_currenexforex_now_cbp_v10.message_type.display = function(value)
  return currenex_currenexforex_now_cbp_v10.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
currenex_currenexforex_now_cbp_v10.message_type.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.message_type.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_now_cbp_v10.message_type.parse(range)
  local display = currenex_currenexforex_now_cbp_v10.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price

currenex_currenexforex_now_cbp_v10.offer_price = {}

-- Size: Offer Price
currenex_currenexforex_now_cbp_v10.offer_price.size = 4

-- Parse: Offer Price
currenex_currenexforex_now_cbp_v10.offer_price.parse = TvbRange.int

-- Display: Offer Price
currenex_currenexforex_now_cbp_v10.offer_price.display = function(value)
  return "Offer Price: "..value
end

-- Translate: Offer Price
currenex_currenexforex_now_cbp_v10.offer_price.translate = function(raw)
  return raw/100000
end

-- Dissect: Offer Price
currenex_currenexforex_now_cbp_v10.offer_price.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.offer_price.size
  local range = buffer(offset, length)
  local raw = currenex_currenexforex_now_cbp_v10.offer_price.parse(range)
  local value = currenex_currenexforex_now_cbp_v10.offer_price.translate(raw)
  local display = currenex_currenexforex_now_cbp_v10.offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Paid Given Indicator: Paid or given

currenex_currenexforex_now_cbp_v10.paid_given_indicator = {}

-- Size: Paid Given Indicator
currenex_currenexforex_now_cbp_v10.paid_given_indicator.size = 1

-- Display: Paid Given Indicator
currenex_currenexforex_now_cbp_v10.paid_given_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Paid Given Indicator: No Value"
  end

  return "Paid Given Indicator: "..value
end

-- Dissect: Paid Given Indicator
currenex_currenexforex_now_cbp_v10.paid_given_indicator.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.paid_given_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_now_cbp_v10.paid_given_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.paid_given_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: User password

currenex_currenexforex_now_cbp_v10.password = {}

-- Size: Password
currenex_currenexforex_now_cbp_v10.password.size = 20

-- Display: Password
currenex_currenexforex_now_cbp_v10.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
currenex_currenexforex_now_cbp_v10.password.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = currenex_currenexforex_now_cbp_v10.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: WAMR scaled six decimals

currenex_currenexforex_now_cbp_v10.price = {}

-- Size: Price
currenex_currenexforex_now_cbp_v10.price.size = 4

-- Parse: Price
currenex_currenexforex_now_cbp_v10.price.parse = TvbRange.int

-- Display: Price
currenex_currenexforex_now_cbp_v10.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
currenex_currenexforex_now_cbp_v10.price.translate = function(raw)
  return raw/1000000
end

-- Dissect: Price
currenex_currenexforex_now_cbp_v10.price.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.price.size
  local range = buffer(offset, length)
  local raw = currenex_currenexforex_now_cbp_v10.price.parse(range)
  local value = currenex_currenexforex_now_cbp_v10.price.translate(raw)
  local display = currenex_currenexforex_now_cbp_v10.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rate: Trade rate

currenex_currenexforex_now_cbp_v10.rate = {}

-- Size: Rate
currenex_currenexforex_now_cbp_v10.rate.size = 4

-- Parse: Rate
currenex_currenexforex_now_cbp_v10.rate.parse = TvbRange.int

-- Display: Rate
currenex_currenexforex_now_cbp_v10.rate.display = function(value)
  return "Rate: "..value
end

-- Translate: Rate
currenex_currenexforex_now_cbp_v10.rate.translate = function(raw)
  return raw/100000
end

-- Dissect: Rate
currenex_currenexforex_now_cbp_v10.rate.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.rate.size
  local range = buffer(offset, length)
  local raw = currenex_currenexforex_now_cbp_v10.rate.parse(range)
  local value = currenex_currenexforex_now_cbp_v10.rate.translate(raw)
  local display = currenex_currenexforex_now_cbp_v10.rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.rate, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason Alpha 3: Logout reason code

currenex_currenexforex_now_cbp_v10.reason_alpha_3 = {}

-- Size: Reason Alpha 3
currenex_currenexforex_now_cbp_v10.reason_alpha_3.size = 3

-- Display: Reason Alpha 3
currenex_currenexforex_now_cbp_v10.reason_alpha_3.display = function(value)
  return "Reason Alpha 3: "..value
end

-- Dissect: Reason Alpha 3
currenex_currenexforex_now_cbp_v10.reason_alpha_3.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.reason_alpha_3.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = currenex_currenexforex_now_cbp_v10.reason_alpha_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.reason_alpha_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason Alpha 50: Rejection reason text

currenex_currenexforex_now_cbp_v10.reason_alpha_50 = {}

-- Size: Reason Alpha 50
currenex_currenexforex_now_cbp_v10.reason_alpha_50.size = 50

-- Display: Reason Alpha 50
currenex_currenexforex_now_cbp_v10.reason_alpha_50.display = function(value)
  return "Reason Alpha 50: "..value
end

-- Dissect: Reason Alpha 50
currenex_currenexforex_now_cbp_v10.reason_alpha_50.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.reason_alpha_50.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = currenex_currenexforex_now_cbp_v10.reason_alpha_50.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.reason_alpha_50, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Msg Type: Message type rejected

currenex_currenexforex_now_cbp_v10.reject_msg_type = {}

-- Size: Reject Msg Type
currenex_currenexforex_now_cbp_v10.reject_msg_type.size = 1

-- Display: Reject Msg Type
currenex_currenexforex_now_cbp_v10.reject_msg_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Reject Msg Type: No Value"
  end

  return "Reject Msg Type: "..value
end

-- Dissect: Reject Msg Type
currenex_currenexforex_now_cbp_v10.reject_msg_type.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.reject_msg_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_now_cbp_v10.reject_msg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.reject_msg_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Directional session based sequence number

currenex_currenexforex_now_cbp_v10.sequence_number = {}

-- Size: Sequence Number
currenex_currenexforex_now_cbp_v10.sequence_number.size = 4

-- Parse: Sequence Number
currenex_currenexforex_now_cbp_v10.sequence_number.parse = TvbRange.uint

-- Display: Sequence Number
currenex_currenexforex_now_cbp_v10.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
currenex_currenexforex_now_cbp_v10.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.sequence_number.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_now_cbp_v10.sequence_number.parse(range)
  local display = currenex_currenexforex_now_cbp_v10.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: Unique session ID

currenex_currenexforex_now_cbp_v10.session_id = {}

-- Size: Session Id
currenex_currenexforex_now_cbp_v10.session_id.size = 4

-- Parse: Session Id
currenex_currenexforex_now_cbp_v10.session_id.parse = TvbRange.int

-- Display: Session Id
currenex_currenexforex_now_cbp_v10.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
currenex_currenexforex_now_cbp_v10.session_id.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.session_id.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_now_cbp_v10.session_id.parse(range)
  local display = currenex_currenexforex_now_cbp_v10.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Date: Epoch ms for settlement date

currenex_currenexforex_now_cbp_v10.settlement_date = {}

-- Size: Settlement Date
currenex_currenexforex_now_cbp_v10.settlement_date.size = 8

-- Parse: Settlement Date
currenex_currenexforex_now_cbp_v10.settlement_date.parse = TvbRange.int64

-- Dissect: Settlement Date
currenex_currenexforex_now_cbp_v10.settlement_date.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.settlement_date.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_now_cbp_v10.settlement_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_currenex_currenexforex_now_cbp_v10.fields.settlement_date
  if currenex_currenexforex_now_cbp_v10.timestamp_format == 3 then field = omi_currenex_currenexforex_now_cbp_v10.fields.settlement_date_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Size Indicator: 2M

currenex_currenexforex_now_cbp_v10.size_indicator = {}

-- Size: Size Indicator
currenex_currenexforex_now_cbp_v10.size_indicator.size = 1

-- Display: Size Indicator
currenex_currenexforex_now_cbp_v10.size_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Size Indicator: No Value"
  end

  return "Size Indicator: "..value
end

-- Dissect: Size Indicator
currenex_currenexforex_now_cbp_v10.size_indicator.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.size_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_now_cbp_v10.size_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.size_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subscribe To Now Depth Of Book: Subscribe to price updates with full depth of the book

currenex_currenexforex_now_cbp_v10.subscribe_to_now_depth_of_book = {}

-- Size: Subscribe To Now Depth Of Book
currenex_currenexforex_now_cbp_v10.subscribe_to_now_depth_of_book.size = 1

-- Display: Subscribe To Now Depth Of Book
currenex_currenexforex_now_cbp_v10.subscribe_to_now_depth_of_book.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Subscribe To Now Depth Of Book: No Value"
  end

  if value == "0" then
    return "Subscribe To Now Depth Of Book: Subscribe (0)"
  end
  if value == "1" then
    return "Subscribe To Now Depth Of Book: Do Not Subscribe (1)"
  end

  return "Subscribe To Now Depth Of Book: Unknown("..value..")"
end

-- Dissect: Subscribe To Now Depth Of Book
currenex_currenexforex_now_cbp_v10.subscribe_to_now_depth_of_book.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.subscribe_to_now_depth_of_book.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_now_cbp_v10.subscribe_to_now_depth_of_book.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.subscribe_to_now_depth_of_book, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subscribe To Now Mid Activity Indicator: Subscribe to Mid Activity Indicator updates

currenex_currenexforex_now_cbp_v10.subscribe_to_now_mid_activity_indicator = {}

-- Size: Subscribe To Now Mid Activity Indicator
currenex_currenexforex_now_cbp_v10.subscribe_to_now_mid_activity_indicator.size = 1

-- Display: Subscribe To Now Mid Activity Indicator
currenex_currenexforex_now_cbp_v10.subscribe_to_now_mid_activity_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Subscribe To Now Mid Activity Indicator: No Value"
  end

  return "Subscribe To Now Mid Activity Indicator: "..value
end

-- Dissect: Subscribe To Now Mid Activity Indicator
currenex_currenexforex_now_cbp_v10.subscribe_to_now_mid_activity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.subscribe_to_now_mid_activity_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_now_cbp_v10.subscribe_to_now_mid_activity_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.subscribe_to_now_mid_activity_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subscribe To Now Paid Given With Bucketed Size: Subscribe to now paid/given with bucketed size

currenex_currenexforex_now_cbp_v10.subscribe_to_now_paid_given_with_bucketed_size = {}

-- Size: Subscribe To Now Paid Given With Bucketed Size
currenex_currenexforex_now_cbp_v10.subscribe_to_now_paid_given_with_bucketed_size.size = 0

-- Parse: Subscribe To Now Paid Given With Bucketed Size
currenex_currenexforex_now_cbp_v10.subscribe_to_now_paid_given_with_bucketed_size.parse = TvbRange.string

-- Display: Subscribe To Now Paid Given With Bucketed Size
currenex_currenexforex_now_cbp_v10.subscribe_to_now_paid_given_with_bucketed_size.display = function(value)
  return "Subscribe To Now Paid Given With Bucketed Size: "..value
end

-- Dissect: Subscribe To Now Paid Given With Bucketed Size
currenex_currenexforex_now_cbp_v10.subscribe_to_now_paid_given_with_bucketed_size.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.subscribe_to_now_paid_given_with_bucketed_size.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_now_cbp_v10.subscribe_to_now_paid_given_with_bucketed_size.parse(range)
  local display = currenex_currenexforex_now_cbp_v10.subscribe_to_now_paid_given_with_bucketed_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.subscribe_to_now_paid_given_with_bucketed_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subscribe To Now Wamr With Confidence Factor: Subscribe to WAMR updates with confidence factor

currenex_currenexforex_now_cbp_v10.subscribe_to_now_wamr_with_confidence_factor = {}

-- Size: Subscribe To Now Wamr With Confidence Factor
currenex_currenexforex_now_cbp_v10.subscribe_to_now_wamr_with_confidence_factor.size = 1

-- Display: Subscribe To Now Wamr With Confidence Factor
currenex_currenexforex_now_cbp_v10.subscribe_to_now_wamr_with_confidence_factor.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Subscribe To Now Wamr With Confidence Factor: No Value"
  end

  return "Subscribe To Now Wamr With Confidence Factor: "..value
end

-- Dissect: Subscribe To Now Wamr With Confidence Factor
currenex_currenexforex_now_cbp_v10.subscribe_to_now_wamr_with_confidence_factor.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.subscribe_to_now_wamr_with_confidence_factor.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_now_cbp_v10.subscribe_to_now_wamr_with_confidence_factor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.subscribe_to_now_wamr_with_confidence_factor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subscription Type

currenex_currenexforex_now_cbp_v10.subscription_type = {}

-- Size: Subscription Type
currenex_currenexforex_now_cbp_v10.subscription_type.size = 1

-- Display: Subscription Type
currenex_currenexforex_now_cbp_v10.subscription_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Subscription Type: No Value"
  end

  if value == "0" then
    return "Subscription Type: Subscribe (0)"
  end
  if value == "1" then
    return "Subscription Type: Unsubscribe (1)"
  end
  if value == "2" then
    return "Subscription Type: Resubscribe (2)"
  end

  return "Subscription Type: Unknown("..value..")"
end

-- Dissect: Subscription Type
currenex_currenexforex_now_cbp_v10.subscription_type.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.subscription_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_now_cbp_v10.subscription_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.subscription_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Time in milliseconds since midnight GMT

currenex_currenexforex_now_cbp_v10.timestamp = {}

-- Size: Timestamp
currenex_currenexforex_now_cbp_v10.timestamp.size = 4

-- Parse: Timestamp
currenex_currenexforex_now_cbp_v10.timestamp.parse = TvbRange.int

-- Display: Timestamp
currenex_currenexforex_now_cbp_v10.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if currenex_currenexforex_now_cbp_v10.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(value / 1000)
  local milliseconds = value % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if currenex_currenexforex_now_cbp_v10.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = currenex_currenexforex_now_cbp_v10.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Timestamp
currenex_currenexforex_now_cbp_v10.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.timestamp.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_now_cbp_v10.timestamp.parse(range)
  local display = currenex_currenexforex_now_cbp_v10.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transact Time: Epoch ms of trade

currenex_currenexforex_now_cbp_v10.transact_time = {}

-- Size: Transact Time
currenex_currenexforex_now_cbp_v10.transact_time.size = 8

-- Parse: Transact Time
currenex_currenexforex_now_cbp_v10.transact_time.parse = TvbRange.int64

-- Dissect: Transact Time
currenex_currenexforex_now_cbp_v10.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.transact_time.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_now_cbp_v10.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_currenex_currenexforex_now_cbp_v10.fields.transact_time
  if currenex_currenexforex_now_cbp_v10.timestamp_format == 3 then field = omi_currenex_currenexforex_now_cbp_v10.fields.transact_time_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Type: 1=Accepted,2=Rejected

currenex_currenexforex_now_cbp_v10.type = {}

-- Size: Type
currenex_currenexforex_now_cbp_v10.type.size = 1

-- Display: Type
currenex_currenexforex_now_cbp_v10.type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Type: No Value"
  end

  return "Type: "..value
end

-- Dissect: Type
currenex_currenexforex_now_cbp_v10.type.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_now_cbp_v10.type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Id: User session login id

currenex_currenexforex_now_cbp_v10.user_id = {}

-- Size: User Id
currenex_currenexforex_now_cbp_v10.user_id.size = 20

-- Display: User Id
currenex_currenexforex_now_cbp_v10.user_id.display = function(value)
  return "User Id: "..value
end

-- Dissect: User Id
currenex_currenexforex_now_cbp_v10.user_id.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_now_cbp_v10.user_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = currenex_currenexforex_now_cbp_v10.user_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.user_id, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Currenex CurrenexForex Now Cbp 10
-----------------------------------------------------------------------

-- ***********************************************************************
-- Reject Message: Reject incorrectly formatted or invalid messages

currenex_currenexforex_now_cbp_v10.reject_message = {}

-- Size: Reject Message
currenex_currenexforex_now_cbp_v10.reject_message.size =
  currenex_currenexforex_now_cbp_v10.session_id.size + 
  currenex_currenexforex_now_cbp_v10.reject_msg_type.size + 
  currenex_currenexforex_now_cbp_v10.reason_alpha_50.size

-- Display: Reject Message
currenex_currenexforex_now_cbp_v10.reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reject Message
currenex_currenexforex_now_cbp_v10.reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_now_cbp_v10.session_id.dissect(buffer, index, packet, parent)

  -- Reject Msg Type: Alpha
  index, reject_msg_type = currenex_currenexforex_now_cbp_v10.reject_msg_type.dissect(buffer, index, packet, parent)

  -- Reason Alpha 50: Alpha
  index, reason_alpha_50 = currenex_currenexforex_now_cbp_v10.reason_alpha_50.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reject Message
currenex_currenexforex_now_cbp_v10.reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.reject_message, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mid Activity Indicator Message: Indicator of mid-rate activity windows

currenex_currenexforex_now_cbp_v10.mid_activity_indicator_message = {}

-- Size: Mid Activity Indicator Message
currenex_currenexforex_now_cbp_v10.mid_activity_indicator_message.size =
  currenex_currenexforex_now_cbp_v10.instrument_index.size + 
  currenex_currenexforex_now_cbp_v10.activity_indicator.size

-- Display: Mid Activity Indicator Message
currenex_currenexforex_now_cbp_v10.mid_activity_indicator_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mid Activity Indicator Message
currenex_currenexforex_now_cbp_v10.mid_activity_indicator_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Index: Short
  index, instrument_index = currenex_currenexforex_now_cbp_v10.instrument_index.dissect(buffer, index, packet, parent)

  -- Activity Indicator: Alpha
  index, activity_indicator = currenex_currenexforex_now_cbp_v10.activity_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mid Activity Indicator Message
currenex_currenexforex_now_cbp_v10.mid_activity_indicator_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.mid_activity_indicator_message, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.mid_activity_indicator_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.mid_activity_indicator_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.mid_activity_indicator_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Conf Factor 25: 25th percentile confidence factor

currenex_currenexforex_now_cbp_v10.conf_factor_25 = {}

-- Size: Conf Factor 25
currenex_currenexforex_now_cbp_v10.conf_factor_25.size =
  currenex_currenexforex_now_cbp_v10.bid_price.size + 
  currenex_currenexforex_now_cbp_v10.offer_price.size

-- Display: Conf Factor 25
currenex_currenexforex_now_cbp_v10.conf_factor_25.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Conf Factor 25
currenex_currenexforex_now_cbp_v10.conf_factor_25.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Bid Price: Scale5_Rate
  index, bid_price = currenex_currenexforex_now_cbp_v10.bid_price.dissect(buffer, index, packet, parent)

  -- Offer Price: Scale5_Rate
  index, offer_price = currenex_currenexforex_now_cbp_v10.offer_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Conf Factor 25
currenex_currenexforex_now_cbp_v10.conf_factor_25.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.conf_factor_25, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.conf_factor_25.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.conf_factor_25.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.conf_factor_25.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Conf Factor 50: 50th percentile confidence factor

currenex_currenexforex_now_cbp_v10.conf_factor_50 = {}

-- Size: Conf Factor 50
currenex_currenexforex_now_cbp_v10.conf_factor_50.size =
  currenex_currenexforex_now_cbp_v10.bid_price.size + 
  currenex_currenexforex_now_cbp_v10.offer_price.size

-- Display: Conf Factor 50
currenex_currenexforex_now_cbp_v10.conf_factor_50.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Conf Factor 50
currenex_currenexforex_now_cbp_v10.conf_factor_50.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Bid Price: Scale5_Rate
  index, bid_price = currenex_currenexforex_now_cbp_v10.bid_price.dissect(buffer, index, packet, parent)

  -- Offer Price: Scale5_Rate
  index, offer_price = currenex_currenexforex_now_cbp_v10.offer_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Conf Factor 50
currenex_currenexforex_now_cbp_v10.conf_factor_50.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.conf_factor_50, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.conf_factor_50.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.conf_factor_50.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.conf_factor_50.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Conf Factor 75: 75th percentile confidence factor

currenex_currenexforex_now_cbp_v10.conf_factor_75 = {}

-- Size: Conf Factor 75
currenex_currenexforex_now_cbp_v10.conf_factor_75.size =
  currenex_currenexforex_now_cbp_v10.bid_price.size + 
  currenex_currenexforex_now_cbp_v10.offer_price.size

-- Display: Conf Factor 75
currenex_currenexforex_now_cbp_v10.conf_factor_75.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Conf Factor 75
currenex_currenexforex_now_cbp_v10.conf_factor_75.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Bid Price: Scale5_Rate
  index, bid_price = currenex_currenexforex_now_cbp_v10.bid_price.dissect(buffer, index, packet, parent)

  -- Offer Price: Scale5_Rate
  index, offer_price = currenex_currenexforex_now_cbp_v10.offer_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Conf Factor 75
currenex_currenexforex_now_cbp_v10.conf_factor_75.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.conf_factor_75, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.conf_factor_75.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.conf_factor_75.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.conf_factor_75.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Wamr With Confidence Factor Message: Weighted average mid-rate with confidence factors

currenex_currenexforex_now_cbp_v10.wamr_with_confidence_factor_message = {}

-- Size: Wamr With Confidence Factor Message
currenex_currenexforex_now_cbp_v10.wamr_with_confidence_factor_message.size =
  currenex_currenexforex_now_cbp_v10.instrument_index.size + 
  currenex_currenexforex_now_cbp_v10.price.size + 
  currenex_currenexforex_now_cbp_v10.conf_factor_75.size + 
  currenex_currenexforex_now_cbp_v10.conf_factor_50.size + 
  currenex_currenexforex_now_cbp_v10.conf_factor_25.size + 
  currenex_currenexforex_now_cbp_v10.calculation_timestamp.size

-- Display: Wamr With Confidence Factor Message
currenex_currenexforex_now_cbp_v10.wamr_with_confidence_factor_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Wamr With Confidence Factor Message
currenex_currenexforex_now_cbp_v10.wamr_with_confidence_factor_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Index: Short
  index, instrument_index = currenex_currenexforex_now_cbp_v10.instrument_index.dissect(buffer, index, packet, parent)

  -- Price: Scale6_Rate
  index, price = currenex_currenexforex_now_cbp_v10.price.dissect(buffer, index, packet, parent)

  -- Conf Factor 75: Struct of 2 fields
  index, conf_factor_75 = currenex_currenexforex_now_cbp_v10.conf_factor_75.dissect(buffer, index, packet, parent)

  -- Conf Factor 50: Struct of 2 fields
  index, conf_factor_50 = currenex_currenexforex_now_cbp_v10.conf_factor_50.dissect(buffer, index, packet, parent)

  -- Conf Factor 25: Struct of 2 fields
  index, conf_factor_25 = currenex_currenexforex_now_cbp_v10.conf_factor_25.dissect(buffer, index, packet, parent)

  -- Calculation Timestamp: Long
  index, calculation_timestamp = currenex_currenexforex_now_cbp_v10.calculation_timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Wamr With Confidence Factor Message
currenex_currenexforex_now_cbp_v10.wamr_with_confidence_factor_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.wamr_with_confidence_factor_message, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.wamr_with_confidence_factor_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.wamr_with_confidence_factor_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.wamr_with_confidence_factor_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Paid Given Message: Latest trade versus liquidity

currenex_currenexforex_now_cbp_v10.paid_given_message = {}

-- Size: Paid Given Message
currenex_currenexforex_now_cbp_v10.paid_given_message.size =
  currenex_currenexforex_now_cbp_v10.instrument_index.size + 
  currenex_currenexforex_now_cbp_v10.rate.size + 
  currenex_currenexforex_now_cbp_v10.size_indicator.size + 
  currenex_currenexforex_now_cbp_v10.paid_given_indicator.size + 
  currenex_currenexforex_now_cbp_v10.transact_time.size

-- Display: Paid Given Message
currenex_currenexforex_now_cbp_v10.paid_given_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Paid Given Message
currenex_currenexforex_now_cbp_v10.paid_given_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Index: Short
  index, instrument_index = currenex_currenexforex_now_cbp_v10.instrument_index.dissect(buffer, index, packet, parent)

  -- Rate: Scale5_Rate
  index, rate = currenex_currenexforex_now_cbp_v10.rate.dissect(buffer, index, packet, parent)

  -- Size Indicator: Alpha
  index, size_indicator = currenex_currenexforex_now_cbp_v10.size_indicator.dissect(buffer, index, packet, parent)

  -- Paid Given Indicator: Alpha
  index, paid_given_indicator = currenex_currenexforex_now_cbp_v10.paid_given_indicator.dissect(buffer, index, packet, parent)

  -- Transact Time: Long
  index, transact_time = currenex_currenexforex_now_cbp_v10.transact_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Paid Given Message
currenex_currenexforex_now_cbp_v10.paid_given_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.paid_given_message, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.paid_given_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.paid_given_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.paid_given_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Offer: Market level offer

currenex_currenexforex_now_cbp_v10.offer = {}

-- Size: Offer
currenex_currenexforex_now_cbp_v10.offer.size =
  currenex_currenexforex_now_cbp_v10.rate.size + 
  currenex_currenexforex_now_cbp_v10.amount.size

-- Display: Offer
currenex_currenexforex_now_cbp_v10.offer.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Offer
currenex_currenexforex_now_cbp_v10.offer.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Rate: Scale5_Rate
  index, rate = currenex_currenexforex_now_cbp_v10.rate.dissect(buffer, index, packet, parent)

  -- Amount: Amount
  index, amount = currenex_currenexforex_now_cbp_v10.amount.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Offer
currenex_currenexforex_now_cbp_v10.offer.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.offer, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.offer.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.offer.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.offer.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bid: Market level bid

currenex_currenexforex_now_cbp_v10.bid = {}

-- Size: Bid
currenex_currenexforex_now_cbp_v10.bid.size =
  currenex_currenexforex_now_cbp_v10.rate.size + 
  currenex_currenexforex_now_cbp_v10.amount.size

-- Display: Bid
currenex_currenexforex_now_cbp_v10.bid.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bid
currenex_currenexforex_now_cbp_v10.bid.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Rate: Scale5_Rate
  index, rate = currenex_currenexforex_now_cbp_v10.rate.dissect(buffer, index, packet, parent)

  -- Amount: Amount
  index, amount = currenex_currenexforex_now_cbp_v10.amount.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bid
currenex_currenexforex_now_cbp_v10.bid.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.bid, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.bid.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.bid.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.bid.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Level: Market level

currenex_currenexforex_now_cbp_v10.level = {}

-- Size: Level
currenex_currenexforex_now_cbp_v10.level.size =
  currenex_currenexforex_now_cbp_v10.bid.size + 
  currenex_currenexforex_now_cbp_v10.offer.size

-- Display: Level
currenex_currenexforex_now_cbp_v10.level.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Level
currenex_currenexforex_now_cbp_v10.level.fields = function(buffer, offset, packet, parent, level_index)
  local index = offset

  -- Implicit Level Index
  if level_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.level_index, level_index)
    tree.set_generated(iteration)
  end

  -- Bid: Struct of 2 fields
  index, bid = currenex_currenexforex_now_cbp_v10.bid.dissect(buffer, index, packet, parent)

  -- Offer: Struct of 2 fields
  index, offer = currenex_currenexforex_now_cbp_v10.offer.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Level
currenex_currenexforex_now_cbp_v10.level.dissect = function(buffer, offset, packet, parent, level_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.level, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.level.fields(buffer, offset, packet, parent, level_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.level.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.level.fields(buffer, offset, packet, parent, level_index)
  end
end

-- ***********************************************************************
-- Depth Of Book Message: Depth of book updates up to 20 levels

currenex_currenexforex_now_cbp_v10.depth_of_book_message = {}

-- Size: Depth Of Book Message
currenex_currenexforex_now_cbp_v10.depth_of_book_message.size =
  currenex_currenexforex_now_cbp_v10.instrument_index.size + 
  20 * currenex_currenexforex_now_cbp_v10.level.size

-- Display: Depth Of Book Message
currenex_currenexforex_now_cbp_v10.depth_of_book_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Depth Of Book Message
currenex_currenexforex_now_cbp_v10.depth_of_book_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Index: Short
  index, instrument_index = currenex_currenexforex_now_cbp_v10.instrument_index.dissect(buffer, index, packet, parent)

  -- Array Of: Level
  for level_index = 1, 20 do
    index, level = currenex_currenexforex_now_cbp_v10.level.dissect(buffer, index, packet, parent, level_index)
  end

  return index
end

-- Dissect: Depth Of Book Message
currenex_currenexforex_now_cbp_v10.depth_of_book_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.depth_of_book_message, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.depth_of_book_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.depth_of_book_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.depth_of_book_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Subscription Reply Message: Response to MassSubscriptionRequest

currenex_currenexforex_now_cbp_v10.mass_subscription_reply_message = {}

-- Size: Mass Subscription Reply Message
currenex_currenexforex_now_cbp_v10.mass_subscription_reply_message.size =
  currenex_currenexforex_now_cbp_v10.session_id.size + 
  currenex_currenexforex_now_cbp_v10.type.size + 
  currenex_currenexforex_now_cbp_v10.reason_alpha_50.size

-- Display: Mass Subscription Reply Message
currenex_currenexforex_now_cbp_v10.mass_subscription_reply_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Subscription Reply Message
currenex_currenexforex_now_cbp_v10.mass_subscription_reply_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_now_cbp_v10.session_id.dissect(buffer, index, packet, parent)

  -- Type: Alpha
  index, type = currenex_currenexforex_now_cbp_v10.type.dissect(buffer, index, packet, parent)

  -- Reason Alpha 50: Alpha
  index, reason_alpha_50 = currenex_currenexforex_now_cbp_v10.reason_alpha_50.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Subscription Reply Message
currenex_currenexforex_now_cbp_v10.mass_subscription_reply_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.mass_subscription_reply_message, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.mass_subscription_reply_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.mass_subscription_reply_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.mass_subscription_reply_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Subscription Reply Message: Response to SubscriptionRequest

currenex_currenexforex_now_cbp_v10.subscription_reply_message = {}

-- Size: Subscription Reply Message
currenex_currenexforex_now_cbp_v10.subscription_reply_message.size =
  currenex_currenexforex_now_cbp_v10.session_id.size + 
  currenex_currenexforex_now_cbp_v10.instrument_index.size + 
  currenex_currenexforex_now_cbp_v10.type.size + 
  currenex_currenexforex_now_cbp_v10.reason_alpha_50.size

-- Display: Subscription Reply Message
currenex_currenexforex_now_cbp_v10.subscription_reply_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Subscription Reply Message
currenex_currenexforex_now_cbp_v10.subscription_reply_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_now_cbp_v10.session_id.dissect(buffer, index, packet, parent)

  -- Instrument Index: Short
  index, instrument_index = currenex_currenexforex_now_cbp_v10.instrument_index.dissect(buffer, index, packet, parent)

  -- Type: Alpha
  index, type = currenex_currenexforex_now_cbp_v10.type.dissect(buffer, index, packet, parent)

  -- Reason Alpha 50: Alpha
  index, reason_alpha_50 = currenex_currenexforex_now_cbp_v10.reason_alpha_50.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Subscription Reply Message
currenex_currenexforex_now_cbp_v10.subscription_reply_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.subscription_reply_message, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.subscription_reply_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.subscription_reply_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.subscription_reply_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Subscription Request Message: Subscribe or unsubscribe all instruments at once

currenex_currenexforex_now_cbp_v10.mass_subscription_request_message = {}

-- Size: Mass Subscription Request Message
currenex_currenexforex_now_cbp_v10.mass_subscription_request_message.size =
  currenex_currenexforex_now_cbp_v10.session_id.size + 
  currenex_currenexforex_now_cbp_v10.subscription_type.size + 
  currenex_currenexforex_now_cbp_v10.subscribe_to_now_depth_of_book.size + 
  currenex_currenexforex_now_cbp_v10.subscribe_to_now_paid_given_with_bucketed_size.size + 
  currenex_currenexforex_now_cbp_v10.subscribe_to_now_wamr_with_confidence_factor.size + 
  currenex_currenexforex_now_cbp_v10.subscribe_to_now_mid_activity_indicator.size

-- Display: Mass Subscription Request Message
currenex_currenexforex_now_cbp_v10.mass_subscription_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Subscription Request Message
currenex_currenexforex_now_cbp_v10.mass_subscription_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_now_cbp_v10.session_id.dissect(buffer, index, packet, parent)

  -- Subscription Type: Alpha
  index, subscription_type = currenex_currenexforex_now_cbp_v10.subscription_type.dissect(buffer, index, packet, parent)

  -- Subscribe To Now Depth Of Book: Alpha
  index, subscribe_to_now_depth_of_book = currenex_currenexforex_now_cbp_v10.subscribe_to_now_depth_of_book.dissect(buffer, index, packet, parent)

  -- Subscribe To Now Paid Given With Bucketed Size: Alpha
  index, subscribe_to_now_paid_given_with_bucketed_size = currenex_currenexforex_now_cbp_v10.subscribe_to_now_paid_given_with_bucketed_size.dissect(buffer, index, packet, parent)

  -- Subscribe To Now Wamr With Confidence Factor: Alpha
  index, subscribe_to_now_wamr_with_confidence_factor = currenex_currenexforex_now_cbp_v10.subscribe_to_now_wamr_with_confidence_factor.dissect(buffer, index, packet, parent)

  -- Subscribe To Now Mid Activity Indicator: Alpha
  index, subscribe_to_now_mid_activity_indicator = currenex_currenexforex_now_cbp_v10.subscribe_to_now_mid_activity_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Subscription Request Message
currenex_currenexforex_now_cbp_v10.mass_subscription_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.mass_subscription_request_message, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.mass_subscription_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.mass_subscription_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.mass_subscription_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Subscription Request Message: Request market data for a specific instrument

currenex_currenexforex_now_cbp_v10.subscription_request_message = {}

-- Size: Subscription Request Message
currenex_currenexforex_now_cbp_v10.subscription_request_message.size =
  currenex_currenexforex_now_cbp_v10.session_id.size + 
  currenex_currenexforex_now_cbp_v10.subscription_type.size + 
  currenex_currenexforex_now_cbp_v10.instrument_index.size + 
  currenex_currenexforex_now_cbp_v10.subscribe_to_now_depth_of_book.size + 
  currenex_currenexforex_now_cbp_v10.subscribe_to_now_paid_given_with_bucketed_size.size + 
  currenex_currenexforex_now_cbp_v10.subscribe_to_now_wamr_with_confidence_factor.size + 
  currenex_currenexforex_now_cbp_v10.subscribe_to_now_mid_activity_indicator.size

-- Display: Subscription Request Message
currenex_currenexforex_now_cbp_v10.subscription_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Subscription Request Message
currenex_currenexforex_now_cbp_v10.subscription_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_now_cbp_v10.session_id.dissect(buffer, index, packet, parent)

  -- Subscription Type: Alpha
  index, subscription_type = currenex_currenexforex_now_cbp_v10.subscription_type.dissect(buffer, index, packet, parent)

  -- Instrument Index: Short
  index, instrument_index = currenex_currenexforex_now_cbp_v10.instrument_index.dissect(buffer, index, packet, parent)

  -- Subscribe To Now Depth Of Book: Alpha
  index, subscribe_to_now_depth_of_book = currenex_currenexforex_now_cbp_v10.subscribe_to_now_depth_of_book.dissect(buffer, index, packet, parent)

  -- Subscribe To Now Paid Given With Bucketed Size: Alpha
  index, subscribe_to_now_paid_given_with_bucketed_size = currenex_currenexforex_now_cbp_v10.subscribe_to_now_paid_given_with_bucketed_size.dissect(buffer, index, packet, parent)

  -- Subscribe To Now Wamr With Confidence Factor: Alpha
  index, subscribe_to_now_wamr_with_confidence_factor = currenex_currenexforex_now_cbp_v10.subscribe_to_now_wamr_with_confidence_factor.dissect(buffer, index, packet, parent)

  -- Subscribe To Now Mid Activity Indicator: Alpha
  index, subscribe_to_now_mid_activity_indicator = currenex_currenexforex_now_cbp_v10.subscribe_to_now_mid_activity_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Subscription Request Message
currenex_currenexforex_now_cbp_v10.subscription_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.subscription_request_message, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.subscription_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.subscription_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.subscription_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Info Ack Message: Acknowledge receipt of InstrumentInfo

currenex_currenexforex_now_cbp_v10.instrument_info_ack_message = {}

-- Size: Instrument Info Ack Message
currenex_currenexforex_now_cbp_v10.instrument_info_ack_message.size =
  currenex_currenexforex_now_cbp_v10.session_id.size + 
  currenex_currenexforex_now_cbp_v10.instrument_index.size

-- Display: Instrument Info Ack Message
currenex_currenexforex_now_cbp_v10.instrument_info_ack_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Info Ack Message
currenex_currenexforex_now_cbp_v10.instrument_info_ack_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_now_cbp_v10.session_id.dissect(buffer, index, packet, parent)

  -- Instrument Index: Short
  index, instrument_index = currenex_currenexforex_now_cbp_v10.instrument_index.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Info Ack Message
currenex_currenexforex_now_cbp_v10.instrument_info_ack_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.instrument_info_ack_message, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.instrument_info_ack_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.instrument_info_ack_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.instrument_info_ack_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Info: Definition of a currency or metal instrument

currenex_currenexforex_now_cbp_v10.instrument_info = {}

-- Size: Instrument Info
currenex_currenexforex_now_cbp_v10.instrument_info.size =
  currenex_currenexforex_now_cbp_v10.session_id.size + 
  currenex_currenexforex_now_cbp_v10.instrument_index.size + 
  currenex_currenexforex_now_cbp_v10.instrument_type.size + 
  currenex_currenexforex_now_cbp_v10.instrument_id.size + 
  currenex_currenexforex_now_cbp_v10.settlement_date.size

-- Display: Instrument Info
currenex_currenexforex_now_cbp_v10.instrument_info.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Info
currenex_currenexforex_now_cbp_v10.instrument_info.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_now_cbp_v10.session_id.dissect(buffer, index, packet, parent)

  -- Instrument Index: Short
  index, instrument_index = currenex_currenexforex_now_cbp_v10.instrument_index.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alpha
  index, instrument_type = currenex_currenexforex_now_cbp_v10.instrument_type.dissect(buffer, index, packet, parent)

  -- Instrument Id: Alpha
  index, instrument_id = currenex_currenexforex_now_cbp_v10.instrument_id.dissect(buffer, index, packet, parent)

  -- Settlement Date: Long
  index, settlement_date = currenex_currenexforex_now_cbp_v10.settlement_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Info
currenex_currenexforex_now_cbp_v10.instrument_info.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.instrument_info, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.instrument_info.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.instrument_info.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.instrument_info.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Heart Beat Message: Keep-alive ping sent every 15 seconds; client must respond

currenex_currenexforex_now_cbp_v10.heart_beat_message = {}

-- Size: Heart Beat Message
currenex_currenexforex_now_cbp_v10.heart_beat_message.size =
  currenex_currenexforex_now_cbp_v10.session_id.size

-- Display: Heart Beat Message
currenex_currenexforex_now_cbp_v10.heart_beat_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heart Beat Message
currenex_currenexforex_now_cbp_v10.heart_beat_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_now_cbp_v10.session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heart Beat Message
currenex_currenexforex_now_cbp_v10.heart_beat_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.heart_beat_message, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.heart_beat_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.heart_beat_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.heart_beat_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Message: Terminate a session by sending or receiving a Logout message

currenex_currenexforex_now_cbp_v10.logout_message = {}

-- Size: Logout Message
currenex_currenexforex_now_cbp_v10.logout_message.size =
  currenex_currenexforex_now_cbp_v10.user_id.size + 
  currenex_currenexforex_now_cbp_v10.session_id.size + 
  currenex_currenexforex_now_cbp_v10.reason_alpha_3.size

-- Display: Logout Message
currenex_currenexforex_now_cbp_v10.logout_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Message
currenex_currenexforex_now_cbp_v10.logout_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: Alpha
  index, user_id = currenex_currenexforex_now_cbp_v10.user_id.dissect(buffer, index, packet, parent)

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_now_cbp_v10.session_id.dissect(buffer, index, packet, parent)

  -- Reason Alpha 3: Alpha
  index, reason_alpha_3 = currenex_currenexforex_now_cbp_v10.reason_alpha_3.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout Message
currenex_currenexforex_now_cbp_v10.logout_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.logout_message, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.logout_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.logout_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.logout_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logon Message: Client initiates a session by submitting a Logon message to Currenex_NOW

currenex_currenexforex_now_cbp_v10.logon_message = {}

-- Size: Logon Message
currenex_currenexforex_now_cbp_v10.logon_message.size =
  currenex_currenexforex_now_cbp_v10.user_id.size + 
  currenex_currenexforex_now_cbp_v10.password.size + 
  currenex_currenexforex_now_cbp_v10.session_id.size

-- Display: Logon Message
currenex_currenexforex_now_cbp_v10.logon_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Message
currenex_currenexforex_now_cbp_v10.logon_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: Alpha
  index, user_id = currenex_currenexforex_now_cbp_v10.user_id.dissect(buffer, index, packet, parent)

  -- Password: Alpha
  index, password = currenex_currenexforex_now_cbp_v10.password.dissect(buffer, index, packet, parent)

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_now_cbp_v10.session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon Message
currenex_currenexforex_now_cbp_v10.logon_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.logon_message, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.logon_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.logon_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.logon_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Body: Branch

currenex_currenexforex_now_cbp_v10.message_body = {}

-- Dispatch: Message Body
currenex_currenexforex_now_cbp_v10.message_body.dispatch = {
  ["A"] = currenex_currenexforex_now_cbp_v10.logon_message.dissect,
  ["B"] = currenex_currenexforex_now_cbp_v10.logout_message.dissect,
  ["C"] = currenex_currenexforex_now_cbp_v10.heart_beat_message.dissect,
  ["D"] = currenex_currenexforex_now_cbp_v10.instrument_info.dissect,
  ["E"] = currenex_currenexforex_now_cbp_v10.instrument_info_ack_message.dissect,
  ["X"] = currenex_currenexforex_now_cbp_v10.subscription_request_message.dissect,
  ["Y"] = currenex_currenexforex_now_cbp_v10.mass_subscription_request_message.dissect,
  ["G"] = currenex_currenexforex_now_cbp_v10.subscription_reply_message.dissect,
  ["Z"] = currenex_currenexforex_now_cbp_v10.mass_subscription_reply_message.dissect,
  ["d"] = currenex_currenexforex_now_cbp_v10.depth_of_book_message.dissect,
  ["k"] = currenex_currenexforex_now_cbp_v10.paid_given_message.dissect,
  ["r"] = currenex_currenexforex_now_cbp_v10.wamr_with_confidence_factor_message.dissect,
  ["x"] = currenex_currenexforex_now_cbp_v10.mid_activity_indicator_message.dissect,
  ["K"] = currenex_currenexforex_now_cbp_v10.reject_message.dissect,
}

-- Dissect: Message Body
currenex_currenexforex_now_cbp_v10.message_body.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = currenex_currenexforex_now_cbp_v10.message_body.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Currenex Itch Market Data Message Header

currenex_currenexforex_now_cbp_v10.message_header = {}

-- Size: Message Header
currenex_currenexforex_now_cbp_v10.message_header.size =
  currenex_currenexforex_now_cbp_v10.sequence_number.size + 
  currenex_currenexforex_now_cbp_v10.timestamp.size + 
  currenex_currenexforex_now_cbp_v10.message_type.size

-- Display: Message Header
currenex_currenexforex_now_cbp_v10.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
currenex_currenexforex_now_cbp_v10.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = currenex_currenexforex_now_cbp_v10.sequence_number.dissect(buffer, index, packet, parent)

  -- Timestamp: 4 Byte Signed Fixed Width Integer
  index, timestamp = currenex_currenexforex_now_cbp_v10.timestamp.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 14 values
  index, message_type = currenex_currenexforex_now_cbp_v10.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
currenex_currenexforex_now_cbp_v10.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.message_header, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Itch Frame: One Currenex Itch record, from SOH through ETX

currenex_currenexforex_now_cbp_v10.itch_frame = {}

-- Calculate size of: Itch Frame
currenex_currenexforex_now_cbp_v10.itch_frame.size = function(buffer, offset)
  local index = 0

  index = index + currenex_currenexforex_now_cbp_v10.itch_message_start.size

  index = index + currenex_currenexforex_now_cbp_v10.message_header.size

  -- Calculate runtime size of Message Body field
  local message_body_offset = offset + index
  local message_body_type = buffer(message_body_offset - 1, 1):string()
  index = index + currenex_currenexforex_now_cbp_v10.message_body.size(buffer, message_body_offset, message_body_type)

  index = index + currenex_currenexforex_now_cbp_v10.itch_message_end.size

  return index
end

-- Display: Itch Frame
currenex_currenexforex_now_cbp_v10.itch_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Itch Frame
currenex_currenexforex_now_cbp_v10.itch_frame.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Itch Message Start: 1 Byte Unsigned Fixed Width Integer Static
  if show.delimiters then
    index, itch_message_start = currenex_currenexforex_now_cbp_v10.itch_message_start.dissect(buffer, index, packet, parent)
  else
    index = index + currenex_currenexforex_now_cbp_v10.itch_message_start.size
  end

  -- Message Header: Struct of 3 fields
  index, message_header = currenex_currenexforex_now_cbp_v10.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Message Body: Runtime Type with 14 branches
  index = currenex_currenexforex_now_cbp_v10.message_body.dissect(buffer, index, packet, parent, message_type)

  -- Itch Message End: 1 Byte Unsigned Fixed Width Integer
  if show.delimiters then
    index, itch_message_end = currenex_currenexforex_now_cbp_v10.itch_message_end.dissect(buffer, index, packet, parent)
  else
    index = index + currenex_currenexforex_now_cbp_v10.itch_message_end.size
  end

  return index
end

-- Dissect: Itch Frame
currenex_currenexforex_now_cbp_v10.itch_frame.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10.fields.itch_frame, buffer(offset, 0))
    local index = currenex_currenexforex_now_cbp_v10.itch_frame.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_now_cbp_v10.itch_frame.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_now_cbp_v10.itch_frame.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Currenex Itch Udp Packet

currenex_currenexforex_now_cbp_v10.packet = {}

-- Verify required size of Udp packet
currenex_currenexforex_now_cbp_v10.packet.requiredsize = function(buffer)
  return buffer:len() >= currenex_currenexforex_now_cbp_v10.itch_message_start.size + currenex_currenexforex_now_cbp_v10.message_header.size
end

-- Dissect Packet
currenex_currenexforex_now_cbp_v10.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Itch Frame
  local end_of_payload = buffer:len()

  -- Itch Frame: Struct of 4 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, itch_frame = currenex_currenexforex_now_cbp_v10.itch_frame.dissect(buffer, index, packet, parent)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_currenex_currenexforex_now_cbp_v10.init()
end

-- Dissector for Currenex CurrenexForex Now Cbp 10
function omi_currenex_currenexforex_now_cbp_v10.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_currenex_currenexforex_now_cbp_v10.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_currenex_currenexforex_now_cbp_v10, buffer(), omi_currenex_currenexforex_now_cbp_v10.description, "("..buffer:len().." Bytes)")
  return currenex_currenexforex_now_cbp_v10.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Itch Message Start Field
currenex_currenexforex_now_cbp_v10.itch_message_start.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 0 + 1 then
    return false
  end

  -- Attempt to read field
  local value = buffer(0, 1):uint()

  if value == 1 then
    return true
  end

  return false
end

-- Dissector Heuristic for Currenex CurrenexForex Now Cbp 10 (Udp)
local function omi_currenex_currenexforex_now_cbp_v10_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not currenex_currenexforex_now_cbp_v10.packet.requiredsize(buffer) then return false end

  -- Verify Itch Message Start
  if not currenex_currenexforex_now_cbp_v10.itch_message_start.verify(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_currenex_currenexforex_now_cbp_v10
  omi_currenex_currenexforex_now_cbp_v10.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Currenex CurrenexForex Now Cbp 10
omi_currenex_currenexforex_now_cbp_v10:register_heuristic("udp", omi_currenex_currenexforex_now_cbp_v10_udp_heuristic)

-- Register Currenex CurrenexForex Now Cbp 10 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_currenex_currenexforex_now_cbp_v10)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Currenex
--   Version: 10
--   Date: Monday, May 7, 2018
--   Specification: Currenex_NOW_Itch_Specification.pdf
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
