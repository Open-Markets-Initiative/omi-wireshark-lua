-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Currenex CurrenexForex Esp Cbp 9 Protocol
local omi_currenex_currenexforex_esp_cbp_v9 = Proto("Omi.Currenex.CurrenexForex.Esp.Cbp.v9", "Currenex CurrenexForex Esp Cbp 9")

-- Protocol table
local currenex_currenexforex_esp_cbp_v9 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Currenex CurrenexForex Esp Cbp 9 Fields
omi_currenex_currenexforex_esp_cbp_v9.fields.attributed = ProtoField.new("Attributed", "currenex.currenexforex.esp.cbp.v9.attributed", ftypes.STRING, nil, nil, nil, "Price rate")
omi_currenex_currenexforex_esp_cbp_v9.fields.instrument_id = ProtoField.new("Instrument Id", "currenex.currenexforex.esp.cbp.v9.instrumentid", ftypes.STRING, nil, nil, nil, "Free form instrument definition string")
omi_currenex_currenexforex_esp_cbp_v9.fields.instrument_index = ProtoField.new("Instrument Index", "currenex.currenexforex.esp.cbp.v9.instrumentindex", ftypes.INT16, nil, nil, nil, "Numeric identifier for currency pair identified by the instrument id")
omi_currenex_currenexforex_esp_cbp_v9.fields.instrument_type = ProtoField.new("Instrument Type", "currenex.currenexforex.esp.cbp.v9.instrumenttype", ftypes.STRING, nil, nil, nil, "InstrumentType")
omi_currenex_currenexforex_esp_cbp_v9.fields.itch_message_end = ProtoField.new("Itch Message End", "currenex.currenexforex.esp.cbp.v9.itchmessageend", ftypes.UINT8, nil, nil, nil, "End of Currenex Itch message")
omi_currenex_currenexforex_esp_cbp_v9.fields.itch_message_start = ProtoField.new("Itch Message Start", "currenex.currenexforex.esp.cbp.v9.itchmessagestart", ftypes.UINT8, nil, nil, nil, "Start of Currenex Itch message")
omi_currenex_currenexforex_esp_cbp_v9.fields.max_amount = ProtoField.new("Max Amount", "currenex.currenexforex.esp.cbp.v9.maxamount", ftypes.DOUBLE, nil, nil, nil, "The maximum amount being offered at this Price")
omi_currenex_currenexforex_esp_cbp_v9.fields.message_type = ProtoField.new("Message Type", "currenex.currenexforex.esp.cbp.v9.messagetype", ftypes.STRING, nil, nil, nil, "The type of message being sent")
omi_currenex_currenexforex_esp_cbp_v9.fields.min_amount = ProtoField.new("Min Amount", "currenex.currenexforex.esp.cbp.v9.minamount", ftypes.DOUBLE, nil, nil, nil, "The minimum amount being offered at this Price")
omi_currenex_currenexforex_esp_cbp_v9.fields.password = ProtoField.new("Password", "currenex.currenexforex.esp.cbp.v9.password", ftypes.STRING, nil, nil, nil, "User password")
omi_currenex_currenexforex_esp_cbp_v9.fields.price = ProtoField.new("Price", "currenex.currenexforex.esp.cbp.v9.price", ftypes.DOUBLE, nil, nil, nil, "Price rate")
omi_currenex_currenexforex_esp_cbp_v9.fields.price_id = ProtoField.new("Price Id", "currenex.currenexforex.esp.cbp.v9.priceid", ftypes.INT32, nil, nil, nil, "Id assigned to the price, unique across all currency pairs for the scope of the session")
omi_currenex_currenexforex_esp_cbp_v9.fields.price_provider = ProtoField.new("Price Provider", "currenex.currenexforex.esp.cbp.v9.priceprovider", ftypes.STRING, nil, nil, nil, "Market maker id")
omi_currenex_currenexforex_esp_cbp_v9.fields.rate = ProtoField.new("Rate", "currenex.currenexforex.esp.cbp.v9.rate", ftypes.DOUBLE, nil, nil, nil, "Trade execution rate")
omi_currenex_currenexforex_esp_cbp_v9.fields.reason = ProtoField.new("Reason", "currenex.currenexforex.esp.cbp.v9.reason", ftypes.STRING, nil, nil, nil, "Optional text")
omi_currenex_currenexforex_esp_cbp_v9.fields.reject_msg_type = ProtoField.new("Reject Msg Type", "currenex.currenexforex.esp.cbp.v9.rejectmsgtype", ftypes.STRING, nil, nil, nil, "Rejected message type")
omi_currenex_currenexforex_esp_cbp_v9.fields.reject_reason = ProtoField.new("Reject Reason", "currenex.currenexforex.esp.cbp.v9.rejectreason", ftypes.STRING, nil, nil, nil, "Free form reject reason text")
omi_currenex_currenexforex_esp_cbp_v9.fields.reply_type = ProtoField.new("Reply Type", "currenex.currenexforex.esp.cbp.v9.replytype", ftypes.STRING)
omi_currenex_currenexforex_esp_cbp_v9.fields.sequence_number = ProtoField.new("Sequence Number", "currenex.currenexforex.esp.cbp.v9.sequencenumber", ftypes.UINT32, nil, nil, nil, "Directional session based sequence number")
omi_currenex_currenexforex_esp_cbp_v9.fields.session_id = ProtoField.new("Session Id", "currenex.currenexforex.esp.cbp.v9.sessionid", ftypes.INT32, nil, nil, nil, "Unique session id provided by Currenex")
omi_currenex_currenexforex_esp_cbp_v9.fields.settlement_date_utc = ProtoField.new("Settlement Date", "currenex.currenexforex.esp.cbp.v9.settlementdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Settlement date in milliseconds since midnight 01 January 1900 GMT")
omi_currenex_currenexforex_esp_cbp_v9.fields.settlement_date = ProtoField.new("Settlement Date", "currenex.currenexforex.esp.cbp.v9.settlementdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Settlement date in milliseconds since midnight 01 January 1900 GMT")
omi_currenex_currenexforex_esp_cbp_v9.fields.side = ProtoField.new("Side", "currenex.currenexforex.esp.cbp.v9.side", ftypes.STRING)
omi_currenex_currenexforex_esp_cbp_v9.fields.subscribe_to_ticker = ProtoField.new("Subscribe To Ticker", "currenex.currenexforex.esp.cbp.v9.subscribetoticker", ftypes.STRING, nil, nil, nil, "Subscribe to Trade Ticker message")
omi_currenex_currenexforex_esp_cbp_v9.fields.subscription_type = ProtoField.new("Subscription Type", "currenex.currenexforex.esp.cbp.v9.subscriptiontype", ftypes.STRING)
omi_currenex_currenexforex_esp_cbp_v9.fields.ticker_type = ProtoField.new("Ticker Type", "currenex.currenexforex.esp.cbp.v9.tickertype", ftypes.STRING, nil, nil, nil, "Trade execution rate")
omi_currenex_currenexforex_esp_cbp_v9.fields.timestamp = ProtoField.new("Timestamp", "currenex.currenexforex.esp.cbp.v9.timestamp", ftypes.INT32, nil, nil, nil, "Time in milliseconds since midnight GMT")
omi_currenex_currenexforex_esp_cbp_v9.fields.transact_time_utc = ProtoField.new("Transact Time", "currenex.currenexforex.esp.cbp.v9.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Trade transaction time in epoch time GMT")
omi_currenex_currenexforex_esp_cbp_v9.fields.transact_time = ProtoField.new("Transact Time", "currenex.currenexforex.esp.cbp.v9.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Trade transaction time in epoch time GMT")
omi_currenex_currenexforex_esp_cbp_v9.fields.user_id = ProtoField.new("User Id", "currenex.currenexforex.esp.cbp.v9.userid", ftypes.STRING, nil, nil, nil, "User session login id")

