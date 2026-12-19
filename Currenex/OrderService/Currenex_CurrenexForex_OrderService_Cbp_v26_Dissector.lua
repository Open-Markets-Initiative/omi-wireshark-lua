-----------------------------------------------------------------------
-- Currenex CurrenexForex OrderService Cbp v26 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Currenex
--   Version: 26
--   Publication: Saturday, April 6, 2024
--   Model: Currenex.CurrenexForex.OrderService.Cbp.v26
--   Specification: OUCH-Spec.pdf
--
-- Script:
--   Compiler: 2.0
--   License: GPL-2.0-or-later
--   Authors: Omi Developers
--
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify.
--
-- This dissector code is contributed to The Open Markets Initiative under
-- the license noted above.
--   https://openmarketsinitiative.com
--
-- Copyright (c) 2026 Scaled Sources LLC.
--   https://www.scaledsources.com
--
-----------------------------------------------------------------------

-- Currenex CurrenexForex OrderService Cbp 26 Protocol
local omi_currenex_currenexforex_orderservice_cbp_v26 = Proto("Omi.Currenex.CurrenexForex.OrderService.Cbp.v26", "Currenex CurrenexForex OrderService Cbp 26")

-- Protocol table
local currenex_currenexforex_orderservice_cbp_v26 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Currenex CurrenexForex OrderService Cbp 26 Fields
omi_currenex_currenexforex_orderservice_cbp_v26.fields.ack_status = ProtoField.new("Ack Status", "currenex.currenexforex.orderservice.cbp.v26.ackstatus", ftypes.STRING, nil, nil, nil, "New Order acknowledge type")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.aggressor_flag = ProtoField.new("Aggressor Flag", "currenex.currenexforex.orderservice.cbp.v26.aggressorflag", ftypes.STRING)
omi_currenex_currenexforex_orderservice_cbp_v26.fields.begin_seq_no = ProtoField.new("Begin Seq No", "currenex.currenexforex.orderservice.cbp.v26.beginseqno", ftypes.INT32, nil, nil, nil, "First sequence number to resend")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.cl_order_id = ProtoField.new("Cl Order Id", "currenex.currenexforex.orderservice.cbp.v26.clorderid", ftypes.INT32, nil, nil, nil, "Client order ID")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.error_code = ProtoField.new("Error Code", "currenex.currenexforex.orderservice.cbp.v26.errorcode", ftypes.INT16, nil, nil, nil, "Reject error code")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.etx = ProtoField.new("Etx", "currenex.currenexforex.orderservice.cbp.v26.etx", ftypes.UINT8, nil, nil, nil, "End of Currenex message")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.exec_broker = ProtoField.new("Exec Broker", "currenex.currenexforex.orderservice.cbp.v26.execbroker", ftypes.STRING, nil, nil, nil, "Broker code")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.exec_type = ProtoField.new("Exec Type", "currenex.currenexforex.orderservice.cbp.v26.exectype", ftypes.STRING, nil, nil, nil, "Execution Type")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.execution_id = ProtoField.new("Execution Id", "currenex.currenexforex.orderservice.cbp.v26.executionid", ftypes.STRING, nil, nil, nil, "Trade identifier")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.expire_type = ProtoField.new("Expire Type", "currenex.currenexforex.orderservice.cbp.v26.expiretype", ftypes.STRING)
omi_currenex_currenexforex_orderservice_cbp_v26.fields.fill_amt = ProtoField.new("Fill Amt", "currenex.currenexforex.orderservice.cbp.v26.fillamt", ftypes.DOUBLE, nil, nil, nil, "Filled amount")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.fill_rate = ProtoField.new("Fill Rate", "currenex.currenexforex.orderservice.cbp.v26.fillrate", ftypes.DOUBLE, nil, nil, nil, "Filled rate")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.instrument_id = ProtoField.new("Instrument Id", "currenex.currenexforex.orderservice.cbp.v26.instrumentid", ftypes.STRING, nil, nil, nil, "Instrument code string")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.instrument_index = ProtoField.new("Instrument Index", "currenex.currenexforex.orderservice.cbp.v26.instrumentindex", ftypes.INT16, nil, nil, nil, "Numeric instrument identifier")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.instrument_type = ProtoField.new("Instrument Type", "currenex.currenexforex.orderservice.cbp.v26.instrumenttype", ftypes.STRING)
omi_currenex_currenexforex_orderservice_cbp_v26.fields.leaves_amt = ProtoField.new("Leaves Amt", "currenex.currenexforex.orderservice.cbp.v26.leavesamt", ftypes.DOUBLE, nil, nil, nil, "Remaining amount")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.message_type = ProtoField.new("Message Type", "currenex.currenexforex.orderservice.cbp.v26.messagetype", ftypes.STRING, nil, nil, nil, "The type of message being sent")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.min_amt = ProtoField.new("Min Amt", "currenex.currenexforex.orderservice.cbp.v26.minamt", ftypes.DOUBLE, nil, nil, nil, "Minimum fill amount")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.new_cl_order_id = ProtoField.new("New Cl Order Id", "currenex.currenexforex.orderservice.cbp.v26.newclorderid", ftypes.INT32, nil, nil, nil, "Cancel request client order ID")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.new_seq_no = ProtoField.new("New Seq No", "currenex.currenexforex.orderservice.cbp.v26.newseqno", ftypes.INT32, nil, nil, nil, "Next expected message sequence number")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.order_amt = ProtoField.new("Order Amt", "currenex.currenexforex.orderservice.cbp.v26.orderamt", ftypes.DOUBLE, nil, nil, nil, "Order amount (scaled)")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.order_id = ProtoField.new("Order Id", "currenex.currenexforex.orderservice.cbp.v26.orderid", ftypes.INT64, nil, nil, nil, "Assigned server order ID")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.order_type = ProtoField.new("Order Type", "currenex.currenexforex.orderservice.cbp.v26.ordertype", ftypes.STRING)
omi_currenex_currenexforex_orderservice_cbp_v26.fields.orig_cl_order_id = ProtoField.new("Orig Cl Order Id", "currenex.currenexforex.orderservice.cbp.v26.origclorderid", ftypes.INT32, nil, nil, nil, "Original client order ID")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.password = ProtoField.new("Password", "currenex.currenexforex.orderservice.cbp.v26.password", ftypes.STRING, nil, nil, nil, "User password")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.prev_cl_order_id = ProtoField.new("Prev Cl Order Id", "currenex.currenexforex.orderservice.cbp.v26.prevclorderid", ftypes.INT32, nil, nil, nil, "Original client order ID")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.price = ProtoField.new("Price", "currenex.currenexforex.orderservice.cbp.v26.price", ftypes.DOUBLE, nil, nil, nil, "Limit price (scaled)")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.reason = ProtoField.new("Reason", "currenex.currenexforex.orderservice.cbp.v26.reason", ftypes.STRING, nil, nil, nil, "Logout reason code")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.reason_code = ProtoField.new("Reason Code", "currenex.currenexforex.orderservice.cbp.v26.reasoncode", ftypes.STRING)
omi_currenex_currenexforex_orderservice_cbp_v26.fields.sequence_number = ProtoField.new("Sequence Number", "currenex.currenexforex.orderservice.cbp.v26.sequencenumber", ftypes.UINT32, nil, nil, nil, "Directional session based sequence number")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.session_id = ProtoField.new("Session Id", "currenex.currenexforex.orderservice.cbp.v26.sessionid", ftypes.INT32, nil, nil, nil, "Unique session ID assigned by server")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.settle_date_utc = ProtoField.new("Settle Date", "currenex.currenexforex.orderservice.cbp.v26.settledate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Settlement timestamp ms")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.settle_date = ProtoField.new("Settle Date", "currenex.currenexforex.orderservice.cbp.v26.settledate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Settlement timestamp ms")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.settlement_date_utc = ProtoField.new("Settlement Date", "currenex.currenexforex.orderservice.cbp.v26.settlementdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Epoch ms settlement date")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.settlement_date = ProtoField.new("Settlement Date", "currenex.currenexforex.orderservice.cbp.v26.settlementdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Epoch ms settlement date")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.show_amt = ProtoField.new("Show Amt", "currenex.currenexforex.orderservice.cbp.v26.showamt", ftypes.DOUBLE, nil, nil, nil, "Displayed iceberg amount")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.side = ProtoField.new("Side", "currenex.currenexforex.orderservice.cbp.v26.side", ftypes.STRING, nil, nil, nil, "B=Buy,S=Sell")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.soh = ProtoField.new("Soh", "currenex.currenexforex.orderservice.cbp.v26.soh", ftypes.UINT8, nil, nil, nil, "Start of Currenex message")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.status = ProtoField.new("Status", "currenex.currenexforex.orderservice.cbp.v26.status", ftypes.STRING, nil, nil, nil, "P=Replaced,C=Cancelled,R=Rejected")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.timestamp = ProtoField.new("Timestamp", "currenex.currenexforex.orderservice.cbp.v26.timestamp", ftypes.UINT32, nil, nil, nil, "Time in milliseconds since midnight GMT")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.trade_date_utc = ProtoField.new("Trade Date", "currenex.currenexforex.orderservice.cbp.v26.tradedate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Trade date timestamp ms")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.trade_date = ProtoField.new("Trade Date", "currenex.currenexforex.orderservice.cbp.v26.tradedate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Trade date timestamp ms")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.trade_link_id = ProtoField.new("Trade Link Id", "currenex.currenexforex.orderservice.cbp.v26.tradelinkid", ftypes.INT32, nil, nil, nil, "Link between pending fill and trade")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.transact_time_utc = ProtoField.new("Transact Time", "currenex.currenexforex.orderservice.cbp.v26.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Transaction timestamp ms")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.transact_time = ProtoField.new("Transact Time", "currenex.currenexforex.orderservice.cbp.v26.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Transaction timestamp ms")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.type_ = ProtoField.new("Type", "currenex.currenexforex.orderservice.cbp.v26.type", ftypes.INT16)
omi_currenex_currenexforex_orderservice_cbp_v26.fields.user_id = ProtoField.new("User Id", "currenex.currenexforex.orderservice.cbp.v26.userid", ftypes.STRING, nil, nil, nil, "User session login id")

-- Currenex CurrenexForex OrderService Cbp 26 Framing
omi_currenex_currenexforex_orderservice_cbp_v26.fields.frame = ProtoField.new("Frame", "currenex.currenexforex.orderservice.cbp.v26.frame", ftypes.STRING, nil, nil, nil, "One Currenex message, framed Soh .. Etx")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.message_header = ProtoField.new("Message Header", "currenex.currenexforex.orderservice.cbp.v26.messageheader", ftypes.STRING, nil, nil, nil, "Currenex Market Data Message Header")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.packet = ProtoField.new("Packet", "currenex.currenexforex.orderservice.cbp.v26.packet", ftypes.STRING, nil, nil, nil, "Currenex Tcp session: a run of messages")