-- Currenex CurrenexForex Esp Cbp 9 Framing
omi_currenex_currenexforex_esp_cbp_v9.fields.itch_frame = ProtoField.new("Itch Frame", "currenex.currenexforex.esp.cbp.v9.itchframe", ftypes.STRING, nil, nil, nil, "One Currenex Itch record, from SOH through ETX")
omi_currenex_currenexforex_esp_cbp_v9.fields.message_header = ProtoField.new("Message Header", "currenex.currenexforex.esp.cbp.v9.messageheader", ftypes.STRING, nil, nil, nil, "Currenex Itch Market Data Message Header")
omi_currenex_currenexforex_esp_cbp_v9.fields.packet = ProtoField.new("Packet", "currenex.currenexforex.esp.cbp.v9.packet", ftypes.STRING, nil, nil, nil, "Currenex Itch Udp Packet")

-- Currenex CurrenexForex Esp 9 Application Messages
omi_currenex_currenexforex_esp_cbp_v9.fields.heartbeat = ProtoField.new("Heartbeat", "currenex.currenexforex.esp.cbp.v9.heartbeat", ftypes.STRING, nil, nil, nil, "To ensure session integrity, Currenex sends a heartbeat message every fifteen seconds")
omi_currenex_currenexforex_esp_cbp_v9.fields.instrument_info = ProtoField.new("Instrument Info", "currenex.currenexforex.esp.cbp.v9.instrumentinfo", ftypes.STRING, nil, nil, nil, "Included in the InstrumentInfo message is the InstrumentType, a free form instrument definition, and the InstrumentIndex used to request quotes and manage price updates")
omi_currenex_currenexforex_esp_cbp_v9.fields.instrument_info_ack = ProtoField.new("Instrument Info Ack", "currenex.currenexforex.esp.cbp.v9.instrumentinfoack", ftypes.STRING, nil, nil, nil, "A MP should respond to each received InstrumentInfo message with an InstrumentInfoAck message")
omi_currenex_currenexforex_esp_cbp_v9.fields.logon = ProtoField.new("Logon", "currenex.currenexforex.esp.cbp.v9.logon", ftypes.STRING, nil, nil, nil, "A MP initiates a session by submitting a Logon message to Currenex")
omi_currenex_currenexforex_esp_cbp_v9.fields.logout = ProtoField.new("Logout", "currenex.currenexforex.esp.cbp.v9.logout", ftypes.STRING, nil, nil, nil, "Currenex or a MP can terminate a session by sending a Logout message")
omi_currenex_currenexforex_esp_cbp_v9.fields.price_cancel_message = ProtoField.new("Price Cancel Message", "currenex.currenexforex.esp.cbp.v9.pricecancelmessage", ftypes.STRING, nil, nil, nil, "Price Cancel")
omi_currenex_currenexforex_esp_cbp_v9.fields.price_message = ProtoField.new("Price Message", "currenex.currenexforex.esp.cbp.v9.pricemessage", ftypes.STRING)
omi_currenex_currenexforex_esp_cbp_v9.fields.reject_message = ProtoField.new("Reject Message", "currenex.currenexforex.esp.cbp.v9.rejectmessage", ftypes.STRING, nil, nil, nil, "Included in the InstrumentInfo message is the InstrumentType, a free form instrument definition, and the InstrumentIndex used to request quotes and manage price updates")
omi_currenex_currenexforex_esp_cbp_v9.fields.subscription_reply = ProtoField.new("Subscription Reply", "currenex.currenexforex.esp.cbp.v9.subscriptionreply", ftypes.STRING, nil, nil, nil, "Currenex responds to a SubscriptionRequest with a SubscriptionReply message")
omi_currenex_currenexforex_esp_cbp_v9.fields.subscription_request = ProtoField.new("Subscription Request", "currenex.currenexforex.esp.cbp.v9.subscriptionrequest", ftypes.STRING, nil, nil, nil, "Currenex will stream ESP messages to a MP once it receives a SubscriptionRequest message for the pair")
omi_currenex_currenexforex_esp_cbp_v9.fields.trade_ticker_message = ProtoField.new("Trade Ticker Message", "currenex.currenexforex.esp.cbp.v9.tradetickermessage", ftypes.STRING, nil, nil, nil, "A MP can subscribe to TradeTicker messages by setting SubscribeToTicker=0 in the SubscriptionRequest message")

-----------------------------------------------------------------------
-- Currenex CurrenexForex Esp Cbp 9 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
currenex_currenexforex_esp_cbp_v9.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Currenex CurrenexForex Esp Cbp 9 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.delimiters = false

-- Register Currenex CurrenexForex Esp Cbp 9 Show Options
omi_currenex_currenexforex_esp_cbp_v9.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_currenex_currenexforex_esp_cbp_v9.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_currenex_currenexforex_esp_cbp_v9.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_currenex_currenexforex_esp_cbp_v9.prefs.show_delimiters = Pref.bool("Show Delimiters", show.delimiters, "Parse and add Delimiters to protocol tree")

omi_currenex_currenexforex_esp_cbp_v9.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_currenex_currenexforex_esp_cbp_v9.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_currenex_currenexforex_esp_cbp_v9.prefs.show_application_messages then
    show.application_messages = omi_currenex_currenexforex_esp_cbp_v9.prefs.show_application_messages
  end
  if show.delimiters ~= omi_currenex_currenexforex_esp_cbp_v9.prefs.show_delimiters then
    show.delimiters = omi_currenex_currenexforex_esp_cbp_v9.prefs.show_delimiters
  end
  if show.headers ~= omi_currenex_currenexforex_esp_cbp_v9.prefs.show_headers then
    show.headers = omi_currenex_currenexforex_esp_cbp_v9.prefs.show_headers
  end
  if show.structs ~= omi_currenex_currenexforex_esp_cbp_v9.prefs.show_structs then
    show.structs = omi_currenex_currenexforex_esp_cbp_v9.prefs.show_structs
  end
  if currenex_currenexforex_esp_cbp_v9.timestamp_format ~= omi_currenex_currenexforex_esp_cbp_v9.prefs.timestamp_format then
    currenex_currenexforex_esp_cbp_v9.timestamp_format = omi_currenex_currenexforex_esp_cbp_v9.prefs.timestamp_format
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
-- Currenex CurrenexForex Esp Cbp 9 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Attributed: Price rate