-- Currenex CurrenexForex OrderService 26 Application Messages
omi_currenex_currenexforex_orderservice_cbp_v26.fields.gap_fill = ProtoField.new("Gap Fill", "currenex.currenexforex.orderservice.cbp.v26.gapfill", ftypes.STRING, nil, nil, nil, "Skip non-resendable or unavailable messages")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.heartbeat = ProtoField.new("Heartbeat", "currenex.currenexforex.orderservice.cbp.v26.heartbeat", ftypes.STRING, nil, nil, nil, "Keep-alive ping sent every three seconds; client must respond")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.instrument_info = ProtoField.new("Instrument Info", "currenex.currenexforex.orderservice.cbp.v26.instrumentinfo", ftypes.STRING, nil, nil, nil, "Definition of a currency or metal instrument")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.instrument_info_request = ProtoField.new("Instrument Info Request", "currenex.currenexforex.orderservice.cbp.v26.instrumentinforequest", ftypes.STRING, nil, nil, nil, "Request list of supported instruments")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.logon = ProtoField.new("Logon", "currenex.currenexforex.orderservice.cbp.v26.logon", ftypes.STRING, nil, nil, nil, "Client initiates a session by submitting a Logon message")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.logout = ProtoField.new("Logout", "currenex.currenexforex.orderservice.cbp.v26.logout", ftypes.STRING, nil, nil, nil, "Terminate a session by sending a Logout message")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.new_order_ack = ProtoField.new("New Order Ack", "currenex.currenexforex.orderservice.cbp.v26.neworderack", ftypes.STRING, nil, nil, nil, "Acknowledge new order")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.new_order_request = ProtoField.new("New Order Request", "currenex.currenexforex.orderservice.cbp.v26.neworderrequest", ftypes.STRING, nil, nil, nil, "Submit a new order request")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.order_cancel_reject = ProtoField.new("Order Cancel Reject", "currenex.currenexforex.orderservice.cbp.v26.ordercancelreject", ftypes.STRING, nil, nil, nil, "Rejection of Order Cancel Request")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.order_cancel_request = ProtoField.new("Order Cancel Request", "currenex.currenexforex.orderservice.cbp.v26.ordercancelrequest", ftypes.STRING, nil, nil, nil, "Request cancellation of an order")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.order_canceled_or_expired = ProtoField.new("Order Canceled Or Expired", "currenex.currenexforex.orderservice.cbp.v26.ordercanceledorexpired", ftypes.STRING, nil, nil, nil, "Unsolicited cancellation/expiry notice")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.order_replace_or_cancel_ack = ProtoField.new("Order Replace Or Cancel Ack", "currenex.currenexforex.orderservice.cbp.v26.orderreplaceorcancelack", ftypes.STRING, nil, nil, nil, "Acknowledge replace/cancel")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.order_replace_or_cancel_request = ProtoField.new("Order Replace Or Cancel Request", "currenex.currenexforex.orderservice.cbp.v26.orderreplaceorcancelrequest", ftypes.STRING, nil, nil, nil, "Replace or cancel an order")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.pending_fill = ProtoField.new("Pending Fill", "currenex.currenexforex.orderservice.cbp.v26.pendingfill", ftypes.STRING, nil, nil, nil, "Notification of expected fill")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.pending_fill_cancel = ProtoField.new("Pending Fill Cancel", "currenex.currenexforex.orderservice.cbp.v26.pendingfillcancel", ftypes.STRING, nil, nil, nil, "Notification of pending fill cancellation")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.resend_request = ProtoField.new("Resend Request", "currenex.currenexforex.orderservice.cbp.v26.resendrequest", ftypes.STRING, nil, nil, nil, "Request retransmission of missed messages")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.trade = ProtoField.new("Trade", "currenex.currenexforex.orderservice.cbp.v26.trade", ftypes.STRING, nil, nil, nil, "Trade execution notification")
omi_currenex_currenexforex_orderservice_cbp_v26.fields.trade_pending = ProtoField.new("Trade Pending", "currenex.currenexforex.orderservice.cbp.v26.tradepending", ftypes.STRING, nil, nil, nil, "Trade notification linked to pending fill")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_currenex_currenexforex_orderservice_cbp_v26.experts.undecoded = ProtoExpert.new("currenex.currenexforex.orderservice.cbp.v26.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_currenex_currenexforex_orderservice_cbp_v26.experts.trailing_bytes = ProtoExpert.new("currenex.currenexforex.orderservice.cbp.v26.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Currenex CurrenexForex OrderService Cbp 26 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
currenex_currenexforex_orderservice_cbp_v26.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Currenex CurrenexForex OrderService Cbp 26 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true

-- Register Currenex CurrenexForex OrderService Cbp 26 Show Options
omi_currenex_currenexforex_orderservice_cbp_v26.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_currenex_currenexforex_orderservice_cbp_v26.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_currenex_currenexforex_orderservice_cbp_v26.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")

omi_currenex_currenexforex_orderservice_cbp_v26.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_currenex_currenexforex_orderservice_cbp_v26.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_currenex_currenexforex_orderservice_cbp_v26.prefs.show_application_messages then
    show.application_messages = omi_currenex_currenexforex_orderservice_cbp_v26.prefs.show_application_messages
  end
  if show.headers ~= omi_currenex_currenexforex_orderservice_cbp_v26.prefs.show_headers then
    show.headers = omi_currenex_currenexforex_orderservice_cbp_v26.prefs.show_headers
  end
  if show.structs ~= omi_currenex_currenexforex_orderservice_cbp_v26.prefs.show_structs then
    show.structs = omi_currenex_currenexforex_orderservice_cbp_v26.prefs.show_structs
  end
  if currenex_currenexforex_orderservice_cbp_v26.timestamp_format ~= omi_currenex_currenexforex_orderservice_cbp_v26.prefs.timestamp_format then
    currenex_currenexforex_orderservice_cbp_v26.timestamp_format = omi_currenex_currenexforex_orderservice_cbp_v26.prefs.timestamp_format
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
-- Currenex CurrenexForex OrderService Cbp 26 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Ack Status: New Order acknowledge type

currenex_currenexforex_orderservice_cbp_v26.ack_status = {}

-- Size: Ack Status
currenex_currenexforex_orderservice_cbp_v26.ack_status.size = 1

-- Display: Ack Status
currenex_currenexforex_orderservice_cbp_v26.ack_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ack Status: No Value"
  end

  if value == "R" then
    return "Ack Status: Rejected (R)"
  end
  if value == "C" then
    return "Ack Status: Confirmed (C)"
  end

  return "Ack Status: Unknown("..value..")"
end

-- Dissect: Ack Status
currenex_currenexforex_orderservice_cbp_v26.ack_status.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.ack_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_orderservice_cbp_v26.ack_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.ack_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Aggressor Flag

currenex_currenexforex_orderservice_cbp_v26.aggressor_flag = {}

-- Size: Aggressor Flag
currenex_currenexforex_orderservice_cbp_v26.aggressor_flag.size = 1

-- Display: Aggressor Flag
currenex_currenexforex_orderservice_cbp_v26.aggressor_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Aggressor Flag: No Value"
  end

  if value == "1" then
    return "Aggressor Flag: Aggressor (1)"
  end
  if value == "2" then
    return "Aggressor Flag: Not Aggressor (2)"
  end

  return "Aggressor Flag: Unknown("..value..")"
end

-- Dissect: Aggressor Flag
currenex_currenexforex_orderservice_cbp_v26.aggressor_flag.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.aggressor_flag.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_orderservice_cbp_v26.aggressor_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.aggressor_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Begin Seq No: First sequence number to resend

currenex_currenexforex_orderservice_cbp_v26.begin_seq_no = {}

-- Size: Begin Seq No
currenex_currenexforex_orderservice_cbp_v26.begin_seq_no.size = 4

-- Parse: Begin Seq No
currenex_currenexforex_orderservice_cbp_v26.begin_seq_no.parse = TvbRange.int

-- Display: Begin Seq No
currenex_currenexforex_orderservice_cbp_v26.begin_seq_no.display = function(value)
  return "Begin Seq No: "..value
end

-- Dissect: Begin Seq No
currenex_currenexforex_orderservice_cbp_v26.begin_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.begin_seq_no.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.begin_seq_no.parse(range)
  local display = currenex_currenexforex_orderservice_cbp_v26.begin_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.begin_seq_no, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cl Order Id: Client order ID

currenex_currenexforex_orderservice_cbp_v26.cl_order_id = {}

-- Size: Cl Order Id
currenex_currenexforex_orderservice_cbp_v26.cl_order_id.size = 4

-- Parse: Cl Order Id
currenex_currenexforex_orderservice_cbp_v26.cl_order_id.parse = TvbRange.int

-- Display: Cl Order Id
currenex_currenexforex_orderservice_cbp_v26.cl_order_id.display = function(value)
  return "Cl Order Id: "..value
end

-- Dissect: Cl Order Id
currenex_currenexforex_orderservice_cbp_v26.cl_order_id.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.cl_order_id.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.cl_order_id.parse(range)
  local display = currenex_currenexforex_orderservice_cbp_v26.cl_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.cl_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Error Code: Reject error code

currenex_currenexforex_orderservice_cbp_v26.error_code = {}

-- Size: Error Code
currenex_currenexforex_orderservice_cbp_v26.error_code.size = 2

-- Parse: Error Code
currenex_currenexforex_orderservice_cbp_v26.error_code.parse = TvbRange.int

-- Display: Error Code
currenex_currenexforex_orderservice_cbp_v26.error_code.display = function(value)
  return "Error Code: "..value
end

-- Dissect: Error Code
currenex_currenexforex_orderservice_cbp_v26.error_code.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.error_code.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.error_code.parse(range)
  local display = currenex_currenexforex_orderservice_cbp_v26.error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.error_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Etx: End of Currenex message

currenex_currenexforex_orderservice_cbp_v26.etx = {}

-- Size: Etx
currenex_currenexforex_orderservice_cbp_v26.etx.size = 1

-- Parse: Etx
currenex_currenexforex_orderservice_cbp_v26.etx.parse = TvbRange.uint

-- Display: Etx
currenex_currenexforex_orderservice_cbp_v26.etx.display = function(value)
  return "Etx: "..value
end

-- Dissect: Etx
currenex_currenexforex_orderservice_cbp_v26.etx.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.etx.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.etx.parse(range)
  local display = currenex_currenexforex_orderservice_cbp_v26.etx.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.etx, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Broker: Broker code

currenex_currenexforex_orderservice_cbp_v26.exec_broker = {}

-- Size: Exec Broker
currenex_currenexforex_orderservice_cbp_v26.exec_broker.size = 4

-- Display: Exec Broker
currenex_currenexforex_orderservice_cbp_v26.exec_broker.display = function(value)
  return "Exec Broker: "..value
end

-- Dissect: Exec Broker
currenex_currenexforex_orderservice_cbp_v26.exec_broker.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.exec_broker.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = currenex_currenexforex_orderservice_cbp_v26.exec_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.exec_broker, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Type: Execution Type

currenex_currenexforex_orderservice_cbp_v26.exec_type = {}

-- Size: Exec Type
currenex_currenexforex_orderservice_cbp_v26.exec_type.size = 1

-- Display: Exec Type
currenex_currenexforex_orderservice_cbp_v26.exec_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Exec Type: No Value"
  end

  if value == "1" then
    return "Exec Type: New Trade (1)"
  end

  return "Exec Type: Unknown("..value..")"
end

-- Dissect: Exec Type
currenex_currenexforex_orderservice_cbp_v26.exec_type.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.exec_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_orderservice_cbp_v26.exec_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.exec_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Execution Id: Trade identifier

currenex_currenexforex_orderservice_cbp_v26.execution_id = {}

-- Size: Execution Id
currenex_currenexforex_orderservice_cbp_v26.execution_id.size = 20

-- Display: Execution Id
currenex_currenexforex_orderservice_cbp_v26.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
currenex_currenexforex_orderservice_cbp_v26.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.execution_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = currenex_currenexforex_orderservice_cbp_v26.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.execution_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expire Type

currenex_currenexforex_orderservice_cbp_v26.expire_type = {}

-- Size: Expire Type
currenex_currenexforex_orderservice_cbp_v26.expire_type.size = 1

-- Display: Expire Type
currenex_currenexforex_orderservice_cbp_v26.expire_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Expire Type: No Value"
  end

  if value == "G" then
    return "Expire Type: Gtc (G)"
  end
  if value == "I" then
    return "Expire Type: Ioc (I)"
  end

  return "Expire Type: Unknown("..value..")"
end

-- Dissect: Expire Type
currenex_currenexforex_orderservice_cbp_v26.expire_type.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.expire_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_orderservice_cbp_v26.expire_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.expire_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Amt: Filled amount

currenex_currenexforex_orderservice_cbp_v26.fill_amt = {}

-- Size: Fill Amt
currenex_currenexforex_orderservice_cbp_v26.fill_amt.size = 8

-- Parse: Fill Amt
currenex_currenexforex_orderservice_cbp_v26.fill_amt.parse = TvbRange.int64

-- Display: Fill Amt
currenex_currenexforex_orderservice_cbp_v26.fill_amt.display = function(value)
  return "Fill Amt: "..value
end

-- Translate: Fill Amt
currenex_currenexforex_orderservice_cbp_v26.fill_amt.translate = function(raw)
  return raw:tonumber()/100
end

-- Dissect: Fill Amt
currenex_currenexforex_orderservice_cbp_v26.fill_amt.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.fill_amt.size
  local range = buffer(offset, length)
  local raw = currenex_currenexforex_orderservice_cbp_v26.fill_amt.parse(range)
  local value = currenex_currenexforex_orderservice_cbp_v26.fill_amt.translate(raw)
  local display = currenex_currenexforex_orderservice_cbp_v26.fill_amt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.fill_amt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Rate: Filled rate

currenex_currenexforex_orderservice_cbp_v26.fill_rate = {}

-- Size: Fill Rate
currenex_currenexforex_orderservice_cbp_v26.fill_rate.size = 4

-- Parse: Fill Rate
currenex_currenexforex_orderservice_cbp_v26.fill_rate.parse = TvbRange.int

-- Display: Fill Rate
currenex_currenexforex_orderservice_cbp_v26.fill_rate.display = function(value)
  return "Fill Rate: "..value
end

-- Translate: Fill Rate
currenex_currenexforex_orderservice_cbp_v26.fill_rate.translate = function(raw)
  return raw/100000
end

-- Dissect: Fill Rate
currenex_currenexforex_orderservice_cbp_v26.fill_rate.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.fill_rate.size
  local range = buffer(offset, length)
  local raw = currenex_currenexforex_orderservice_cbp_v26.fill_rate.parse(range)
  local value = currenex_currenexforex_orderservice_cbp_v26.fill_rate.translate(raw)
  local display = currenex_currenexforex_orderservice_cbp_v26.fill_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.fill_rate, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Id: Instrument code string

currenex_currenexforex_orderservice_cbp_v26.instrument_id = {}

-- Size: Instrument Id
currenex_currenexforex_orderservice_cbp_v26.instrument_id.size = 20

-- Display: Instrument Id
currenex_currenexforex_orderservice_cbp_v26.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
currenex_currenexforex_orderservice_cbp_v26.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.instrument_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = currenex_currenexforex_orderservice_cbp_v26.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.instrument_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Index: Numeric instrument identifier

currenex_currenexforex_orderservice_cbp_v26.instrument_index = {}

-- Size: Instrument Index
currenex_currenexforex_orderservice_cbp_v26.instrument_index.size = 2

-- Parse: Instrument Index
currenex_currenexforex_orderservice_cbp_v26.instrument_index.parse = TvbRange.int

-- Display: Instrument Index
currenex_currenexforex_orderservice_cbp_v26.instrument_index.display = function(value)
  return "Instrument Index: "..value
end

-- Dissect: Instrument Index
currenex_currenexforex_orderservice_cbp_v26.instrument_index.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.instrument_index.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.instrument_index.parse(range)
  local display = currenex_currenexforex_orderservice_cbp_v26.instrument_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.instrument_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Type

currenex_currenexforex_orderservice_cbp_v26.instrument_type = {}

-- Size: Instrument Type
currenex_currenexforex_orderservice_cbp_v26.instrument_type.size = 1

-- Display: Instrument Type
currenex_currenexforex_orderservice_cbp_v26.instrument_type.display = function(value)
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
currenex_currenexforex_orderservice_cbp_v26.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.instrument_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_orderservice_cbp_v26.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.instrument_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leaves Amt: Remaining amount

currenex_currenexforex_orderservice_cbp_v26.leaves_amt = {}

-- Size: Leaves Amt
currenex_currenexforex_orderservice_cbp_v26.leaves_amt.size = 8

-- Parse: Leaves Amt
currenex_currenexforex_orderservice_cbp_v26.leaves_amt.parse = TvbRange.int64

-- Display: Leaves Amt
currenex_currenexforex_orderservice_cbp_v26.leaves_amt.display = function(value)
  return "Leaves Amt: "..value
end

-- Translate: Leaves Amt
currenex_currenexforex_orderservice_cbp_v26.leaves_amt.translate = function(raw)
  return raw:tonumber()/100
end

-- Dissect: Leaves Amt
currenex_currenexforex_orderservice_cbp_v26.leaves_amt.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.leaves_amt.size
  local range = buffer(offset, length)
  local raw = currenex_currenexforex_orderservice_cbp_v26.leaves_amt.parse(range)
  local value = currenex_currenexforex_orderservice_cbp_v26.leaves_amt.translate(raw)
  local display = currenex_currenexforex_orderservice_cbp_v26.leaves_amt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.leaves_amt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: The type of message being sent

currenex_currenexforex_orderservice_cbp_v26.message_type = {}

-- Size: Message Type
currenex_currenexforex_orderservice_cbp_v26.message_type.size = 1

-- Parse: Message Type
currenex_currenexforex_orderservice_cbp_v26.message_type.parse = TvbRange.string

-- Display: Message Type
currenex_currenexforex_orderservice_cbp_v26.message_type.labels = {
  ["A"] = "Message Type: Logon (A)",
  ["B"] = "Message Type: Logout (B)",
  ["C"] = "Message Type: Heartbeat (C)",
  ["E"] = "Message Type: Instrument Info Request (E)",
  ["D"] = "Message Type: Instrument Info (D)",
  ["L"] = "Message Type: New Order Request (L)",
  ["M"] = "Message Type: New Order Ack (M)",
  ["N"] = "Message Type: Order Cancel Request (N)",
  ["O"] = "Message Type: Order Cancel Reject (O)",
  ["P"] = "Message Type: Order Replace Or Cancel Request (P)",
  ["Q"] = "Message Type: Order Replace Or Cancel Ack (Q)",
  ["R"] = "Message Type: Order Canceled Or Expired (R)",
  ["T"] = "Message Type: Trade (T)",
  ["U"] = "Message Type: Pending Fill (U)",
  ["V"] = "Message Type: Pending Fill Cancel (V)",
  ["t"] = "Message Type: Trade Pending (t)",
  ["2"] = "Message Type: Resend Request (2)",
  ["4"] = "Message Type: Gap Fill (4)",
}

currenex_currenexforex_orderservice_cbp_v26.message_type.display = function(value)
  return currenex_currenexforex_orderservice_cbp_v26.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
currenex_currenexforex_orderservice_cbp_v26.message_type.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.message_type.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.message_type.parse(range)
  local display = currenex_currenexforex_orderservice_cbp_v26.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Min Amt: Minimum fill amount

currenex_currenexforex_orderservice_cbp_v26.min_amt = {}

-- Size: Min Amt
currenex_currenexforex_orderservice_cbp_v26.min_amt.size = 8

-- Parse: Min Amt
currenex_currenexforex_orderservice_cbp_v26.min_amt.parse = TvbRange.int64

-- Display: Min Amt
currenex_currenexforex_orderservice_cbp_v26.min_amt.display = function(value)
  return "Min Amt: "..value
end

-- Translate: Min Amt
currenex_currenexforex_orderservice_cbp_v26.min_amt.translate = function(raw)
  return raw:tonumber()/100
end

-- Dissect: Min Amt
currenex_currenexforex_orderservice_cbp_v26.min_amt.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.min_amt.size
  local range = buffer(offset, length)
  local raw = currenex_currenexforex_orderservice_cbp_v26.min_amt.parse(range)
  local value = currenex_currenexforex_orderservice_cbp_v26.min_amt.translate(raw)
  local display = currenex_currenexforex_orderservice_cbp_v26.min_amt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.min_amt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Cl Order Id: Cancel request client order ID

currenex_currenexforex_orderservice_cbp_v26.new_cl_order_id = {}

-- Size: New Cl Order Id
currenex_currenexforex_orderservice_cbp_v26.new_cl_order_id.size = 4

-- Parse: New Cl Order Id
currenex_currenexforex_orderservice_cbp_v26.new_cl_order_id.parse = TvbRange.int

-- Display: New Cl Order Id
currenex_currenexforex_orderservice_cbp_v26.new_cl_order_id.display = function(value)
  return "New Cl Order Id: "..value
end

-- Dissect: New Cl Order Id
currenex_currenexforex_orderservice_cbp_v26.new_cl_order_id.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.new_cl_order_id.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.new_cl_order_id.parse(range)
  local display = currenex_currenexforex_orderservice_cbp_v26.new_cl_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.new_cl_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Seq No: Next expected message sequence number

currenex_currenexforex_orderservice_cbp_v26.new_seq_no = {}

-- Size: New Seq No
currenex_currenexforex_orderservice_cbp_v26.new_seq_no.size = 4

-- Parse: New Seq No
currenex_currenexforex_orderservice_cbp_v26.new_seq_no.parse = TvbRange.int

-- Display: New Seq No
currenex_currenexforex_orderservice_cbp_v26.new_seq_no.display = function(value)
  return "New Seq No: "..value
end

-- Dissect: New Seq No
currenex_currenexforex_orderservice_cbp_v26.new_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.new_seq_no.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.new_seq_no.parse(range)
  local display = currenex_currenexforex_orderservice_cbp_v26.new_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.new_seq_no, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Amt: Order amount (scaled)

currenex_currenexforex_orderservice_cbp_v26.order_amt = {}

-- Size: Order Amt
currenex_currenexforex_orderservice_cbp_v26.order_amt.size = 8

-- Parse: Order Amt
currenex_currenexforex_orderservice_cbp_v26.order_amt.parse = TvbRange.int64

-- Display: Order Amt
currenex_currenexforex_orderservice_cbp_v26.order_amt.display = function(value)
  return "Order Amt: "..value
end

-- Translate: Order Amt
currenex_currenexforex_orderservice_cbp_v26.order_amt.translate = function(raw)
  return raw:tonumber()/100
end

-- Dissect: Order Amt
currenex_currenexforex_orderservice_cbp_v26.order_amt.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.order_amt.size
  local range = buffer(offset, length)
  local raw = currenex_currenexforex_orderservice_cbp_v26.order_amt.parse(range)
  local value = currenex_currenexforex_orderservice_cbp_v26.order_amt.translate(raw)
  local display = currenex_currenexforex_orderservice_cbp_v26.order_amt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.order_amt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: Assigned server order ID

currenex_currenexforex_orderservice_cbp_v26.order_id = {}

-- Size: Order Id
currenex_currenexforex_orderservice_cbp_v26.order_id.size = 8

-- Parse: Order Id
currenex_currenexforex_orderservice_cbp_v26.order_id.parse = TvbRange.int64

-- Display: Order Id
currenex_currenexforex_orderservice_cbp_v26.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
currenex_currenexforex_orderservice_cbp_v26.order_id.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.order_id.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.order_id.parse(range)
  local display = currenex_currenexforex_orderservice_cbp_v26.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Type

currenex_currenexforex_orderservice_cbp_v26.order_type = {}

-- Size: Order Type
currenex_currenexforex_orderservice_cbp_v26.order_type.size = 1

-- Display: Order Type
currenex_currenexforex_orderservice_cbp_v26.order_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Order Type: No Value"
  end

  if value == "F" then
    return "Order Type: Limit (F)"
  end
  if value == "Z" then
    return "Order Type: Iceberg (Z)"
  end

  return "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
currenex_currenexforex_orderservice_cbp_v26.order_type.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.order_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_orderservice_cbp_v26.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.order_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orig Cl Order Id: Original client order ID

currenex_currenexforex_orderservice_cbp_v26.orig_cl_order_id = {}

-- Size: Orig Cl Order Id
currenex_currenexforex_orderservice_cbp_v26.orig_cl_order_id.size = 4

-- Parse: Orig Cl Order Id
currenex_currenexforex_orderservice_cbp_v26.orig_cl_order_id.parse = TvbRange.int

-- Display: Orig Cl Order Id
currenex_currenexforex_orderservice_cbp_v26.orig_cl_order_id.display = function(value)
  return "Orig Cl Order Id: "..value
end

-- Dissect: Orig Cl Order Id
currenex_currenexforex_orderservice_cbp_v26.orig_cl_order_id.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.orig_cl_order_id.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.orig_cl_order_id.parse(range)
  local display = currenex_currenexforex_orderservice_cbp_v26.orig_cl_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.orig_cl_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Password: User password

currenex_currenexforex_orderservice_cbp_v26.password = {}

-- Size: Password
currenex_currenexforex_orderservice_cbp_v26.password.size = 20

-- Display: Password
currenex_currenexforex_orderservice_cbp_v26.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
currenex_currenexforex_orderservice_cbp_v26.password.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = currenex_currenexforex_orderservice_cbp_v26.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.password, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Prev Cl Order Id: Original client order ID

currenex_currenexforex_orderservice_cbp_v26.prev_cl_order_id = {}

-- Size: Prev Cl Order Id
currenex_currenexforex_orderservice_cbp_v26.prev_cl_order_id.size = 4

-- Parse: Prev Cl Order Id
currenex_currenexforex_orderservice_cbp_v26.prev_cl_order_id.parse = TvbRange.int

-- Display: Prev Cl Order Id
currenex_currenexforex_orderservice_cbp_v26.prev_cl_order_id.display = function(value)
  return "Prev Cl Order Id: "..value
end

-- Dissect: Prev Cl Order Id
currenex_currenexforex_orderservice_cbp_v26.prev_cl_order_id.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.prev_cl_order_id.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.prev_cl_order_id.parse(range)
  local display = currenex_currenexforex_orderservice_cbp_v26.prev_cl_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.prev_cl_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Limit price (scaled)

currenex_currenexforex_orderservice_cbp_v26.price = {}

-- Size: Price
currenex_currenexforex_orderservice_cbp_v26.price.size = 4

-- Parse: Price
currenex_currenexforex_orderservice_cbp_v26.price.parse = TvbRange.int

-- Display: Price
currenex_currenexforex_orderservice_cbp_v26.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
currenex_currenexforex_orderservice_cbp_v26.price.translate = function(raw)
  return raw/100000
end

-- Dissect: Price
currenex_currenexforex_orderservice_cbp_v26.price.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.price.size
  local range = buffer(offset, length)
  local raw = currenex_currenexforex_orderservice_cbp_v26.price.parse(range)
  local value = currenex_currenexforex_orderservice_cbp_v26.price.translate(raw)
  local display = currenex_currenexforex_orderservice_cbp_v26.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reason: Logout reason code

currenex_currenexforex_orderservice_cbp_v26.reason = {}

-- Size: Reason
currenex_currenexforex_orderservice_cbp_v26.reason.size = 3

-- Display: Reason
currenex_currenexforex_orderservice_cbp_v26.reason.display = function(value)
  return "Reason: "..value
end

-- Dissect: Reason
currenex_currenexforex_orderservice_cbp_v26.reason.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = currenex_currenexforex_orderservice_cbp_v26.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reason Code

currenex_currenexforex_orderservice_cbp_v26.reason_code = {}

-- Size: Reason Code
currenex_currenexforex_orderservice_cbp_v26.reason_code.size = 1

-- Display: Reason Code
currenex_currenexforex_orderservice_cbp_v26.reason_code.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Reason Code: No Value"
  end

  if value == "1" then
    return "Reason Code: Not Resendable (1)"
  end
  if value == "2" then
    return "Reason Code: Not Available (2)"
  end

  return "Reason Code: Unknown("..value..")"
end

-- Dissect: Reason Code
currenex_currenexforex_orderservice_cbp_v26.reason_code.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.reason_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_orderservice_cbp_v26.reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.reason_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: Directional session based sequence number

currenex_currenexforex_orderservice_cbp_v26.sequence_number = {}

-- Size: Sequence Number
currenex_currenexforex_orderservice_cbp_v26.sequence_number.size = 4

-- Parse: Sequence Number
currenex_currenexforex_orderservice_cbp_v26.sequence_number.parse = TvbRange.uint

-- Display: Sequence Number
currenex_currenexforex_orderservice_cbp_v26.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
currenex_currenexforex_orderservice_cbp_v26.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.sequence_number.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.sequence_number.parse(range)
  local display = currenex_currenexforex_orderservice_cbp_v26.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Id: Unique session ID assigned by server

currenex_currenexforex_orderservice_cbp_v26.session_id = {}

-- Size: Session Id
currenex_currenexforex_orderservice_cbp_v26.session_id.size = 4

-- Parse: Session Id
currenex_currenexforex_orderservice_cbp_v26.session_id.parse = TvbRange.int

-- Display: Session Id
currenex_currenexforex_orderservice_cbp_v26.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
currenex_currenexforex_orderservice_cbp_v26.session_id.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.session_id.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.session_id.parse(range)
  local display = currenex_currenexforex_orderservice_cbp_v26.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settle Date: Settlement timestamp ms

currenex_currenexforex_orderservice_cbp_v26.settle_date = {}

-- Size: Settle Date
currenex_currenexforex_orderservice_cbp_v26.settle_date.size = 8

-- Parse: Settle Date
currenex_currenexforex_orderservice_cbp_v26.settle_date.parse = TvbRange.int64

-- Dissect: Settle Date
currenex_currenexforex_orderservice_cbp_v26.settle_date.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.settle_date.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.settle_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_currenex_currenexforex_orderservice_cbp_v26.fields.settle_date
  if currenex_currenexforex_orderservice_cbp_v26.timestamp_format == 3 then field = omi_currenex_currenexforex_orderservice_cbp_v26.fields.settle_date_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Date: Epoch ms settlement date

currenex_currenexforex_orderservice_cbp_v26.settlement_date = {}

-- Size: Settlement Date
currenex_currenexforex_orderservice_cbp_v26.settlement_date.size = 8

-- Parse: Settlement Date
currenex_currenexforex_orderservice_cbp_v26.settlement_date.parse = TvbRange.int64

-- Dissect: Settlement Date
currenex_currenexforex_orderservice_cbp_v26.settlement_date.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.settlement_date.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.settlement_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_currenex_currenexforex_orderservice_cbp_v26.fields.settlement_date
  if currenex_currenexforex_orderservice_cbp_v26.timestamp_format == 3 then field = omi_currenex_currenexforex_orderservice_cbp_v26.fields.settlement_date_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Show Amt: Displayed iceberg amount

currenex_currenexforex_orderservice_cbp_v26.show_amt = {}

-- Size: Show Amt
currenex_currenexforex_orderservice_cbp_v26.show_amt.size = 8

-- Parse: Show Amt
currenex_currenexforex_orderservice_cbp_v26.show_amt.parse = TvbRange.int64

-- Display: Show Amt
currenex_currenexforex_orderservice_cbp_v26.show_amt.display = function(value)
  return "Show Amt: "..value
end

-- Translate: Show Amt
currenex_currenexforex_orderservice_cbp_v26.show_amt.translate = function(raw)
  return raw:tonumber()/100
end

-- Dissect: Show Amt
currenex_currenexforex_orderservice_cbp_v26.show_amt.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.show_amt.size
  local range = buffer(offset, length)
  local raw = currenex_currenexforex_orderservice_cbp_v26.show_amt.parse(range)
  local value = currenex_currenexforex_orderservice_cbp_v26.show_amt.translate(raw)
  local display = currenex_currenexforex_orderservice_cbp_v26.show_amt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.show_amt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: B=Buy,S=Sell

currenex_currenexforex_orderservice_cbp_v26.side = {}

-- Size: Side
currenex_currenexforex_orderservice_cbp_v26.side.size = 1

-- Display: Side
currenex_currenexforex_orderservice_cbp_v26.side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Side: No Value"
  end

  if value == "B" then
    return "Side: Buy (B)"
  end
  if value == "S" then
    return "Side: Sell (S)"
  end

  return "Side: Unknown("..value..")"
end

-- Dissect: Side
currenex_currenexforex_orderservice_cbp_v26.side.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_orderservice_cbp_v26.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Soh: Start of Currenex message

currenex_currenexforex_orderservice_cbp_v26.soh = {}

-- Size: Soh
currenex_currenexforex_orderservice_cbp_v26.soh.size = 1

-- Parse: Soh
currenex_currenexforex_orderservice_cbp_v26.soh.parse = TvbRange.uint

-- Display: Soh
currenex_currenexforex_orderservice_cbp_v26.soh.display = function(value)
  if value == 1 then
    return "Soh: Soh (1)"
  end

  return "Soh: Unknown("..value..")"
end

-- Dissect: Soh
currenex_currenexforex_orderservice_cbp_v26.soh.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.soh.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.soh.parse(range)
  local display = currenex_currenexforex_orderservice_cbp_v26.soh.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.soh, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status: P=Replaced,C=Cancelled,R=Rejected

currenex_currenexforex_orderservice_cbp_v26.status = {}

-- Size: Status
currenex_currenexforex_orderservice_cbp_v26.status.size = 1

-- Display: Status
currenex_currenexforex_orderservice_cbp_v26.status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Status: No Value"
  end

  if value == "R" then
    return "Status: Rejected (R)"
  end
  if value == "P" then
    return "Status: Replaced (P)"
  end
  if value == "C" then
    return "Status: Cancelled (C)"
  end
  if value == "E" then
    return "Status: Expired (E)"
  end

  return "Status: Unknown("..value..")"
end

-- Dissect: Status
currenex_currenexforex_orderservice_cbp_v26.status.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = currenex_currenexforex_orderservice_cbp_v26.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp: Time in milliseconds since midnight GMT

currenex_currenexforex_orderservice_cbp_v26.timestamp = {}

-- Size: Timestamp
currenex_currenexforex_orderservice_cbp_v26.timestamp.size = 4

-- Parse: Timestamp
currenex_currenexforex_orderservice_cbp_v26.timestamp.parse = TvbRange.uint

-- Display: Timestamp
currenex_currenexforex_orderservice_cbp_v26.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if currenex_currenexforex_orderservice_cbp_v26.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(value / 1000)
  local milliseconds = value % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if currenex_currenexforex_orderservice_cbp_v26.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = currenex_currenexforex_orderservice_cbp_v26.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Timestamp
currenex_currenexforex_orderservice_cbp_v26.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.timestamp.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.timestamp.parse(range)
  local display = currenex_currenexforex_orderservice_cbp_v26.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.timestamp, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Date: Trade date timestamp ms

currenex_currenexforex_orderservice_cbp_v26.trade_date = {}

-- Size: Trade Date
currenex_currenexforex_orderservice_cbp_v26.trade_date.size = 8

-- Parse: Trade Date
currenex_currenexforex_orderservice_cbp_v26.trade_date.parse = TvbRange.int64

-- Dissect: Trade Date
currenex_currenexforex_orderservice_cbp_v26.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.trade_date.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.trade_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_currenex_currenexforex_orderservice_cbp_v26.fields.trade_date
  if currenex_currenexforex_orderservice_cbp_v26.timestamp_format == 3 then field = omi_currenex_currenexforex_orderservice_cbp_v26.fields.trade_date_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Link Id: Link between pending fill and trade

currenex_currenexforex_orderservice_cbp_v26.trade_link_id = {}

-- Size: Trade Link Id
currenex_currenexforex_orderservice_cbp_v26.trade_link_id.size = 4

-- Parse: Trade Link Id
currenex_currenexforex_orderservice_cbp_v26.trade_link_id.parse = TvbRange.int

-- Display: Trade Link Id
currenex_currenexforex_orderservice_cbp_v26.trade_link_id.display = function(value)
  return "Trade Link Id: "..value
end

-- Dissect: Trade Link Id
currenex_currenexforex_orderservice_cbp_v26.trade_link_id.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.trade_link_id.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.trade_link_id.parse(range)
  local display = currenex_currenexforex_orderservice_cbp_v26.trade_link_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.trade_link_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transact Time: Transaction timestamp ms

currenex_currenexforex_orderservice_cbp_v26.transact_time = {}

-- Size: Transact Time
currenex_currenexforex_orderservice_cbp_v26.transact_time.size = 8

-- Parse: Transact Time
currenex_currenexforex_orderservice_cbp_v26.transact_time.parse = TvbRange.int64

-- Dissect: Transact Time
currenex_currenexforex_orderservice_cbp_v26.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.transact_time.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_currenex_currenexforex_orderservice_cbp_v26.fields.transact_time
  if currenex_currenexforex_orderservice_cbp_v26.timestamp_format == 3 then field = omi_currenex_currenexforex_orderservice_cbp_v26.fields.transact_time_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Type

currenex_currenexforex_orderservice_cbp_v26.type_ = {}

-- Size: Type
currenex_currenexforex_orderservice_cbp_v26.type_.size = 2

-- Parse: Type
currenex_currenexforex_orderservice_cbp_v26.type_.parse = TvbRange.int

-- Display: Type
currenex_currenexforex_orderservice_cbp_v26.type_.labels = {
  [0] = "Type: User (0)",
  [1] = "Type: System (1)",
  [2] = "Type: Below Min (2)",
}

currenex_currenexforex_orderservice_cbp_v26.type_.display = function(value)
  return currenex_currenexforex_orderservice_cbp_v26.type_.labels[value] or "Type: Unknown("..value..")"
end

-- Dissect: Type
currenex_currenexforex_orderservice_cbp_v26.type_.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.type_.size
  local range = buffer(offset, length)
  local value = currenex_currenexforex_orderservice_cbp_v26.type_.parse(range)
  local display = currenex_currenexforex_orderservice_cbp_v26.type_.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.type_, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- User Id: User session login id

currenex_currenexforex_orderservice_cbp_v26.user_id = {}

-- Size: User Id
currenex_currenexforex_orderservice_cbp_v26.user_id.size = 20

-- Display: User Id
currenex_currenexforex_orderservice_cbp_v26.user_id.display = function(value)
  return "User Id: "..value
end

-- Dissect: User Id
currenex_currenexforex_orderservice_cbp_v26.user_id.dissect = function(buffer, offset, packet, parent)
  local length = currenex_currenexforex_orderservice_cbp_v26.user_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = currenex_currenexforex_orderservice_cbp_v26.user_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.user_id, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Currenex CurrenexForex OrderService Cbp 26
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Gap Fill: Skip non-resendable or unavailable messages

currenex_currenexforex_orderservice_cbp_v26.gap_fill = {}

-- Size: Gap Fill
currenex_currenexforex_orderservice_cbp_v26.gap_fill.size =
  currenex_currenexforex_orderservice_cbp_v26.new_seq_no.size + 
  currenex_currenexforex_orderservice_cbp_v26.reason_code.size

-- Display: Gap Fill
currenex_currenexforex_orderservice_cbp_v26.gap_fill.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Gap Fill
currenex_currenexforex_orderservice_cbp_v26.gap_fill.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- New Seq No: Integer
  index, new_seq_no = currenex_currenexforex_orderservice_cbp_v26.new_seq_no.dissect(buffer, index, packet, parent)

  -- Reason Code: Alpha
  index, reason_code = currenex_currenexforex_orderservice_cbp_v26.reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Gap Fill
currenex_currenexforex_orderservice_cbp_v26.gap_fill.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.gap_fill, buffer(offset, 0))
    local index = currenex_currenexforex_orderservice_cbp_v26.gap_fill.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_orderservice_cbp_v26.gap_fill.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_orderservice_cbp_v26.gap_fill.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Resend Request: Request retransmission of missed messages