currenex_currenexforex_esp_cbp_v9.attributed = {}

-- Size: Attributed
currenex_currenexforex_esp_cbp_v9.attributed.size = 1

-- Display: Attributed
currenex_currenexforex_esp_cbp_v9.attributed.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Attributed: No Value"
  end

  if value == "1" then
    return "Attributed: Attributed (1)"
  end
  if value == "2" then
    return "Attributed: Not Attributed (2)"
  end

  return "Attributed: Unknown("..value..")"
end

-- Dissect: Attributed
currenex_currenexforex_esp_cbp_v9.attributed.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.attributed.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_esp_cbp_v9.attributed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.attributed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id: Free form instrument definition string

currenex_currenexforex_esp_cbp_v9.instrument_id = {}

-- Size: Instrument Id
currenex_currenexforex_esp_cbp_v9.instrument_id.size = 20

-- Display: Instrument Id
currenex_currenexforex_esp_cbp_v9.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
currenex_currenexforex_esp_cbp_v9.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.instrument_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = currenex_currenexforex_esp_cbp_v9.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Index: Numeric identifier for currency pair identified by the instrument id

currenex_currenexforex_esp_cbp_v9.instrument_index = {}

-- Size: Instrument Index
currenex_currenexforex_esp_cbp_v9.instrument_index.size = 2

-- Parse: Instrument Index
currenex_currenexforex_esp_cbp_v9.instrument_index.parse = TvbRange.int

-- Display: Instrument Index
currenex_currenexforex_esp_cbp_v9.instrument_index.display = function(value)
  return "Instrument Index: "..value
end

-- Dissect: Instrument Index
currenex_currenexforex_esp_cbp_v9.instrument_index.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.instrument_index.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_esp_cbp_v9.instrument_index.parse(range)
  local display = currenex_currenexforex_esp_cbp_v9.instrument_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.instrument_index, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Type

currenex_currenexforex_esp_cbp_v9.instrument_type = {}

-- Size: Instrument Type
currenex_currenexforex_esp_cbp_v9.instrument_type.size = 1

-- Display: Instrument Type
currenex_currenexforex_esp_cbp_v9.instrument_type.display = function(value)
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
currenex_currenexforex_esp_cbp_v9.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.instrument_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_esp_cbp_v9.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.instrument_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Itch Message End: End of Currenex Itch message

currenex_currenexforex_esp_cbp_v9.itch_message_end = {}

-- Size: Itch Message End
currenex_currenexforex_esp_cbp_v9.itch_message_end.size = 1

-- Parse: Itch Message End
currenex_currenexforex_esp_cbp_v9.itch_message_end.parse = TvbRange.uint

-- Display: Itch Message End
currenex_currenexforex_esp_cbp_v9.itch_message_end.display = function(value)
  return "Itch Message End: "..value
end

-- Dissect: Itch Message End
currenex_currenexforex_esp_cbp_v9.itch_message_end.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.itch_message_end.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_esp_cbp_v9.itch_message_end.parse(range)
  local display = currenex_currenexforex_esp_cbp_v9.itch_message_end.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.itch_message_end, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Itch Message Start: Start of Currenex Itch message

currenex_currenexforex_esp_cbp_v9.itch_message_start = {}

-- Size: Itch Message Start
currenex_currenexforex_esp_cbp_v9.itch_message_start.size = 1

-- Parse: Itch Message Start
currenex_currenexforex_esp_cbp_v9.itch_message_start.parse = TvbRange.uint

-- Display: Itch Message Start
currenex_currenexforex_esp_cbp_v9.itch_message_start.display = function(value)
  if value == 1 then
    return "Itch Message Start: Soh (1)"
  end

  return "Itch Message Start: Unknown("..value..")"
end

-- Dissect: Itch Message Start
currenex_currenexforex_esp_cbp_v9.itch_message_start.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.itch_message_start.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_esp_cbp_v9.itch_message_start.parse(range)
  local display = currenex_currenexforex_esp_cbp_v9.itch_message_start.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.itch_message_start, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Amount: The maximum amount being offered at this Price

currenex_currenexforex_esp_cbp_v9.max_amount = {}

-- Size: Max Amount
currenex_currenexforex_esp_cbp_v9.max_amount.size = 8

-- Parse: Max Amount
currenex_currenexforex_esp_cbp_v9.max_amount.parse = TvbRange.int64

-- Display: Max Amount
currenex_currenexforex_esp_cbp_v9.max_amount.display = function(value)
  return "Max Amount: "..value
end

-- Translate: Max Amount
currenex_currenexforex_esp_cbp_v9.max_amount.translate = function(raw)
  return raw:tonumber()/100
end

-- Dissect: Max Amount
currenex_currenexforex_esp_cbp_v9.max_amount.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.max_amount.size
  local range = buffer(offset, length)
  local raw = currenex_currenexforex_esp_cbp_v9.max_amount.parse(range)
  local value = currenex_currenexforex_esp_cbp_v9.max_amount.translate(raw)
  local display = currenex_currenexforex_esp_cbp_v9.max_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.max_amount, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: The type of message being sent

currenex_currenexforex_esp_cbp_v9.message_type = {}

-- Size: Message Type
currenex_currenexforex_esp_cbp_v9.message_type.size = 1

-- Parse: Message Type
currenex_currenexforex_esp_cbp_v9.message_type.parse = TvbRange.string

-- Display: Message Type
currenex_currenexforex_esp_cbp_v9.message_type.labels = {
  ["A"] = "Message Type: Logon (A)",
  ["B"] = "Message Type: Logout (B)",
  ["C"] = "Message Type: Heartbeat (C)",
  ["D"] = "Message Type: Instrument Info (D)",
  ["E"] = "Message Type: Instrument Info Ack (E)",
  ["F"] = "Message Type: Subscription Request (F)",
  ["G"] = "Message Type: Subscription Reply (G)",
  ["H"] = "Message Type: Price Message (H)",
  ["I"] = "Message Type: Price Cancel Message (I)",
  ["J"] = "Message Type: Trade Ticker Message (J)",
  ["K"] = "Message Type: Reject Message (K)",
}

currenex_currenexforex_esp_cbp_v9.message_type.display = function(value)
  return currenex_currenexforex_esp_cbp_v9.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
currenex_currenexforex_esp_cbp_v9.message_type.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.message_type.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_esp_cbp_v9.message_type.parse(range)
  local display = currenex_currenexforex_esp_cbp_v9.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Amount: The minimum amount being offered at this Price

currenex_currenexforex_esp_cbp_v9.min_amount = {}

-- Size: Min Amount
currenex_currenexforex_esp_cbp_v9.min_amount.size = 8

-- Parse: Min Amount
currenex_currenexforex_esp_cbp_v9.min_amount.parse = TvbRange.int64

-- Display: Min Amount
currenex_currenexforex_esp_cbp_v9.min_amount.display = function(value)
  return "Min Amount: "..value
end

-- Translate: Min Amount
currenex_currenexforex_esp_cbp_v9.min_amount.translate = function(raw)
  return raw:tonumber()/100
end

-- Dissect: Min Amount
currenex_currenexforex_esp_cbp_v9.min_amount.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.min_amount.size
  local range = buffer(offset, length)
  local raw = currenex_currenexforex_esp_cbp_v9.min_amount.parse(range)
  local value = currenex_currenexforex_esp_cbp_v9.min_amount.translate(raw)
  local display = currenex_currenexforex_esp_cbp_v9.min_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.min_amount, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: User password

currenex_currenexforex_esp_cbp_v9.password = {}

-- Size: Password
currenex_currenexforex_esp_cbp_v9.password.size = 20

-- Display: Password
currenex_currenexforex_esp_cbp_v9.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
currenex_currenexforex_esp_cbp_v9.password.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = currenex_currenexforex_esp_cbp_v9.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Price rate

currenex_currenexforex_esp_cbp_v9.price = {}

-- Size: Price
currenex_currenexforex_esp_cbp_v9.price.size = 4

-- Parse: Price
currenex_currenexforex_esp_cbp_v9.price.parse = TvbRange.int

-- Display: Price
currenex_currenexforex_esp_cbp_v9.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
currenex_currenexforex_esp_cbp_v9.price.translate = function(raw)
  return raw/100000
end

-- Dissect: Price
currenex_currenexforex_esp_cbp_v9.price.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.price.size
  local range = buffer(offset, length)
  local raw = currenex_currenexforex_esp_cbp_v9.price.parse(range)
  local value = currenex_currenexforex_esp_cbp_v9.price.translate(raw)
  local display = currenex_currenexforex_esp_cbp_v9.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Id: Id assigned to the price, unique across all currency pairs for the scope of the session

currenex_currenexforex_esp_cbp_v9.price_id = {}

-- Size: Price Id
currenex_currenexforex_esp_cbp_v9.price_id.size = 4

-- Parse: Price Id
currenex_currenexforex_esp_cbp_v9.price_id.parse = TvbRange.int

-- Display: Price Id
currenex_currenexforex_esp_cbp_v9.price_id.display = function(value)
  return "Price Id: "..value
end

-- Dissect: Price Id
currenex_currenexforex_esp_cbp_v9.price_id.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.price_id.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_esp_cbp_v9.price_id.parse(range)
  local display = currenex_currenexforex_esp_cbp_v9.price_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.price_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Provider: Market maker id

currenex_currenexforex_esp_cbp_v9.price_provider = {}

-- Size: Price Provider
currenex_currenexforex_esp_cbp_v9.price_provider.size = 4

-- Display: Price Provider
currenex_currenexforex_esp_cbp_v9.price_provider.display = function(value)
  return "Price Provider: "..value
end

-- Dissect: Price Provider
currenex_currenexforex_esp_cbp_v9.price_provider.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.price_provider.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = currenex_currenexforex_esp_cbp_v9.price_provider.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.price_provider, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rate: Trade execution rate

currenex_currenexforex_esp_cbp_v9.rate = {}

-- Size: Rate
currenex_currenexforex_esp_cbp_v9.rate.size = 4

-- Parse: Rate
currenex_currenexforex_esp_cbp_v9.rate.parse = TvbRange.int

-- Display: Rate
currenex_currenexforex_esp_cbp_v9.rate.display = function(value)
  return "Rate: "..value
end

-- Translate: Rate
currenex_currenexforex_esp_cbp_v9.rate.translate = function(raw)
  return raw/100000
end

-- Dissect: Rate
currenex_currenexforex_esp_cbp_v9.rate.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.rate.size
  local range = buffer(offset, length)
  local raw = currenex_currenexforex_esp_cbp_v9.rate.parse(range)
  local value = currenex_currenexforex_esp_cbp_v9.rate.translate(raw)
  local display = currenex_currenexforex_esp_cbp_v9.rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.rate, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: Optional text

currenex_currenexforex_esp_cbp_v9.reason = {}

-- Size: Reason
currenex_currenexforex_esp_cbp_v9.reason.size = 3

-- Display: Reason
currenex_currenexforex_esp_cbp_v9.reason.display = function(value)
  return "Reason: "..value
end

-- Dissect: Reason
currenex_currenexforex_esp_cbp_v9.reason.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = currenex_currenexforex_esp_cbp_v9.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Msg Type: Rejected message type

currenex_currenexforex_esp_cbp_v9.reject_msg_type = {}

-- Size: Reject Msg Type
currenex_currenexforex_esp_cbp_v9.reject_msg_type.size = 1

-- Display: Reject Msg Type
currenex_currenexforex_esp_cbp_v9.reject_msg_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Reject Msg Type: No Value"
  end

  return "Reject Msg Type: "..value
end

-- Dissect: Reject Msg Type
currenex_currenexforex_esp_cbp_v9.reject_msg_type.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.reject_msg_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_esp_cbp_v9.reject_msg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.reject_msg_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason: Free form reject reason text

currenex_currenexforex_esp_cbp_v9.reject_reason = {}

-- Size: Reject Reason
currenex_currenexforex_esp_cbp_v9.reject_reason.size = 50

-- Display: Reject Reason
currenex_currenexforex_esp_cbp_v9.reject_reason.display = function(value)
  return "Reject Reason: "..value
end

-- Dissect: Reject Reason
currenex_currenexforex_esp_cbp_v9.reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.reject_reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = currenex_currenexforex_esp_cbp_v9.reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reply Type

currenex_currenexforex_esp_cbp_v9.reply_type = {}

-- Size: Reply Type
currenex_currenexforex_esp_cbp_v9.reply_type.size = 1

-- Display: Reply Type
currenex_currenexforex_esp_cbp_v9.reply_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Reply Type: No Value"
  end

  if value == "1" then
    return "Reply Type: Accepted (1)"
  end
  if value == "2" then
    return "Reply Type: Rejected (2)"
  end

  return "Reply Type: Unknown("..value..")"
end

-- Dissect: Reply Type
currenex_currenexforex_esp_cbp_v9.reply_type.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.reply_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_esp_cbp_v9.reply_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.reply_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Directional session based sequence number

currenex_currenexforex_esp_cbp_v9.sequence_number = {}

-- Size: Sequence Number
currenex_currenexforex_esp_cbp_v9.sequence_number.size = 4

-- Parse: Sequence Number
currenex_currenexforex_esp_cbp_v9.sequence_number.parse = TvbRange.uint

-- Display: Sequence Number
currenex_currenexforex_esp_cbp_v9.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
currenex_currenexforex_esp_cbp_v9.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.sequence_number.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_esp_cbp_v9.sequence_number.parse(range)
  local display = currenex_currenexforex_esp_cbp_v9.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: Unique session id provided by Currenex

currenex_currenexforex_esp_cbp_v9.session_id = {}

-- Size: Session Id
currenex_currenexforex_esp_cbp_v9.session_id.size = 4

-- Parse: Session Id
currenex_currenexforex_esp_cbp_v9.session_id.parse = TvbRange.int