currenex_currenexforex_orderservice_cbp_v26.resend_request = {}

-- Size: Resend Request
currenex_currenexforex_orderservice_cbp_v26.resend_request.size =
  currenex_currenexforex_orderservice_cbp_v26.begin_seq_no.size

-- Display: Resend Request
currenex_currenexforex_orderservice_cbp_v26.resend_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Resend Request
currenex_currenexforex_orderservice_cbp_v26.resend_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq No: Integer
  index, begin_seq_no = currenex_currenexforex_orderservice_cbp_v26.begin_seq_no.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Resend Request
currenex_currenexforex_orderservice_cbp_v26.resend_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.resend_request, buffer(offset, 0))
    local index = currenex_currenexforex_orderservice_cbp_v26.resend_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_orderservice_cbp_v26.resend_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_orderservice_cbp_v26.resend_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Pending: Trade notification linked to pending fill

currenex_currenexforex_orderservice_cbp_v26.trade_pending = {}

-- Size: Trade Pending
currenex_currenexforex_orderservice_cbp_v26.trade_pending.size =
  currenex_currenexforex_orderservice_cbp_v26.exec_type.size + 
  currenex_currenexforex_orderservice_cbp_v26.settle_date.size + 
  currenex_currenexforex_orderservice_cbp_v26.trade_date.size + 
  currenex_currenexforex_orderservice_cbp_v26.transact_time.size + 
  currenex_currenexforex_orderservice_cbp_v26.leaves_amt.size + 
  currenex_currenexforex_orderservice_cbp_v26.aggressor_flag.size

-- Display: Trade Pending
currenex_currenexforex_orderservice_cbp_v26.trade_pending.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Pending
currenex_currenexforex_orderservice_cbp_v26.trade_pending.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Exec Type: Alpha
  index, exec_type = currenex_currenexforex_orderservice_cbp_v26.exec_type.dissect(buffer, index, packet, parent)

  -- Settle Date: Long
  index, settle_date = currenex_currenexforex_orderservice_cbp_v26.settle_date.dissect(buffer, index, packet, parent)

  -- Trade Date: Long
  index, trade_date = currenex_currenexforex_orderservice_cbp_v26.trade_date.dissect(buffer, index, packet, parent)

  -- Transact Time: Long
  index, transact_time = currenex_currenexforex_orderservice_cbp_v26.transact_time.dissect(buffer, index, packet, parent)

  -- Leaves Amt: Long
  index, leaves_amt = currenex_currenexforex_orderservice_cbp_v26.leaves_amt.dissect(buffer, index, packet, parent)

  -- Aggressor Flag: Alpha
  index, aggressor_flag = currenex_currenexforex_orderservice_cbp_v26.aggressor_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Pending
currenex_currenexforex_orderservice_cbp_v26.trade_pending.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.trade_pending, buffer(offset, 0))
    local index = currenex_currenexforex_orderservice_cbp_v26.trade_pending.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_orderservice_cbp_v26.trade_pending.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_orderservice_cbp_v26.trade_pending.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Pending Fill Cancel: Notification of pending fill cancellation