-- Display: Session Id
currenex_currenexforex_esp_cbp_v9.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
currenex_currenexforex_esp_cbp_v9.session_id.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.session_id.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_esp_cbp_v9.session_id.parse(range)
  local display = currenex_currenexforex_esp_cbp_v9.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Date: Settlement date in milliseconds since midnight 01 January 1900 GMT

currenex_currenexforex_esp_cbp_v9.settlement_date = {}

-- Size: Settlement Date
currenex_currenexforex_esp_cbp_v9.settlement_date.size = 8

-- Parse: Settlement Date
currenex_currenexforex_esp_cbp_v9.settlement_date.parse = TvbRange.int64

-- Dissect: Settlement Date
currenex_currenexforex_esp_cbp_v9.settlement_date.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.settlement_date.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_esp_cbp_v9.settlement_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_currenex_currenexforex_esp_cbp_v9.fields.settlement_date
  if currenex_currenexforex_esp_cbp_v9.timestamp_format == 3 then field = omi_currenex_currenexforex_esp_cbp_v9.fields.settlement_date_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Side

currenex_currenexforex_esp_cbp_v9.side = {}

-- Size: Side
currenex_currenexforex_esp_cbp_v9.side.size = 1

-- Display: Side
currenex_currenexforex_esp_cbp_v9.side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Side: No Value"
  end

  if value == "1" then
    return "Side: Bid (1)"
  end
  if value == "2" then
    return "Side: Offer (2)"
  end

  return "Side: Unknown("..value..")"
end

-- Dissect: Side
currenex_currenexforex_esp_cbp_v9.side.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_esp_cbp_v9.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subscribe To Ticker: Subscribe to Trade Ticker message

currenex_currenexforex_esp_cbp_v9.subscribe_to_ticker = {}

-- Size: Subscribe To Ticker
currenex_currenexforex_esp_cbp_v9.subscribe_to_ticker.size = 1

-- Display: Subscribe To Ticker
currenex_currenexforex_esp_cbp_v9.subscribe_to_ticker.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Subscribe To Ticker: No Value"
  end

  if value == "0" then
    return "Subscribe To Ticker: Subscribe (0)"
  end
  if value == "1" then
    return "Subscribe To Ticker: Do Not Subscribe (1)"
  end

  return "Subscribe To Ticker: Unknown("..value..")"
end

-- Dissect: Subscribe To Ticker
currenex_currenexforex_esp_cbp_v9.subscribe_to_ticker.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.subscribe_to_ticker.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_esp_cbp_v9.subscribe_to_ticker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.subscribe_to_ticker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subscription Type

currenex_currenexforex_esp_cbp_v9.subscription_type = {}

-- Size: Subscription Type
currenex_currenexforex_esp_cbp_v9.subscription_type.size = 1

-- Display: Subscription Type
currenex_currenexforex_esp_cbp_v9.subscription_type.display = function(value)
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
currenex_currenexforex_esp_cbp_v9.subscription_type.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.subscription_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_esp_cbp_v9.subscription_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.subscription_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ticker Type: Trade execution rate

currenex_currenexforex_esp_cbp_v9.ticker_type = {}

-- Size: Ticker Type
currenex_currenexforex_esp_cbp_v9.ticker_type.size = 1

-- Display: Ticker Type
currenex_currenexforex_esp_cbp_v9.ticker_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ticker Type: No Value"
  end

  if value == "1" then
    return "Ticker Type: Given (1)"
  end
  if value == "2" then
    return "Ticker Type: Paid (2)"
  end

  return "Ticker Type: Unknown("..value..")"
end

-- Dissect: Ticker Type
currenex_currenexforex_esp_cbp_v9.ticker_type.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.ticker_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_esp_cbp_v9.ticker_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.ticker_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Time in milliseconds since midnight GMT

currenex_currenexforex_esp_cbp_v9.timestamp = {}

-- Size: Timestamp
currenex_currenexforex_esp_cbp_v9.timestamp.size = 4

-- Parse: Timestamp
currenex_currenexforex_esp_cbp_v9.timestamp.parse = TvbRange.int

-- Display: Timestamp
currenex_currenexforex_esp_cbp_v9.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if currenex_currenexforex_esp_cbp_v9.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(value / 1000)
  local milliseconds = value % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if currenex_currenexforex_esp_cbp_v9.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = currenex_currenexforex_esp_cbp_v9.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Timestamp
currenex_currenexforex_esp_cbp_v9.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.timestamp.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_esp_cbp_v9.timestamp.parse(range)
  local display = currenex_currenexforex_esp_cbp_v9.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transact Time: Trade transaction time in epoch time GMT

currenex_currenexforex_esp_cbp_v9.transact_time = {}

-- Size: Transact Time
currenex_currenexforex_esp_cbp_v9.transact_time.size = 8

-- Parse: Transact Time
currenex_currenexforex_esp_cbp_v9.transact_time.parse = TvbRange.int64

-- Dissect: Transact Time
currenex_currenexforex_esp_cbp_v9.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.transact_time.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_esp_cbp_v9.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_currenex_currenexforex_esp_cbp_v9.fields.transact_time
  if currenex_currenexforex_esp_cbp_v9.timestamp_format == 3 then field = omi_currenex_currenexforex_esp_cbp_v9.fields.transact_time_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- User Id: User session login id

currenex_currenexforex_esp_cbp_v9.user_id = {}

-- Size: User Id
currenex_currenexforex_esp_cbp_v9.user_id.size = 20

-- Display: User Id
currenex_currenexforex_esp_cbp_v9.user_id.display = function(value)
  return "User Id: "..value
end

-- Dissect: User Id
currenex_currenexforex_esp_cbp_v9.user_id.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_esp_cbp_v9.user_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = currenex_currenexforex_esp_cbp_v9.user_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.user_id, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Currenex CurrenexForex Esp Cbp 9
-----------------------------------------------------------------------

-- ***********************************************************************
-- Reject Message: Included in the InstrumentInfo message is the InstrumentType, a free form
-- instrument definition, and the InstrumentIndex used to request quotes and manage price updates

currenex_currenexforex_esp_cbp_v9.reject_message = {}

-- Size: Reject Message
currenex_currenexforex_esp_cbp_v9.reject_message.size =
  currenex_currenexforex_esp_cbp_v9.session_id.size + 
  currenex_currenexforex_esp_cbp_v9.reject_msg_type.size + 
  currenex_currenexforex_esp_cbp_v9.reject_reason.size

-- Display: Reject Message
currenex_currenexforex_esp_cbp_v9.reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reject Message
currenex_currenexforex_esp_cbp_v9.reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_esp_cbp_v9.session_id.dissect(buffer, index, packet, parent)

  -- Reject Msg Type: Alpha
  index, reject_msg_type = currenex_currenexforex_esp_cbp_v9.reject_msg_type.dissect(buffer, index, packet, parent)

  -- Reject Reason: Alpha
  index, reject_reason = currenex_currenexforex_esp_cbp_v9.reject_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reject Message
currenex_currenexforex_esp_cbp_v9.reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.reject_message, buffer(offset, 0))
    local index = currenex_currenexforex_esp_cbp_v9.reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_esp_cbp_v9.reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_esp_cbp_v9.reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Ticker Message: A MP can subscribe to TradeTicker messages by setting SubscribeToTicker=0
-- in the SubscriptionRequest message

currenex_currenexforex_esp_cbp_v9.trade_ticker_message = {}

-- Size: Trade Ticker Message
currenex_currenexforex_esp_cbp_v9.trade_ticker_message.size =
  currenex_currenexforex_esp_cbp_v9.instrument_index.size + 
  currenex_currenexforex_esp_cbp_v9.rate.size + 
  currenex_currenexforex_esp_cbp_v9.ticker_type.size + 
  currenex_currenexforex_esp_cbp_v9.transact_time.size

-- Display: Trade Ticker Message
currenex_currenexforex_esp_cbp_v9.trade_ticker_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Ticker Message
currenex_currenexforex_esp_cbp_v9.trade_ticker_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Index: Short
  index, instrument_index = currenex_currenexforex_esp_cbp_v9.instrument_index.dissect(buffer, index, packet, parent)

  -- Rate: Rate
  index, rate = currenex_currenexforex_esp_cbp_v9.rate.dissect(buffer, index, packet, parent)

  -- Ticker Type: Alpha
  index, ticker_type = currenex_currenexforex_esp_cbp_v9.ticker_type.dissect(buffer, index, packet, parent)

  -- Transact Time: Long
  index, transact_time = currenex_currenexforex_esp_cbp_v9.transact_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Ticker Message
currenex_currenexforex_esp_cbp_v9.trade_ticker_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.trade_ticker_message, buffer(offset, 0))
    local index = currenex_currenexforex_esp_cbp_v9.trade_ticker_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_esp_cbp_v9.trade_ticker_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_esp_cbp_v9.trade_ticker_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Cancel Message: Price Cancel

currenex_currenexforex_esp_cbp_v9.price_cancel_message = {}

-- Size: Price Cancel Message
currenex_currenexforex_esp_cbp_v9.price_cancel_message.size =
  currenex_currenexforex_esp_cbp_v9.instrument_index.size + 
  currenex_currenexforex_esp_cbp_v9.price_id.size

-- Display: Price Cancel Message
currenex_currenexforex_esp_cbp_v9.price_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Cancel Message
currenex_currenexforex_esp_cbp_v9.price_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Index: Short
  index, instrument_index = currenex_currenexforex_esp_cbp_v9.instrument_index.dissect(buffer, index, packet, parent)

  -- Price Id: Integer
  index, price_id = currenex_currenexforex_esp_cbp_v9.price_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Cancel Message
currenex_currenexforex_esp_cbp_v9.price_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.price_cancel_message, buffer(offset, 0))
    local index = currenex_currenexforex_esp_cbp_v9.price_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_esp_cbp_v9.price_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_esp_cbp_v9.price_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Message

currenex_currenexforex_esp_cbp_v9.price_message = {}

-- Size: Price Message
currenex_currenexforex_esp_cbp_v9.price_message.size =
  currenex_currenexforex_esp_cbp_v9.instrument_index.size + 
  currenex_currenexforex_esp_cbp_v9.price_id.size + 
  currenex_currenexforex_esp_cbp_v9.side.size + 
  currenex_currenexforex_esp_cbp_v9.max_amount.size + 
  currenex_currenexforex_esp_cbp_v9.min_amount.size + 
  currenex_currenexforex_esp_cbp_v9.price.size + 
  currenex_currenexforex_esp_cbp_v9.attributed.size + 
  currenex_currenexforex_esp_cbp_v9.price_provider.size

-- Display: Price Message
currenex_currenexforex_esp_cbp_v9.price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Message
currenex_currenexforex_esp_cbp_v9.price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Index: Short
  index, instrument_index = currenex_currenexforex_esp_cbp_v9.instrument_index.dissect(buffer, index, packet, parent)

  -- Price Id: Integer
  index, price_id = currenex_currenexforex_esp_cbp_v9.price_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = currenex_currenexforex_esp_cbp_v9.side.dissect(buffer, index, packet, parent)

  -- Max Amount: Amount
  index, max_amount = currenex_currenexforex_esp_cbp_v9.max_amount.dissect(buffer, index, packet, parent)

  -- Min Amount: Amount
  index, min_amount = currenex_currenexforex_esp_cbp_v9.min_amount.dissect(buffer, index, packet, parent)

  -- Price: Rate
  index, price = currenex_currenexforex_esp_cbp_v9.price.dissect(buffer, index, packet, parent)

  -- Attributed: Alpha
  index, attributed = currenex_currenexforex_esp_cbp_v9.attributed.dissect(buffer, index, packet, parent)

  -- Price Provider: Alpha
  index, price_provider = currenex_currenexforex_esp_cbp_v9.price_provider.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Message
currenex_currenexforex_esp_cbp_v9.price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.price_message, buffer(offset, 0))
    local index = currenex_currenexforex_esp_cbp_v9.price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_esp_cbp_v9.price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_esp_cbp_v9.price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Subscription Reply: Currenex responds to a SubscriptionRequest with a SubscriptionReply message

currenex_currenexforex_esp_cbp_v9.subscription_reply = {}

-- Size: Subscription Reply
currenex_currenexforex_esp_cbp_v9.subscription_reply.size =
  currenex_currenexforex_esp_cbp_v9.session_id.size + 
  currenex_currenexforex_esp_cbp_v9.instrument_index.size + 
  currenex_currenexforex_esp_cbp_v9.reply_type.size + 
  currenex_currenexforex_esp_cbp_v9.reject_reason.size

-- Display: Subscription Reply
currenex_currenexforex_esp_cbp_v9.subscription_reply.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Subscription Reply
currenex_currenexforex_esp_cbp_v9.subscription_reply.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_esp_cbp_v9.session_id.dissect(buffer, index, packet, parent)

  -- Instrument Index: Short
  index, instrument_index = currenex_currenexforex_esp_cbp_v9.instrument_index.dissect(buffer, index, packet, parent)

  -- Reply Type: Alpha
  index, reply_type = currenex_currenexforex_esp_cbp_v9.reply_type.dissect(buffer, index, packet, parent)

  -- Reject Reason: Alpha
  index, reject_reason = currenex_currenexforex_esp_cbp_v9.reject_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Subscription Reply
currenex_currenexforex_esp_cbp_v9.subscription_reply.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.subscription_reply, buffer(offset, 0))
    local index = currenex_currenexforex_esp_cbp_v9.subscription_reply.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_esp_cbp_v9.subscription_reply.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_esp_cbp_v9.subscription_reply.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Subscription Request: Currenex will stream ESP messages to a MP once it receives a
-- SubscriptionRequest message for the pair

currenex_currenexforex_esp_cbp_v9.subscription_request = {}

-- Size: Subscription Request
currenex_currenexforex_esp_cbp_v9.subscription_request.size =
  currenex_currenexforex_esp_cbp_v9.session_id.size + 
  currenex_currenexforex_esp_cbp_v9.subscription_type.size + 
  currenex_currenexforex_esp_cbp_v9.instrument_index.size + 
  currenex_currenexforex_esp_cbp_v9.subscribe_to_ticker.size