currenex_currenexforex_orderservice_cbp_v26.pending_fill_cancel = {}

-- Size: Pending Fill Cancel
currenex_currenexforex_orderservice_cbp_v26.pending_fill_cancel.size =
  currenex_currenexforex_orderservice_cbp_v26.cl_order_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.order_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.trade_link_id.size

-- Display: Pending Fill Cancel
currenex_currenexforex_orderservice_cbp_v26.pending_fill_cancel.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Pending Fill Cancel
currenex_currenexforex_orderservice_cbp_v26.pending_fill_cancel.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Order Id: Integer
  index, cl_order_id = currenex_currenexforex_orderservice_cbp_v26.cl_order_id.dissect(buffer, index, packet, parent)

  -- Order Id: Long
  index, order_id = currenex_currenexforex_orderservice_cbp_v26.order_id.dissect(buffer, index, packet, parent)

  -- Trade Link Id: Integer
  index, trade_link_id = currenex_currenexforex_orderservice_cbp_v26.trade_link_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Pending Fill Cancel
currenex_currenexforex_orderservice_cbp_v26.pending_fill_cancel.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.pending_fill_cancel, buffer(offset, 0))
    local index = currenex_currenexforex_orderservice_cbp_v26.pending_fill_cancel.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_orderservice_cbp_v26.pending_fill_cancel.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_orderservice_cbp_v26.pending_fill_cancel.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Pending Fill: Notification of expected fill

currenex_currenexforex_orderservice_cbp_v26.pending_fill = {}

-- Size: Pending Fill
currenex_currenexforex_orderservice_cbp_v26.pending_fill.size =
  currenex_currenexforex_orderservice_cbp_v26.cl_order_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.order_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.trade_link_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.fill_amt.size + 
  currenex_currenexforex_orderservice_cbp_v26.fill_rate.size + 
  currenex_currenexforex_orderservice_cbp_v26.aggressor_flag.size + 
  currenex_currenexforex_orderservice_cbp_v26.exec_broker.size

-- Display: Pending Fill
currenex_currenexforex_orderservice_cbp_v26.pending_fill.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Pending Fill
currenex_currenexforex_orderservice_cbp_v26.pending_fill.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Order Id: Integer
  index, cl_order_id = currenex_currenexforex_orderservice_cbp_v26.cl_order_id.dissect(buffer, index, packet, parent)

  -- Order Id: Long
  index, order_id = currenex_currenexforex_orderservice_cbp_v26.order_id.dissect(buffer, index, packet, parent)

  -- Trade Link Id: Integer
  index, trade_link_id = currenex_currenexforex_orderservice_cbp_v26.trade_link_id.dissect(buffer, index, packet, parent)

  -- Fill Amt: Long
  index, fill_amt = currenex_currenexforex_orderservice_cbp_v26.fill_amt.dissect(buffer, index, packet, parent)

  -- Fill Rate: Integer
  index, fill_rate = currenex_currenexforex_orderservice_cbp_v26.fill_rate.dissect(buffer, index, packet, parent)

  -- Aggressor Flag: Alpha
  index, aggressor_flag = currenex_currenexforex_orderservice_cbp_v26.aggressor_flag.dissect(buffer, index, packet, parent)

  -- Exec Broker: Alpha
  index, exec_broker = currenex_currenexforex_orderservice_cbp_v26.exec_broker.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Pending Fill
currenex_currenexforex_orderservice_cbp_v26.pending_fill.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.pending_fill, buffer(offset, 0))
    local index = currenex_currenexforex_orderservice_cbp_v26.pending_fill.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_orderservice_cbp_v26.pending_fill.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_orderservice_cbp_v26.pending_fill.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade: Trade execution notification

currenex_currenexforex_orderservice_cbp_v26.trade = {}

-- Size: Trade
currenex_currenexforex_orderservice_cbp_v26.trade.size =
  currenex_currenexforex_orderservice_cbp_v26.cl_order_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.order_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.instrument_index.size + 
  currenex_currenexforex_orderservice_cbp_v26.side.size + 
  currenex_currenexforex_orderservice_cbp_v26.fill_amt.size + 
  currenex_currenexforex_orderservice_cbp_v26.fill_rate.size + 
  currenex_currenexforex_orderservice_cbp_v26.exec_broker.size + 
  currenex_currenexforex_orderservice_cbp_v26.execution_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.exec_type.size + 
  currenex_currenexforex_orderservice_cbp_v26.settle_date.size + 
  currenex_currenexforex_orderservice_cbp_v26.trade_date.size + 
  currenex_currenexforex_orderservice_cbp_v26.transact_time.size + 
  currenex_currenexforex_orderservice_cbp_v26.leaves_amt.size + 
  currenex_currenexforex_orderservice_cbp_v26.aggressor_flag.size

-- Display: Trade
currenex_currenexforex_orderservice_cbp_v26.trade.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade
currenex_currenexforex_orderservice_cbp_v26.trade.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Order Id: Integer
  index, cl_order_id = currenex_currenexforex_orderservice_cbp_v26.cl_order_id.dissect(buffer, index, packet, parent)

  -- Order Id: Long
  index, order_id = currenex_currenexforex_orderservice_cbp_v26.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Index: Short
  index, instrument_index = currenex_currenexforex_orderservice_cbp_v26.instrument_index.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = currenex_currenexforex_orderservice_cbp_v26.side.dissect(buffer, index, packet, parent)

  -- Fill Amt: Long
  index, fill_amt = currenex_currenexforex_orderservice_cbp_v26.fill_amt.dissect(buffer, index, packet, parent)

  -- Fill Rate: Integer
  index, fill_rate = currenex_currenexforex_orderservice_cbp_v26.fill_rate.dissect(buffer, index, packet, parent)

  -- Exec Broker: Alpha
  index, exec_broker = currenex_currenexforex_orderservice_cbp_v26.exec_broker.dissect(buffer, index, packet, parent)

  -- Execution Id: Alpha
  index, execution_id = currenex_currenexforex_orderservice_cbp_v26.execution_id.dissect(buffer, index, packet, parent)

  -- Exec Type: Alpha
  index, exec_type = currenex_currenexforex_orderservice_cbp_v26.exec_type.dissect(buffer, index, packet, parent)

  -- Settle Date: Long
  index, settle_date = currenex_currenexforex_orderservice_cbp_v26.settle_date.dissect(buffer, index, packet, parent)

  -- Trade Date: Long
  index, trade_date = currenex_currenexforex_orderservice_cbp_v26.trade_date.dissect(buffer, index, packet, parent)

  -- Transact Time: Long
  index, transact_time = currenex_currenexforex_orderservice_cbp_v26.transact_time.dissect(buffer, index, packet, parent)

  -- Leaves Amt: Long
  index, leaves_amt = currenex_currenexforex_orderservice_cbp_v26.leaves_amt.dissect(buffer, index, packet, parent)

  -- Aggressor Flag: Alpha
  index, aggressor_flag = currenex_currenexforex_orderservice_cbp_v26.aggressor_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade
currenex_currenexforex_orderservice_cbp_v26.trade.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.trade, buffer(offset, 0))
    local index = currenex_currenexforex_orderservice_cbp_v26.trade.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_orderservice_cbp_v26.trade.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_orderservice_cbp_v26.trade.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Canceled Or Expired: Unsolicited cancellation/expiry notice

currenex_currenexforex_orderservice_cbp_v26.order_canceled_or_expired = {}

-- Size: Order Canceled Or Expired
currenex_currenexforex_orderservice_cbp_v26.order_canceled_or_expired.size =
  currenex_currenexforex_orderservice_cbp_v26.cl_order_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.order_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.status.size + 
  currenex_currenexforex_orderservice_cbp_v26.type_.size

-- Display: Order Canceled Or Expired
currenex_currenexforex_orderservice_cbp_v26.order_canceled_or_expired.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Canceled Or Expired
currenex_currenexforex_orderservice_cbp_v26.order_canceled_or_expired.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Order Id: Integer
  index, cl_order_id = currenex_currenexforex_orderservice_cbp_v26.cl_order_id.dissect(buffer, index, packet, parent)

  -- Order Id: Long
  index, order_id = currenex_currenexforex_orderservice_cbp_v26.order_id.dissect(buffer, index, packet, parent)

  -- Status: Alpha
  index, status = currenex_currenexforex_orderservice_cbp_v26.status.dissect(buffer, index, packet, parent)

  -- Type: Short
  index, type_ = currenex_currenexforex_orderservice_cbp_v26.type_.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Canceled Or Expired
currenex_currenexforex_orderservice_cbp_v26.order_canceled_or_expired.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.order_canceled_or_expired, buffer(offset, 0))
    local index = currenex_currenexforex_orderservice_cbp_v26.order_canceled_or_expired.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_orderservice_cbp_v26.order_canceled_or_expired.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_orderservice_cbp_v26.order_canceled_or_expired.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Replace Or Cancel Ack: Acknowledge replace/cancel

currenex_currenexforex_orderservice_cbp_v26.order_replace_or_cancel_ack = {}

-- Size: Order Replace Or Cancel Ack
currenex_currenexforex_orderservice_cbp_v26.order_replace_or_cancel_ack.size =
  currenex_currenexforex_orderservice_cbp_v26.new_cl_order_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.prev_cl_order_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.status.size + 
  currenex_currenexforex_orderservice_cbp_v26.error_code.size

-- Display: Order Replace Or Cancel Ack
currenex_currenexforex_orderservice_cbp_v26.order_replace_or_cancel_ack.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replace Or Cancel Ack
currenex_currenexforex_orderservice_cbp_v26.order_replace_or_cancel_ack.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- New Cl Order Id: Integer
  index, new_cl_order_id = currenex_currenexforex_orderservice_cbp_v26.new_cl_order_id.dissect(buffer, index, packet, parent)

  -- Prev Cl Order Id: Integer
  index, prev_cl_order_id = currenex_currenexforex_orderservice_cbp_v26.prev_cl_order_id.dissect(buffer, index, packet, parent)

  -- Status: Alpha
  index, status = currenex_currenexforex_orderservice_cbp_v26.status.dissect(buffer, index, packet, parent)

  -- Error Code: Short
  index, error_code = currenex_currenexforex_orderservice_cbp_v26.error_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replace Or Cancel Ack
currenex_currenexforex_orderservice_cbp_v26.order_replace_or_cancel_ack.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.order_replace_or_cancel_ack, buffer(offset, 0))
    local index = currenex_currenexforex_orderservice_cbp_v26.order_replace_or_cancel_ack.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_orderservice_cbp_v26.order_replace_or_cancel_ack.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_orderservice_cbp_v26.order_replace_or_cancel_ack.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Replace Or Cancel Request: Replace or cancel an order

currenex_currenexforex_orderservice_cbp_v26.order_replace_or_cancel_request = {}

-- Size: Order Replace Or Cancel Request
currenex_currenexforex_orderservice_cbp_v26.order_replace_or_cancel_request.size =
  currenex_currenexforex_orderservice_cbp_v26.new_cl_order_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.orig_cl_order_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.order_amt.size + 
  currenex_currenexforex_orderservice_cbp_v26.price.size + 
  currenex_currenexforex_orderservice_cbp_v26.instrument_index.size

-- Display: Order Replace Or Cancel Request
currenex_currenexforex_orderservice_cbp_v26.order_replace_or_cancel_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replace Or Cancel Request
currenex_currenexforex_orderservice_cbp_v26.order_replace_or_cancel_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- New Cl Order Id: Integer
  index, new_cl_order_id = currenex_currenexforex_orderservice_cbp_v26.new_cl_order_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Order Id: Integer
  index, orig_cl_order_id = currenex_currenexforex_orderservice_cbp_v26.orig_cl_order_id.dissect(buffer, index, packet, parent)

  -- Order Amt: Long
  index, order_amt = currenex_currenexforex_orderservice_cbp_v26.order_amt.dissect(buffer, index, packet, parent)

  -- Price: Rate
  index, price = currenex_currenexforex_orderservice_cbp_v26.price.dissect(buffer, index, packet, parent)

  -- Instrument Index: Short
  index, instrument_index = currenex_currenexforex_orderservice_cbp_v26.instrument_index.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replace Or Cancel Request