-- Display: Subscription Request
currenex_currenexforex_esp_cbp_v9.subscription_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Subscription Request
currenex_currenexforex_esp_cbp_v9.subscription_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_esp_cbp_v9.session_id.dissect(buffer, index, packet, parent)

  -- Subscription Type: Alpha
  index, subscription_type = currenex_currenexforex_esp_cbp_v9.subscription_type.dissect(buffer, index, packet, parent)

  -- Instrument Index: Short
  index, instrument_index = currenex_currenexforex_esp_cbp_v9.instrument_index.dissect(buffer, index, packet, parent)

  -- Subscribe To Ticker: Alpha
  index, subscribe_to_ticker = currenex_currenexforex_esp_cbp_v9.subscribe_to_ticker.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Subscription Request
currenex_currenexforex_esp_cbp_v9.subscription_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.subscription_request, buffer(offset, 0))
    local index = currenex_currenexforex_esp_cbp_v9.subscription_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_esp_cbp_v9.subscription_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_esp_cbp_v9.subscription_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Info Ack: A MP should respond to each received InstrumentInfo message with an
-- InstrumentInfoAck message

currenex_currenexforex_esp_cbp_v9.instrument_info_ack = {}

-- Size: Instrument Info Ack
currenex_currenexforex_esp_cbp_v9.instrument_info_ack.size =
  currenex_currenexforex_esp_cbp_v9.session_id.size + 
  currenex_currenexforex_esp_cbp_v9.instrument_index.size

-- Display: Instrument Info Ack
currenex_currenexforex_esp_cbp_v9.instrument_info_ack.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Info Ack
currenex_currenexforex_esp_cbp_v9.instrument_info_ack.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_esp_cbp_v9.session_id.dissect(buffer, index, packet, parent)

  -- Instrument Index: Short
  index, instrument_index = currenex_currenexforex_esp_cbp_v9.instrument_index.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Info Ack
currenex_currenexforex_esp_cbp_v9.instrument_info_ack.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.instrument_info_ack, buffer(offset, 0))
    local index = currenex_currenexforex_esp_cbp_v9.instrument_info_ack.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_esp_cbp_v9.instrument_info_ack.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_esp_cbp_v9.instrument_info_ack.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Info: Included in the InstrumentInfo message is the InstrumentType, a free form
-- instrument definition, and the InstrumentIndex used to request quotes and manage price updates

currenex_currenexforex_esp_cbp_v9.instrument_info = {}

-- Size: Instrument Info
currenex_currenexforex_esp_cbp_v9.instrument_info.size =
  currenex_currenexforex_esp_cbp_v9.session_id.size + 
  currenex_currenexforex_esp_cbp_v9.instrument_index.size + 
  currenex_currenexforex_esp_cbp_v9.instrument_type.size + 
  currenex_currenexforex_esp_cbp_v9.instrument_id.size + 
  currenex_currenexforex_esp_cbp_v9.settlement_date.size

-- Display: Instrument Info
currenex_currenexforex_esp_cbp_v9.instrument_info.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Info
currenex_currenexforex_esp_cbp_v9.instrument_info.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_esp_cbp_v9.session_id.dissect(buffer, index, packet, parent)

  -- Instrument Index: Short
  index, instrument_index = currenex_currenexforex_esp_cbp_v9.instrument_index.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alpha
  index, instrument_type = currenex_currenexforex_esp_cbp_v9.instrument_type.dissect(buffer, index, packet, parent)

  -- Instrument Id: Alpha
  index, instrument_id = currenex_currenexforex_esp_cbp_v9.instrument_id.dissect(buffer, index, packet, parent)

  -- Settlement Date: Long
  index, settlement_date = currenex_currenexforex_esp_cbp_v9.settlement_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Info
currenex_currenexforex_esp_cbp_v9.instrument_info.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.instrument_info, buffer(offset, 0))
    local index = currenex_currenexforex_esp_cbp_v9.instrument_info.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_esp_cbp_v9.instrument_info.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_esp_cbp_v9.instrument_info.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Heartbeat: To ensure session integrity, Currenex sends a heartbeat message every fifteen seconds

currenex_currenexforex_esp_cbp_v9.heartbeat = {}

-- Size: Heartbeat
currenex_currenexforex_esp_cbp_v9.heartbeat.size =
  currenex_currenexforex_esp_cbp_v9.session_id.size

-- Display: Heartbeat
currenex_currenexforex_esp_cbp_v9.heartbeat.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat
currenex_currenexforex_esp_cbp_v9.heartbeat.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_esp_cbp_v9.session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat
currenex_currenexforex_esp_cbp_v9.heartbeat.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.heartbeat, buffer(offset, 0))
    local index = currenex_currenexforex_esp_cbp_v9.heartbeat.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_esp_cbp_v9.heartbeat.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_esp_cbp_v9.heartbeat.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout: Currenex or a MP can terminate a session by sending a Logout message

currenex_currenexforex_esp_cbp_v9.logout = {}

-- Size: Logout
currenex_currenexforex_esp_cbp_v9.logout.size =
  currenex_currenexforex_esp_cbp_v9.user_id.size + 
  currenex_currenexforex_esp_cbp_v9.session_id.size + 
  currenex_currenexforex_esp_cbp_v9.reason.size

-- Display: Logout
currenex_currenexforex_esp_cbp_v9.logout.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout
currenex_currenexforex_esp_cbp_v9.logout.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: Alpha
  index, user_id = currenex_currenexforex_esp_cbp_v9.user_id.dissect(buffer, index, packet, parent)

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_esp_cbp_v9.session_id.dissect(buffer, index, packet, parent)

  -- Reason: Alpha
  index, reason = currenex_currenexforex_esp_cbp_v9.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout
currenex_currenexforex_esp_cbp_v9.logout.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.logout, buffer(offset, 0))
    local index = currenex_currenexforex_esp_cbp_v9.logout.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_esp_cbp_v9.logout.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_esp_cbp_v9.logout.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logon: A MP initiates a session by submitting a Logon message to Currenex

currenex_currenexforex_esp_cbp_v9.logon = {}

-- Size: Logon
currenex_currenexforex_esp_cbp_v9.logon.size =
  currenex_currenexforex_esp_cbp_v9.user_id.size + 
  currenex_currenexforex_esp_cbp_v9.password.size + 
  currenex_currenexforex_esp_cbp_v9.session_id.size

-- Display: Logon
currenex_currenexforex_esp_cbp_v9.logon.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon
currenex_currenexforex_esp_cbp_v9.logon.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: Alpha
  index, user_id = currenex_currenexforex_esp_cbp_v9.user_id.dissect(buffer, index, packet, parent)

  -- Password: Alpha
  index, password = currenex_currenexforex_esp_cbp_v9.password.dissect(buffer, index, packet, parent)

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_esp_cbp_v9.session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon
currenex_currenexforex_esp_cbp_v9.logon.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.logon, buffer(offset, 0))
    local index = currenex_currenexforex_esp_cbp_v9.logon.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_esp_cbp_v9.logon.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_esp_cbp_v9.logon.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Body: Branch