currenex_currenexforex_orderservice_cbp_v26.order_replace_or_cancel_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.order_replace_or_cancel_request, buffer(offset, 0))
    local index = currenex_currenexforex_orderservice_cbp_v26.order_replace_or_cancel_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_orderservice_cbp_v26.order_replace_or_cancel_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_orderservice_cbp_v26.order_replace_or_cancel_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Cancel Reject: Rejection of Order Cancel Request

currenex_currenexforex_orderservice_cbp_v26.order_cancel_reject = {}

-- Size: Order Cancel Reject
currenex_currenexforex_orderservice_cbp_v26.order_cancel_reject.size =
  currenex_currenexforex_orderservice_cbp_v26.new_cl_order_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.prev_cl_order_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.error_code.size

-- Display: Order Cancel Reject
currenex_currenexforex_orderservice_cbp_v26.order_cancel_reject.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Reject
currenex_currenexforex_orderservice_cbp_v26.order_cancel_reject.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- New Cl Order Id: Integer
  index, new_cl_order_id = currenex_currenexforex_orderservice_cbp_v26.new_cl_order_id.dissect(buffer, index, packet, parent)

  -- Prev Cl Order Id: Integer
  index, prev_cl_order_id = currenex_currenexforex_orderservice_cbp_v26.prev_cl_order_id.dissect(buffer, index, packet, parent)

  -- Error Code: Short
  index, error_code = currenex_currenexforex_orderservice_cbp_v26.error_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Reject
currenex_currenexforex_orderservice_cbp_v26.order_cancel_reject.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.order_cancel_reject, buffer(offset, 0))
    local index = currenex_currenexforex_orderservice_cbp_v26.order_cancel_reject.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_orderservice_cbp_v26.order_cancel_reject.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_orderservice_cbp_v26.order_cancel_reject.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Cancel Request: Request cancellation of an order

currenex_currenexforex_orderservice_cbp_v26.order_cancel_request = {}

-- Size: Order Cancel Request
currenex_currenexforex_orderservice_cbp_v26.order_cancel_request.size =
  currenex_currenexforex_orderservice_cbp_v26.new_cl_order_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.prev_cl_order_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.instrument_index.size

-- Display: Order Cancel Request
currenex_currenexforex_orderservice_cbp_v26.order_cancel_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Request
currenex_currenexforex_orderservice_cbp_v26.order_cancel_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- New Cl Order Id: Integer
  index, new_cl_order_id = currenex_currenexforex_orderservice_cbp_v26.new_cl_order_id.dissect(buffer, index, packet, parent)

  -- Prev Cl Order Id: Integer
  index, prev_cl_order_id = currenex_currenexforex_orderservice_cbp_v26.prev_cl_order_id.dissect(buffer, index, packet, parent)

  -- Instrument Index: Short
  index, instrument_index = currenex_currenexforex_orderservice_cbp_v26.instrument_index.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Request
currenex_currenexforex_orderservice_cbp_v26.order_cancel_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.order_cancel_request, buffer(offset, 0))
    local index = currenex_currenexforex_orderservice_cbp_v26.order_cancel_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_orderservice_cbp_v26.order_cancel_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_orderservice_cbp_v26.order_cancel_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Order Ack: Acknowledge new order

currenex_currenexforex_orderservice_cbp_v26.new_order_ack = {}

-- Size: New Order Ack
currenex_currenexforex_orderservice_cbp_v26.new_order_ack.size =
  currenex_currenexforex_orderservice_cbp_v26.cl_order_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.order_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.ack_status.size + 
  currenex_currenexforex_orderservice_cbp_v26.error_code.size

-- Display: New Order Ack
currenex_currenexforex_orderservice_cbp_v26.new_order_ack.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Ack
currenex_currenexforex_orderservice_cbp_v26.new_order_ack.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Order Id: Integer
  index, cl_order_id = currenex_currenexforex_orderservice_cbp_v26.cl_order_id.dissect(buffer, index, packet, parent)

  -- Order Id: Long
  index, order_id = currenex_currenexforex_orderservice_cbp_v26.order_id.dissect(buffer, index, packet, parent)

  -- Ack Status: Alpha
  index, ack_status = currenex_currenexforex_orderservice_cbp_v26.ack_status.dissect(buffer, index, packet, parent)

  -- Error Code: Short
  index, error_code = currenex_currenexforex_orderservice_cbp_v26.error_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Ack
currenex_currenexforex_orderservice_cbp_v26.new_order_ack.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.new_order_ack, buffer(offset, 0))
    local index = currenex_currenexforex_orderservice_cbp_v26.new_order_ack.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_orderservice_cbp_v26.new_order_ack.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_orderservice_cbp_v26.new_order_ack.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Order Request: Submit a new order request

currenex_currenexforex_orderservice_cbp_v26.new_order_request = {}

-- Size: New Order Request
currenex_currenexforex_orderservice_cbp_v26.new_order_request.size =
  currenex_currenexforex_orderservice_cbp_v26.cl_order_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.order_type.size + 
  currenex_currenexforex_orderservice_cbp_v26.instrument_index.size + 
  currenex_currenexforex_orderservice_cbp_v26.side.size + 
  currenex_currenexforex_orderservice_cbp_v26.order_amt.size + 
  currenex_currenexforex_orderservice_cbp_v26.min_amt.size + 
  currenex_currenexforex_orderservice_cbp_v26.price.size + 
  currenex_currenexforex_orderservice_cbp_v26.show_amt.size + 
  currenex_currenexforex_orderservice_cbp_v26.expire_type.size

-- Display: New Order Request
currenex_currenexforex_orderservice_cbp_v26.new_order_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Request
currenex_currenexforex_orderservice_cbp_v26.new_order_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Order Id: Integer
  index, cl_order_id = currenex_currenexforex_orderservice_cbp_v26.cl_order_id.dissect(buffer, index, packet, parent)

  -- Order Type: Alpha
  index, order_type = currenex_currenexforex_orderservice_cbp_v26.order_type.dissect(buffer, index, packet, parent)

  -- Instrument Index: Short
  index, instrument_index = currenex_currenexforex_orderservice_cbp_v26.instrument_index.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = currenex_currenexforex_orderservice_cbp_v26.side.dissect(buffer, index, packet, parent)

  -- Order Amt: Long
  index, order_amt = currenex_currenexforex_orderservice_cbp_v26.order_amt.dissect(buffer, index, packet, parent)

  -- Min Amt: Long
  index, min_amt = currenex_currenexforex_orderservice_cbp_v26.min_amt.dissect(buffer, index, packet, parent)

  -- Price: Rate
  index, price = currenex_currenexforex_orderservice_cbp_v26.price.dissect(buffer, index, packet, parent)

  -- Show Amt: Long
  index, show_amt = currenex_currenexforex_orderservice_cbp_v26.show_amt.dissect(buffer, index, packet, parent)

  -- Expire Type: Alpha
  index, expire_type = currenex_currenexforex_orderservice_cbp_v26.expire_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Request
currenex_currenexforex_orderservice_cbp_v26.new_order_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.new_order_request, buffer(offset, 0))
    local index = currenex_currenexforex_orderservice_cbp_v26.new_order_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_orderservice_cbp_v26.new_order_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_orderservice_cbp_v26.new_order_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Instrument Info: Definition of a currency or metal instrument

currenex_currenexforex_orderservice_cbp_v26.instrument_info = {}

-- Size: Instrument Info
currenex_currenexforex_orderservice_cbp_v26.instrument_info.size =
  currenex_currenexforex_orderservice_cbp_v26.session_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.instrument_index.size + 
  currenex_currenexforex_orderservice_cbp_v26.instrument_type.size + 
  currenex_currenexforex_orderservice_cbp_v26.instrument_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.settlement_date.size

-- Display: Instrument Info
currenex_currenexforex_orderservice_cbp_v26.instrument_info.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Info
currenex_currenexforex_orderservice_cbp_v26.instrument_info.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_orderservice_cbp_v26.session_id.dissect(buffer, index, packet, parent)

  -- Instrument Index: Short
  index, instrument_index = currenex_currenexforex_orderservice_cbp_v26.instrument_index.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alpha
  index, instrument_type = currenex_currenexforex_orderservice_cbp_v26.instrument_type.dissect(buffer, index, packet, parent)

  -- Instrument Id: Alpha
  index, instrument_id = currenex_currenexforex_orderservice_cbp_v26.instrument_id.dissect(buffer, index, packet, parent)

  -- Settlement Date: Long
  index, settlement_date = currenex_currenexforex_orderservice_cbp_v26.settlement_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Info
currenex_currenexforex_orderservice_cbp_v26.instrument_info.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.instrument_info, buffer(offset, 0))
    local index = currenex_currenexforex_orderservice_cbp_v26.instrument_info.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_orderservice_cbp_v26.instrument_info.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_orderservice_cbp_v26.instrument_info.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Instrument Info Request: Request list of supported instruments

currenex_currenexforex_orderservice_cbp_v26.instrument_info_request = {}

-- Size: Instrument Info Request
currenex_currenexforex_orderservice_cbp_v26.instrument_info_request.size =
  currenex_currenexforex_orderservice_cbp_v26.session_id.size

-- Display: Instrument Info Request
currenex_currenexforex_orderservice_cbp_v26.instrument_info_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Info Request
currenex_currenexforex_orderservice_cbp_v26.instrument_info_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_orderservice_cbp_v26.session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Info Request
currenex_currenexforex_orderservice_cbp_v26.instrument_info_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.instrument_info_request, buffer(offset, 0))
    local index = currenex_currenexforex_orderservice_cbp_v26.instrument_info_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_orderservice_cbp_v26.instrument_info_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_orderservice_cbp_v26.instrument_info_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Heartbeat: Keep-alive ping sent every three seconds; client must respond

currenex_currenexforex_orderservice_cbp_v26.heartbeat = {}

-- Size: Heartbeat
currenex_currenexforex_orderservice_cbp_v26.heartbeat.size =
  currenex_currenexforex_orderservice_cbp_v26.session_id.size

-- Display: Heartbeat
currenex_currenexforex_orderservice_cbp_v26.heartbeat.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat
currenex_currenexforex_orderservice_cbp_v26.heartbeat.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_orderservice_cbp_v26.session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat
currenex_currenexforex_orderservice_cbp_v26.heartbeat.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.heartbeat, buffer(offset, 0))
    local index = currenex_currenexforex_orderservice_cbp_v26.heartbeat.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_orderservice_cbp_v26.heartbeat.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_orderservice_cbp_v26.heartbeat.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Logout: Terminate a session by sending a Logout message

currenex_currenexforex_orderservice_cbp_v26.logout = {}