currenex_currenexforex_esp_cbp_v9.message_body = {}

-- Dispatch: Message Body
currenex_currenexforex_esp_cbp_v9.message_body.dispatch = {
  ["A"] = currenex_currenexforex_esp_cbp_v9.logon.dissect,
  ["B"] = currenex_currenexforex_esp_cbp_v9.logout.dissect,
  ["C"] = currenex_currenexforex_esp_cbp_v9.heartbeat.dissect,
  ["D"] = currenex_currenexforex_esp_cbp_v9.instrument_info.dissect,
  ["E"] = currenex_currenexforex_esp_cbp_v9.instrument_info_ack.dissect,
  ["F"] = currenex_currenexforex_esp_cbp_v9.subscription_request.dissect,
  ["G"] = currenex_currenexforex_esp_cbp_v9.subscription_reply.dissect,
  ["H"] = currenex_currenexforex_esp_cbp_v9.price_message.dissect,
  ["I"] = currenex_currenexforex_esp_cbp_v9.price_cancel_message.dissect,
  ["J"] = currenex_currenexforex_esp_cbp_v9.trade_ticker_message.dissect,
  ["K"] = currenex_currenexforex_esp_cbp_v9.reject_message.dissect,
}

-- Dissect: Message Body
currenex_currenexforex_esp_cbp_v9.message_body.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = currenex_currenexforex_esp_cbp_v9.message_body.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Currenex Itch Market Data Message Header

currenex_currenexforex_esp_cbp_v9.message_header = {}

-- Size: Message Header
currenex_currenexforex_esp_cbp_v9.message_header.size =
  currenex_currenexforex_esp_cbp_v9.sequence_number.size + 
  currenex_currenexforex_esp_cbp_v9.timestamp.size + 
  currenex_currenexforex_esp_cbp_v9.message_type.size

-- Display: Message Header
currenex_currenexforex_esp_cbp_v9.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
currenex_currenexforex_esp_cbp_v9.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = currenex_currenexforex_esp_cbp_v9.sequence_number.dissect(buffer, index, packet, parent)

  -- Timestamp: 4 Byte Signed Fixed Width Integer
  index, timestamp = currenex_currenexforex_esp_cbp_v9.timestamp.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 11 values
  index, message_type = currenex_currenexforex_esp_cbp_v9.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
currenex_currenexforex_esp_cbp_v9.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.message_header, buffer(offset, 0))
    local index = currenex_currenexforex_esp_cbp_v9.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_esp_cbp_v9.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_esp_cbp_v9.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Itch Frame: One Currenex Itch record, from SOH through ETX

currenex_currenexforex_esp_cbp_v9.itch_frame = {}

-- Calculate size of: Itch Frame
currenex_currenexforex_esp_cbp_v9.itch_frame.size = function(buffer, offset)
  local index = 0

  index = index + currenex_currenexforex_esp_cbp_v9.itch_message_start.size

  index = index + currenex_currenexforex_esp_cbp_v9.message_header.size

  -- Calculate runtime size of Message Body field
  local message_body_offset = offset + index
  local message_body_type = buffer(message_body_offset - 1, 1):string()
  index = index + currenex_currenexforex_esp_cbp_v9.message_body.size(buffer, message_body_offset, message_body_type)

  index = index + currenex_currenexforex_esp_cbp_v9.itch_message_end.size

  return index
end

-- Display: Itch Frame
currenex_currenexforex_esp_cbp_v9.itch_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Itch Frame
currenex_currenexforex_esp_cbp_v9.itch_frame.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Itch Message Start: 1 Byte Unsigned Fixed Width Integer Static
  if show.delimiters then
    index, itch_message_start = currenex_currenexforex_esp_cbp_v9.itch_message_start.dissect(buffer, index, packet, parent)
  else
    index = index + currenex_currenexforex_esp_cbp_v9.itch_message_start.size
  end

  -- Message Header: Struct of 3 fields
  index, message_header = currenex_currenexforex_esp_cbp_v9.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Message Body: Runtime Type with 11 branches
  index = currenex_currenexforex_esp_cbp_v9.message_body.dissect(buffer, index, packet, parent, message_type)

  -- Itch Message End: 1 Byte Unsigned Fixed Width Integer
  if show.delimiters then
    index, itch_message_end = currenex_currenexforex_esp_cbp_v9.itch_message_end.dissect(buffer, index, packet, parent)
  else
    index = index + currenex_currenexforex_esp_cbp_v9.itch_message_end.size
  end

  return index
end

-- Dissect: Itch Frame
currenex_currenexforex_esp_cbp_v9.itch_frame.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9.fields.itch_frame, buffer(offset, 0))
    local index = currenex_currenexforex_esp_cbp_v9.itch_frame.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_esp_cbp_v9.itch_frame.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_esp_cbp_v9.itch_frame.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Currenex Itch Udp Packet

currenex_currenexforex_esp_cbp_v9.packet = {}

-- Verify required size of Udp packet
currenex_currenexforex_esp_cbp_v9.packet.requiredsize = function(buffer)
  return buffer:len() >= currenex_currenexforex_esp_cbp_v9.itch_message_start.size + currenex_currenexforex_esp_cbp_v9.message_header.size
end

-- Dissect Packet
currenex_currenexforex_esp_cbp_v9.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Itch Frame
  local end_of_payload = buffer:len()

  -- Itch Frame: Struct of 4 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, itch_frame = currenex_currenexforex_esp_cbp_v9.itch_frame.dissect(buffer, index, packet, parent)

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
function omi_currenex_currenexforex_esp_cbp_v9.init()
end

-- Dissector for Currenex CurrenexForex Esp Cbp 9
function omi_currenex_currenexforex_esp_cbp_v9.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_currenex_currenexforex_esp_cbp_v9.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_currenex_currenexforex_esp_cbp_v9, buffer(), omi_currenex_currenexforex_esp_cbp_v9.description, "("..buffer:len().." Bytes)")
  return currenex_currenexforex_esp_cbp_v9.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Itch Message Start Field
currenex_currenexforex_esp_cbp_v9.itch_message_start.verify = function(buffer)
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

-- Dissector Heuristic for Currenex CurrenexForex Esp Cbp 9 (Udp)
local function omi_currenex_currenexforex_esp_cbp_v9_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not currenex_currenexforex_esp_cbp_v9.packet.requiredsize(buffer) then return false end

  -- Verify Itch Message Start
  if not currenex_currenexforex_esp_cbp_v9.itch_message_start.verify(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_currenex_currenexforex_esp_cbp_v9
  omi_currenex_currenexforex_esp_cbp_v9.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Currenex CurrenexForex Esp Cbp 9
omi_currenex_currenexforex_esp_cbp_v9:register_heuristic("udp", omi_currenex_currenexforex_esp_cbp_v9_udp_heuristic)

-- Register Currenex CurrenexForex Esp Cbp 9 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_currenex_currenexforex_esp_cbp_v9)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Currenex
--   Version: 9
--   Date: Wednesday, March 24, 2021
--   Specification: ITCH-Spec.pdf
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