-- Size: Logout
currenex_currenexforex_orderservice_cbp_v26.logout.size =
  currenex_currenexforex_orderservice_cbp_v26.user_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.session_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.reason.size

-- Display: Logout
currenex_currenexforex_orderservice_cbp_v26.logout.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout
currenex_currenexforex_orderservice_cbp_v26.logout.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: Alpha
  index, user_id = currenex_currenexforex_orderservice_cbp_v26.user_id.dissect(buffer, index, packet, parent)

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_orderservice_cbp_v26.session_id.dissect(buffer, index, packet, parent)

  -- Reason: Alpha
  index, reason = currenex_currenexforex_orderservice_cbp_v26.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout
currenex_currenexforex_orderservice_cbp_v26.logout.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.logout, buffer(offset, 0))
    local index = currenex_currenexforex_orderservice_cbp_v26.logout.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_orderservice_cbp_v26.logout.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_orderservice_cbp_v26.logout.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Logon: Client initiates a session by submitting a Logon message

currenex_currenexforex_orderservice_cbp_v26.logon = {}

-- Size: Logon
currenex_currenexforex_orderservice_cbp_v26.logon.size =
  currenex_currenexforex_orderservice_cbp_v26.user_id.size + 
  currenex_currenexforex_orderservice_cbp_v26.password.size + 
  currenex_currenexforex_orderservice_cbp_v26.session_id.size

-- Display: Logon
currenex_currenexforex_orderservice_cbp_v26.logon.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon
currenex_currenexforex_orderservice_cbp_v26.logon.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: Alpha
  index, user_id = currenex_currenexforex_orderservice_cbp_v26.user_id.dissect(buffer, index, packet, parent)

  -- Password: Alpha
  index, password = currenex_currenexforex_orderservice_cbp_v26.password.dissect(buffer, index, packet, parent)

  -- Session Id: Integer
  index, session_id = currenex_currenexforex_orderservice_cbp_v26.session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon
currenex_currenexforex_orderservice_cbp_v26.logon.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.logon, buffer(offset, 0))
    local index = currenex_currenexforex_orderservice_cbp_v26.logon.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_orderservice_cbp_v26.logon.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_orderservice_cbp_v26.logon.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message Body: Branch

currenex_currenexforex_orderservice_cbp_v26.message_body = {}

-- Dispatch: Message Body
currenex_currenexforex_orderservice_cbp_v26.message_body.dispatch = {
  ["A"] = currenex_currenexforex_orderservice_cbp_v26.logon.dissect,
  ["B"] = currenex_currenexforex_orderservice_cbp_v26.logout.dissect,
  ["C"] = currenex_currenexforex_orderservice_cbp_v26.heartbeat.dissect,
  ["E"] = currenex_currenexforex_orderservice_cbp_v26.instrument_info_request.dissect,
  ["D"] = currenex_currenexforex_orderservice_cbp_v26.instrument_info.dissect,
  ["L"] = currenex_currenexforex_orderservice_cbp_v26.new_order_request.dissect,
  ["M"] = currenex_currenexforex_orderservice_cbp_v26.new_order_ack.dissect,
  ["N"] = currenex_currenexforex_orderservice_cbp_v26.order_cancel_request.dissect,
  ["O"] = currenex_currenexforex_orderservice_cbp_v26.order_cancel_reject.dissect,
  ["P"] = currenex_currenexforex_orderservice_cbp_v26.order_replace_or_cancel_request.dissect,
  ["Q"] = currenex_currenexforex_orderservice_cbp_v26.order_replace_or_cancel_ack.dissect,
  ["R"] = currenex_currenexforex_orderservice_cbp_v26.order_canceled_or_expired.dissect,
  ["T"] = currenex_currenexforex_orderservice_cbp_v26.trade.dissect,
  ["U"] = currenex_currenexforex_orderservice_cbp_v26.pending_fill.dissect,
  ["V"] = currenex_currenexforex_orderservice_cbp_v26.pending_fill_cancel.dissect,
  ["t"] = currenex_currenexforex_orderservice_cbp_v26.trade_pending.dissect,
  ["2"] = currenex_currenexforex_orderservice_cbp_v26.resend_request.dissect,
  ["4"] = currenex_currenexforex_orderservice_cbp_v26.gap_fill.dissect,
}

-- Dissect: Message Body
currenex_currenexforex_orderservice_cbp_v26.message_body.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = currenex_currenexforex_orderservice_cbp_v26.message_body.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header: Currenex Market Data Message Header

currenex_currenexforex_orderservice_cbp_v26.message_header = {}

-- Size: Message Header
currenex_currenexforex_orderservice_cbp_v26.message_header.size =
  currenex_currenexforex_orderservice_cbp_v26.sequence_number.size + 
  currenex_currenexforex_orderservice_cbp_v26.timestamp.size + 
  currenex_currenexforex_orderservice_cbp_v26.message_type.size

-- Display: Message Header
currenex_currenexforex_orderservice_cbp_v26.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
currenex_currenexforex_orderservice_cbp_v26.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = currenex_currenexforex_orderservice_cbp_v26.sequence_number.dissect(buffer, index, packet, parent)

  -- Timestamp: 4 Byte Unsigned Fixed Width Integer
  index, timestamp = currenex_currenexforex_orderservice_cbp_v26.timestamp.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 18 values
  index, message_type = currenex_currenexforex_orderservice_cbp_v26.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
currenex_currenexforex_orderservice_cbp_v26.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.message_header, buffer(offset, 0))
    local index = currenex_currenexforex_orderservice_cbp_v26.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = currenex_currenexforex_orderservice_cbp_v26.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return currenex_currenexforex_orderservice_cbp_v26.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Frame: One Currenex message, framed Soh .. Etx

currenex_currenexforex_orderservice_cbp_v26.frame = {}

-- Display: Frame
currenex_currenexforex_orderservice_cbp_v26.frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Frame
currenex_currenexforex_orderservice_cbp_v26.frame.fields = function(buffer, offset, packet, parent, size_of_frame)
  local index = offset

  -- Soh: 1 Byte Unsigned Fixed Width Integer Static
  index, soh = currenex_currenexforex_orderservice_cbp_v26.soh.dissect(buffer, index, packet, parent)

  -- Message Header: Struct of 3 fields
  index, message_header = currenex_currenexforex_orderservice_cbp_v26.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Message Body: Runtime Type with 18 branches
  index = currenex_currenexforex_orderservice_cbp_v26.message_body.dissect(buffer, index, packet, parent, message_type)

  -- Etx: 1 Byte Unsigned Fixed Width Integer
  index, etx = currenex_currenexforex_orderservice_cbp_v26.etx.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Frame
currenex_currenexforex_orderservice_cbp_v26.frame.dissect = function(buffer, offset, packet, parent, size_of_frame)
  local index = offset + size_of_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26.fields.frame, buffer(offset, 0))
    local decoded, failure = pcall(currenex_currenexforex_orderservice_cbp_v26.frame.fields, bounded, offset, packet, parent, size_of_frame)
    if not decoded then
      undecoded(failure, parent, omi_currenex_currenexforex_orderservice_cbp_v26.experts.undecoded, "Frame does not decode within its "..size_of_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_currenex_currenexforex_orderservice_cbp_v26.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Frame reads "..(failure - offset).." of its "..size_of_frame.." bytes")
    end
    tree.set_len(parent, size_of_frame)
    local display = currenex_currenexforex_orderservice_cbp_v26.frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(currenex_currenexforex_orderservice_cbp_v26.frame.fields, bounded, offset, packet, parent, size_of_frame)
    if not decoded then
      undecoded(failure, parent, omi_currenex_currenexforex_orderservice_cbp_v26.experts.undecoded, "Frame does not decode within its "..size_of_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_currenex_currenexforex_orderservice_cbp_v26.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Frame reads "..(failure - offset).." of its "..size_of_frame.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Frame
local frame_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- The dispatch key sizes the message: wait for it before reading
  if remaining < 10 then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Each message's size is fixed per dispatch code
  local sizes = { ["A"] = 55, ["B"] = 38, ["C"] = 15, ["E"] = 15, ["D"] = 46, ["L"] = 48, ["M"] = 26, ["N"] = 21, ["O"] = 21, ["P"] = 33, ["Q"] = 22, ["R"] = 26, ["T"] = 96, ["U"] = 44, ["V"] = 27, ["t"] = 45, ["2"] = 15, ["4"] = 16 }
  local current = sizes[buffer(index + 9, 1):string()]

  -- An unknown code cannot be framed: ask for more rather than mis-split the stream
  if not current then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-----------------------------------------------------------------------
-- Packet: Currenex Tcp session: a run of messages

currenex_currenexforex_orderservice_cbp_v26.packet = {}

-- Verify required size of Tcp packet
currenex_currenexforex_orderservice_cbp_v26.packet.requiredsize = function(buffer)
  return buffer:len() >= currenex_currenexforex_orderservice_cbp_v26.soh.size + currenex_currenexforex_orderservice_cbp_v26.message_header.size
end

-- Dissect Packet
currenex_currenexforex_orderservice_cbp_v26.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Frame
  local end_of_payload = buffer:len()

  -- Frame: Struct of 4 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_frame = frame_bytes_remaining(buffer, index, end_of_payload)

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_frame):tvb()
      index = currenex_currenexforex_orderservice_cbp_v26.frame.dissect(frame, index, packet, parent, size_of_frame)
    else
      -- More bytes needed, so set packet information
      packet.desegment_offset = index
      packet.desegment_len = -(available)

      -- Claim the whole buffer: tcp keeps the bytes from desegment_offset for reassembly
      return end_of_payload
    end
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_currenex_currenexforex_orderservice_cbp_v26.init()
end

-- Dissector for Currenex CurrenexForex OrderService Cbp 26
function omi_currenex_currenexforex_orderservice_cbp_v26.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_currenex_currenexforex_orderservice_cbp_v26.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_currenex_currenexforex_orderservice_cbp_v26, buffer(), omi_currenex_currenexforex_orderservice_cbp_v26.description, "("..buffer:len().." Bytes)")
  return currenex_currenexforex_orderservice_cbp_v26.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Soh Field
currenex_currenexforex_orderservice_cbp_v26.soh.verify = function(buffer)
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

-- Dissector Heuristic for Currenex CurrenexForex OrderService Cbp 26 (Tcp)
local function omi_currenex_currenexforex_orderservice_cbp_v26_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not currenex_currenexforex_orderservice_cbp_v26.packet.requiredsize(buffer) then return false end

  -- Verify Soh
  if not currenex_currenexforex_orderservice_cbp_v26.soh.verify(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_currenex_currenexforex_orderservice_cbp_v26
  omi_currenex_currenexforex_orderservice_cbp_v26.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Currenex CurrenexForex OrderService Cbp 26
omi_currenex_currenexforex_orderservice_cbp_v26:register_heuristic("tcp", omi_currenex_currenexforex_orderservice_cbp_v26_tcp_heuristic)

-- Register Currenex CurrenexForex OrderService Cbp 26 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_currenex_currenexforex_orderservice_cbp_v26)
