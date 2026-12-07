-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NsmEquities Drop AsciiDrop 2.1 Protocol
local omi_nasdaq_nsmequities_drop_asciidrop_v2_1 = Proto("Omi.Nasdaq.NsmEquities.Drop.AsciiDrop.v2.1", "Nasdaq NsmEquities Drop AsciiDrop 2.1")

-- Protocol table
local nasdaq_nsmequities_drop_asciidrop_v2_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NsmEquities Drop AsciiDrop 2.1 Fields
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.buy_sell = ProtoField.new("Buy Sell", "nasdaq.nsmequities.drop.asciidrop.v2.1.buysell", ftypes.STRING, nil, nil, nil, "The side of the trade executed.")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.cancel_reason = ProtoField.new("Cancel Reason", "nasdaq.nsmequities.drop.asciidrop.v2.1.cancelreason", ftypes.STRING, nil, nil, nil, "For cancel messages, the cancel reason value.")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.capacity = ProtoField.new("Capacity", "nasdaq.nsmequities.drop.asciidrop.v2.1.capacity", ftypes.STRING, nil, nil, nil, "The capacity as specified by the order entry firm.")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.clearing_code = ProtoField.new("Clearing Code", "nasdaq.nsmequities.drop.asciidrop.v2.1.clearingcode", ftypes.STRING, nil, nil, nil, "The clearing path this trade will take.")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.comma = ProtoField.new("Comma", "nasdaq.nsmequities.drop.asciidrop.v2.1.comma", ftypes.STRING, nil, nil, nil, "Field separator")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.cr = ProtoField.new("Cr", "nasdaq.nsmequities.drop.asciidrop.v2.1.cr", ftypes.UINT8, nil, nil, nil, "Carriage return ending the line")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.firm = ProtoField.new("Firm", "nasdaq.nsmequities.drop.asciidrop.v2.1.firm", ftypes.STRING, nil, nil, nil, "The order entry firm.")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.lf = ProtoField.new("Lf", "nasdaq.nsmequities.drop.asciidrop.v2.1.lf", ftypes.UINT8, nil, nil, nil, "Line feed ending the line")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.liquidity_code = ProtoField.new("Liquidity Code", "nasdaq.nsmequities.drop.asciidrop.v2.1.liquiditycode", ftypes.STRING, nil, nil, nil, "For execution messages, the liquidity code value.")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.match_number = ProtoField.new("Match Number", "nasdaq.nsmequities.drop.asciidrop.v2.1.matchnumber", ftypes.UINT64, nil, nil, nil, "The match number assigned by Nasdaq to this trade. Each match consists of an execution between a buy order and a sell order.")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.message_type = ProtoField.new("Message Type", "nasdaq.nsmequities.drop.asciidrop.v2.1.messagetype", ftypes.STRING, nil, nil, nil, "The event the line reports")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.order_token = ProtoField.new("Order Token", "nasdaq.nsmequities.drop.asciidrop.v2.1.ordertoken", ftypes.STRING, nil, nil, nil, "The free form Token field as specified by the order entry firm when the order was entered, defined as user(4)+comma(1)+token(10).")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.price = ProtoField.new("Price", "nasdaq.nsmequities.drop.asciidrop.v2.1.price", ftypes.DOUBLE, nil, nil, nil, "For a new order accepted, the limit price of the order; for an execution, the execution price; for a cancel, the limit price of the open order.")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.reference = ProtoField.new("Reference", "nasdaq.nsmequities.drop.asciidrop.v2.1.reference", ftypes.UINT64, nil, nil, nil, "The order unique reference number assigned by Nasdaq to this order.")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.replaced_token = ProtoField.new("Replaced Token", "nasdaq.nsmequities.drop.asciidrop.v2.1.replacedtoken", ftypes.STRING, nil, nil, nil, "The free form Token field as specified by the order entry firm when the order was entered. Only used on a replaced message.")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.shares = ProtoField.new("Shares", "nasdaq.nsmequities.drop.asciidrop.v2.1.shares", ftypes.UINT24, nil, nil, nil, "For a new order accept, the total number of shares entered; for a cancel, the incremental number of shares canceled; for an execution, the incremental number of shares executed in this trade; for a broken execution, the number of shares in the previously transmitted execution.")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.source = ProtoField.new("Source", "nasdaq.nsmequities.drop.asciidrop.v2.1.source", ftypes.STRING, nil, nil, nil, "The source of the order. Typically the account of the OUCH port used to enter the order, but can also have the special value \"$PHON \" for orders received via the phone desk.")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.stock = ProtoField.new("Stock", "nasdaq.nsmequities.drop.asciidrop.v2.1.stock", ftypes.STRING, nil, nil, nil, "The stock symbol.")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.time_in_force = ProtoField.new("Time In Force", "nasdaq.nsmequities.drop.asciidrop.v2.1.timeinforce", ftypes.UINT64, nil, nil, nil, "On messages other than executions and breaks the Match field carries the order's Time in Force (TIF).")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.time_stamp = ProtoField.new("Time Stamp", "nasdaq.nsmequities.drop.asciidrop.v2.1.timestamp", ftypes.STRING, nil, nil, nil, "The time the event occurred, seconds past midnight Eastern with a written decimal point and three decimals (milliseconds)")

-- Nasdaq NsmEquities Drop AsciiDrop 2.1 Framing
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.frame = ProtoField.new("Frame", "nasdaq.nsmequities.drop.asciidrop.v2.1.frame", ftypes.STRING, nil, nil, nil, "A fixed length, comma delimited, CR/LF terminated Drop message line")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.line = ProtoField.new("Line", "nasdaq.nsmequities.drop.asciidrop.v2.1.line", ftypes.STRING, nil, nil, nil, "Drop line session: a run of CR/LF terminated lines")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.message_header = ProtoField.new("Message Header", "nasdaq.nsmequities.drop.asciidrop.v2.1.messageheader", ftypes.STRING, nil, nil, nil, "Time Stamp and Type opening every Drop message line")

-- Nasdaq NsmEquities Drop 2.1 Application Messages
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.existing_order_canceled_message = ProtoField.new("Existing Order Canceled Message", "nasdaq.nsmequities.drop.asciidrop.v2.1.existingordercanceledmessage", ftypes.STRING, nil, nil, nil, "Existing order canceled.")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.existing_order_cancelled_aiq_message = ProtoField.new("Existing Order Cancelled Aiq Message", "nasdaq.nsmequities.drop.asciidrop.v2.1.existingordercancelledaiqmessage", ftypes.STRING, nil, nil, nil, "Existing order cancelled (AIQ).")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.existing_order_executed_message = ProtoField.new("Existing Order Executed Message", "nasdaq.nsmequities.drop.asciidrop.v2.1.existingorderexecutedmessage", ftypes.STRING, nil, nil, nil, "Existing order executed.")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.existing_order_replaced_message = ProtoField.new("Existing Order Replaced Message", "nasdaq.nsmequities.drop.asciidrop.v2.1.existingorderreplacedmessage", ftypes.STRING, nil, nil, nil, "Existing order replaced.")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.new_order_accepted_message = ProtoField.new("New Order Accepted Message", "nasdaq.nsmequities.drop.asciidrop.v2.1.neworderacceptedmessage", ftypes.STRING, nil, nil, nil, "New order accepted.")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.previous_execution_broken_message = ProtoField.new("Previous Execution Broken Message", "nasdaq.nsmequities.drop.asciidrop.v2.1.previousexecutionbrokenmessage", ftypes.STRING, nil, nil, nil, "Previous execution broken.")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_nsmequities_drop_asciidrop_v2_1.experts.not_a_number = ProtoExpert.new("nasdaq.nsmequities.drop.asciidrop.v2.1.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.experts.undecoded = ProtoExpert.new("nasdaq.nsmequities.drop.asciidrop.v2.1.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.experts.trailing_bytes = ProtoExpert.new("nasdaq.nsmequities.drop.asciidrop.v2.1.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq NsmEquities Drop AsciiDrop 2.1 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.padding = false

-- Register Nasdaq NsmEquities Drop AsciiDrop 2.1 Show Options
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_nsmequities_drop_asciidrop_v2_1.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")

-- Handle changed preferences
function omi_nasdaq_nsmequities_drop_asciidrop_v2_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_nsmequities_drop_asciidrop_v2_1.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_nsmequities_drop_asciidrop_v2_1.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_nsmequities_drop_asciidrop_v2_1.prefs.show_headers then
    show.headers = omi_nasdaq_nsmequities_drop_asciidrop_v2_1.prefs.show_headers
  end
  if show.padding ~= omi_nasdaq_nsmequities_drop_asciidrop_v2_1.prefs.show_padding then
    show.padding = omi_nasdaq_nsmequities_drop_asciidrop_v2_1.prefs.show_padding
  end
  if show.structs ~= omi_nasdaq_nsmequities_drop_asciidrop_v2_1.prefs.show_structs then
    show.structs = omi_nasdaq_nsmequities_drop_asciidrop_v2_1.prefs.show_structs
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

-- the number a decimal writing its own point spells
format_decimal_text = function(str)
  local text = trim_left_spaces(str)

  if text == "" then
    return nil
  end

  local sign = ""
  local first = text:sub(1, 1)

  if first == "-" or first == "+" then
    sign = first
    text = text:sub(2)
  end

  text = trim_left_zeros(text)

  if text:sub(1, 1) == "." then
    text = "0"..text
  end

  return sign..text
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


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Nasdaq NsmEquities Drop AsciiDrop 2.1 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Buy Sell: The side of the trade executed.

nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell = {}

-- Size: Buy Sell
nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.size = 1

-- Parse: Buy Sell
nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.parse = TvbRange.string

-- Display: Buy Sell
nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.labels = {
  ["B"] = "Buy Sell: Bought (B)",
  ["S"] = "Buy Sell: Sold (S)",
  ["T"] = "Buy Sell: Sold Short (T)",
  ["E"] = "Buy Sell: Sold Short Exempt (E)",
}

nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.display = function(value)
  return nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.labels[value] or "Buy Sell: Unknown("..value..")"
end

-- Dissect: Buy Sell
nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.parse(range)
  local display = nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.buy_sell, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Reason: For cancel messages, the cancel reason value.

nasdaq_nsmequities_drop_asciidrop_v2_1.cancel_reason = {}

-- Size: Cancel Reason
nasdaq_nsmequities_drop_asciidrop_v2_1.cancel_reason.size = 1

-- Parse: Cancel Reason
nasdaq_nsmequities_drop_asciidrop_v2_1.cancel_reason.parse = TvbRange.string

-- Display: Cancel Reason
nasdaq_nsmequities_drop_asciidrop_v2_1.cancel_reason.labels = {
  ["U"] = "Cancel Reason: User Cancel (U)",
  ["I"] = "Cancel Reason: Ioc Cancel (I)",
  ["T"] = "Cancel Reason: Timeout (T)",
  ["S"] = "Cancel Reason: Supervisory Cancel (S)",
  ["D"] = "Cancel Reason: Regulatory Cancel (D)",
  ["Q"] = "Cancel Reason: Self Match Prevention (Q)",
  ["Z"] = "Cancel Reason: System Cancel (Z)",
  ["C"] = "Cancel Reason: Cross Cancel (C)",
}

nasdaq_nsmequities_drop_asciidrop_v2_1.cancel_reason.display = function(value)
  return nasdaq_nsmequities_drop_asciidrop_v2_1.cancel_reason.labels[value] or "Cancel Reason: Unknown("..value..")"
end

-- Dissect: Cancel Reason
nasdaq_nsmequities_drop_asciidrop_v2_1.cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_drop_asciidrop_v2_1.cancel_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_drop_asciidrop_v2_1.cancel_reason.parse(range)
  local display = nasdaq_nsmequities_drop_asciidrop_v2_1.cancel_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.cancel_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Capacity: The capacity as specified by the order entry firm.

nasdaq_nsmequities_drop_asciidrop_v2_1.capacity = {}

-- Size: Capacity
nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.size = 1

-- Parse: Capacity
nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.parse = TvbRange.string

-- Display: Capacity
nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.labels = {
  ["A"] = "Capacity: Agency (A)",
  ["P"] = "Capacity: Principal (P)",
  ["R"] = "Capacity: Riskless (R)",
}

nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.display = function(value)
  return nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.labels[value] or "Capacity: Unknown("..value..")"
end

-- Dissect: Capacity
nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.parse(range)
  local display = nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clearing Code: The clearing path this trade will take.

nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code = {}

-- Size: Clearing Code
nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.size = 1

-- Parse: Clearing Code
nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.parse = TvbRange.string

-- Display: Clearing Code
nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.labels = {
  ["Q"] = "Clearing Code: Qsr (Q)",
}

nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.display = function(value)
  return nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.labels[value] or "Clearing Code: Unknown("..value..")"
end

-- Dissect: Clearing Code
nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.parse(range)
  local display = nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.clearing_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Comma: Field separator

nasdaq_nsmequities_drop_asciidrop_v2_1.comma = {}

-- Size: Comma
nasdaq_nsmequities_drop_asciidrop_v2_1.comma.size = 1

-- Parse: Comma
nasdaq_nsmequities_drop_asciidrop_v2_1.comma.parse = TvbRange.string

-- Display: Comma
nasdaq_nsmequities_drop_asciidrop_v2_1.comma.display = function(value)
  return "Comma: "..value
end

-- Dissect: Comma
nasdaq_nsmequities_drop_asciidrop_v2_1.comma.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_drop_asciidrop_v2_1.comma.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_drop_asciidrop_v2_1.comma.parse(range)
  local display = nasdaq_nsmequities_drop_asciidrop_v2_1.comma.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.comma, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cr: Carriage return ending the line

nasdaq_nsmequities_drop_asciidrop_v2_1.cr = {}

-- Size: Cr
nasdaq_nsmequities_drop_asciidrop_v2_1.cr.size = 1

-- Parse: Cr
nasdaq_nsmequities_drop_asciidrop_v2_1.cr.parse = TvbRange.uint

-- Display: Cr
nasdaq_nsmequities_drop_asciidrop_v2_1.cr.display = function(value)
  if value == 13 then
    return "Cr: Carriage Return (13)"
  end

  return "Cr: Unknown("..value..")"
end

-- Dissect: Cr
nasdaq_nsmequities_drop_asciidrop_v2_1.cr.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_drop_asciidrop_v2_1.cr.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_drop_asciidrop_v2_1.cr.parse(range)
  local display = nasdaq_nsmequities_drop_asciidrop_v2_1.cr.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.cr, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Firm: The order entry firm.

nasdaq_nsmequities_drop_asciidrop_v2_1.firm = {}

-- Size: Firm
nasdaq_nsmequities_drop_asciidrop_v2_1.firm.size = 4

-- Display: Firm
nasdaq_nsmequities_drop_asciidrop_v2_1.firm.display = function(value)
  return "Firm: "..value
end

-- Dissect: Firm
nasdaq_nsmequities_drop_asciidrop_v2_1.firm.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_drop_asciidrop_v2_1.firm.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_drop_asciidrop_v2_1.firm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.firm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lf: Line feed ending the line

nasdaq_nsmequities_drop_asciidrop_v2_1.lf = {}

-- Size: Lf
nasdaq_nsmequities_drop_asciidrop_v2_1.lf.size = 1

-- Parse: Lf
nasdaq_nsmequities_drop_asciidrop_v2_1.lf.parse = TvbRange.uint

-- Display: Lf
nasdaq_nsmequities_drop_asciidrop_v2_1.lf.display = function(value)
  if value == 10 then
    return "Lf: Line Feed (10)"
  end

  return "Lf: Unknown("..value..")"
end

-- Dissect: Lf
nasdaq_nsmequities_drop_asciidrop_v2_1.lf.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_drop_asciidrop_v2_1.lf.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_drop_asciidrop_v2_1.lf.parse(range)
  local display = nasdaq_nsmequities_drop_asciidrop_v2_1.lf.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.lf, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity Code: For execution messages, the liquidity code value.

nasdaq_nsmequities_drop_asciidrop_v2_1.liquidity_code = {}

-- Size: Liquidity Code
nasdaq_nsmequities_drop_asciidrop_v2_1.liquidity_code.size = 1

-- Parse: Liquidity Code
nasdaq_nsmequities_drop_asciidrop_v2_1.liquidity_code.parse = TvbRange.string

-- Display: Liquidity Code
nasdaq_nsmequities_drop_asciidrop_v2_1.liquidity_code.labels = {
  ["A"] = "Liquidity Code: Added (A)",
  ["R"] = "Liquidity Code: Removed (R)",
  ["X"] = "Liquidity Code: Routed (X)",
  ["D"] = "Liquidity Code: Dot (D)",
  ["F"] = "Liquidity Code: Opening Trade On Nyse (F)",
  ["G"] = "Liquidity Code: On Close Order On Nyse (G)",
  ["O"] = "Liquidity Code: Opening Cross (O)",
  ["M"] = "Liquidity Code: Opening Cross Imbalance Only (M)",
  ["C"] = "Liquidity Code: Closing Cross (C)",
  ["L"] = "Liquidity Code: Closing Cross Imbalance Only (L)",
  ["H"] = "Liquidity Code: Halt Ipo Cross (H)",
  ["K"] = "Liquidity Code: Halt Cross (K)",
  ["J"] = "Liquidity Code: Non Displayed Adding Liquidity (J)",
  ["Y"] = "Liquidity Code: Re Routed By Nyse (Y)",
  ["S"] = "Liquidity Code: Odd Lot Execution On Nyse (S)",
  ["U"] = "Liquidity Code: Added Liquidity On Nyse (U)",
  ["B"] = "Liquidity Code: Routed To Bx (B)",
  ["E"] = "Liquidity Code: Nyse Other (E)",
  ["P"] = "Liquidity Code: Routed To Psx (P)",
  ["T"] = "Liquidity Code: Opening Trade On Arca (T)",
  ["Z"] = "Liquidity Code: On Close Order On Arca (Z)",
  ["W"] = "Liquidity Code: Added Post Only Not Currently Available (W)",
  ["m"] = "Liquidity Code: Removed Liquidity At A Midpoint (m)",
  ["k"] = "Liquidity Code: Added Liquidity Via A Midpoint Order (k)",
  ["0"] = "Liquidity Code: Supplemental Order Execution (0)",
  ["7"] = "Liquidity Code: Displayed Liquidity Adding Order Improves The Nbbo (7)",
  ["8"] = "Liquidity Code: Displayed Liquidity Adding Order Sets The Qbbo While Joining The Nbbo (8)",
  ["d"] = "Liquidity Code: Retail Designated Execution That Removed Liquidity Not Currently Available (d)",
  ["e"] = "Liquidity Code: Retail Designated Execution That Added Displayed Liquidity (e)",
  ["f"] = "Liquidity Code: Retail Designated Execution That Added Non Displayed Liquidity Not Currently Available (f)",
  ["j"] = "Liquidity Code: Rpi Order That Provides Liquidity (j)",
  ["r"] = "Liquidity Code: Retail Order That Removes Liquidity (r)",
  ["t"] = "Liquidity Code: Retail Order That Removes Price Improving Non Displayed Liquidity Other Than Rpi Liquidity (t)",
  ["4"] = "Liquidity Code: Added Displayed Liquidity In A Group A Symbol (4)",
  ["5"] = "Liquidity Code: Added Non Displayed Liquidity In A Group A Symbol (5)",
  ["6"] = "Liquidity Code: Liquidity Removing Order In A Group A Symbol (6)",
  ["g"] = "Liquidity Code: Added Non Displayed Midpoint Liquidity In A Group A Symbol (g)",
  ["a"] = "Liquidity Code: Added Displayed Liquidity In A Scip Symbol (a)",
  ["x"] = "Liquidity Code: Displayed Liquidity Adding Order Improves The Nbbo In A Scip Symbol (x)",
  ["y"] = "Liquidity Code: Displayed Liquidity Adding Order Set The Qbbo While Joining The Nbbo In A Scip Symbol (y)",
  ["b"] = "Liquidity Code: Displayed Liquidity Adding Order Improves The Nbbo In Pilot Symbol During Specified Luld Pricing Pilot Timeframe (b)",
  ["c"] = "Liquidity Code: Added Displayed Liquidity In A Pilot Symbol During Specified Luld Pricing Pilot Timeframe (c)",
  ["h"] = "Liquidity Code: Removed Liquidity In A Pilot Symbol During Specified Luld Pricing Pilot Timeframe (h)",
  ["N"] = "Liquidity Code: Halt Cross Orders Entered In Pilot Symbols During The Luld Trading Pause (N)",
}

nasdaq_nsmequities_drop_asciidrop_v2_1.liquidity_code.display = function(value)
  return nasdaq_nsmequities_drop_asciidrop_v2_1.liquidity_code.labels[value] or "Liquidity Code: Unknown("..value..")"
end

-- Dissect: Liquidity Code
nasdaq_nsmequities_drop_asciidrop_v2_1.liquidity_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_drop_asciidrop_v2_1.liquidity_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_drop_asciidrop_v2_1.liquidity_code.parse(range)
  local display = nasdaq_nsmequities_drop_asciidrop_v2_1.liquidity_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.liquidity_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: The match number assigned by Nasdaq to this trade. Each match consists of an
-- execution between a buy order and a sell order.

nasdaq_nsmequities_drop_asciidrop_v2_1.match_number = {}

-- Size: Match Number
nasdaq_nsmequities_drop_asciidrop_v2_1.match_number.size = 12

-- Display: Match Number
nasdaq_nsmequities_drop_asciidrop_v2_1.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
nasdaq_nsmequities_drop_asciidrop_v2_1.match_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_drop_asciidrop_v2_1.match_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.match_number, range, value, "Match Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.match_number, range, value, "Match Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_drop_asciidrop_v2_1.experts.not_a_number, "Match Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_drop_asciidrop_v2_1.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: The event the line reports

nasdaq_nsmequities_drop_asciidrop_v2_1.message_type = {}

-- Size: Message Type
nasdaq_nsmequities_drop_asciidrop_v2_1.message_type.size = 1

-- Parse: Message Type
nasdaq_nsmequities_drop_asciidrop_v2_1.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_nsmequities_drop_asciidrop_v2_1.message_type.labels = {
  ["A"] = "Message Type: New Order Accepted Message (A)",
  ["E"] = "Message Type: Existing Order Executed Message (E)",
  ["X"] = "Message Type: Existing Order Canceled Message (X)",
  ["B"] = "Message Type: Previous Execution Broken Message (B)",
  ["U"] = "Message Type: Existing Order Replaced Message (U)",
  ["Y"] = "Message Type: Existing Order Cancelled Aiq Message (Y)",
}

nasdaq_nsmequities_drop_asciidrop_v2_1.message_type.display = function(value)
  return nasdaq_nsmequities_drop_asciidrop_v2_1.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_nsmequities_drop_asciidrop_v2_1.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_drop_asciidrop_v2_1.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_drop_asciidrop_v2_1.message_type.parse(range)
  local display = nasdaq_nsmequities_drop_asciidrop_v2_1.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Token: The free form Token field as specified by the order entry firm when the order was
-- entered, defined as user(4)+comma(1)+token(10).

nasdaq_nsmequities_drop_asciidrop_v2_1.order_token = {}

-- Size: Order Token
nasdaq_nsmequities_drop_asciidrop_v2_1.order_token.size = 15

-- Display: Order Token
nasdaq_nsmequities_drop_asciidrop_v2_1.order_token.display = function(value)
  return "Order Token: "..value
end

-- Dissect: Order Token
nasdaq_nsmequities_drop_asciidrop_v2_1.order_token.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_drop_asciidrop_v2_1.order_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_drop_asciidrop_v2_1.order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.order_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: For a new order accepted, the limit price of the order; for an execution, the execution
-- price; for a cancel, the limit price of the open order.

nasdaq_nsmequities_drop_asciidrop_v2_1.price = {}

-- Size: Price
nasdaq_nsmequities_drop_asciidrop_v2_1.price.size = 11

-- Display: Price
nasdaq_nsmequities_drop_asciidrop_v2_1.price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, nasdaq_nsmequities_drop_asciidrop_v2_1.price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Price: No Value"
  end

  return "Price: "..text
end

-- Dissect: Price
nasdaq_nsmequities_drop_asciidrop_v2_1.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_drop_asciidrop_v2_1.price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.price, range, value, "Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_drop_asciidrop_v2_1.experts.not_a_number, "Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_drop_asciidrop_v2_1.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference: The order unique reference number assigned by Nasdaq to this order.

nasdaq_nsmequities_drop_asciidrop_v2_1.reference = {}

-- Size: Reference
nasdaq_nsmequities_drop_asciidrop_v2_1.reference.size = 12

-- Display: Reference
nasdaq_nsmequities_drop_asciidrop_v2_1.reference.display = function(value)
  return "Reference: "..value
end

-- Dissect: Reference
nasdaq_nsmequities_drop_asciidrop_v2_1.reference.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_drop_asciidrop_v2_1.reference.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.reference, range, value, "Reference: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.reference, range, value, "Reference: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_drop_asciidrop_v2_1.experts.not_a_number, "Reference is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_drop_asciidrop_v2_1.reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.reference, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Replaced Token: The free form Token field as specified by the order entry firm when the order was
-- entered. Only used on a replaced message.

nasdaq_nsmequities_drop_asciidrop_v2_1.replaced_token = {}

-- Size: Replaced Token
nasdaq_nsmequities_drop_asciidrop_v2_1.replaced_token.size = 10

-- Display: Replaced Token
nasdaq_nsmequities_drop_asciidrop_v2_1.replaced_token.display = function(value)
  return "Replaced Token: "..value
end

-- Dissect: Replaced Token
nasdaq_nsmequities_drop_asciidrop_v2_1.replaced_token.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_drop_asciidrop_v2_1.replaced_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_drop_asciidrop_v2_1.replaced_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.replaced_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares: For a new order accept, the total number of shares entered; for a cancel, the incremental
-- number of shares canceled; for an execution, the incremental number of shares executed in this
-- trade; for a broken execution, the number of shares in the previously transmitted execution.

nasdaq_nsmequities_drop_asciidrop_v2_1.shares = {}

-- Size: Shares
nasdaq_nsmequities_drop_asciidrop_v2_1.shares.size = 6

-- Display: Shares
nasdaq_nsmequities_drop_asciidrop_v2_1.shares.display = function(value)
  return "Shares: "..value
end

-- Dissect: Shares
nasdaq_nsmequities_drop_asciidrop_v2_1.shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_drop_asciidrop_v2_1.shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.shares, range, value, "Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.shares, range, value, "Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_drop_asciidrop_v2_1.experts.not_a_number, "Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_drop_asciidrop_v2_1.shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source: The source of the order. Typically the account of the OUCH port used to enter the order,
-- but can also have the special value "$PHON " for orders received via the phone desk.

nasdaq_nsmequities_drop_asciidrop_v2_1.source = {}

-- Size: Source
nasdaq_nsmequities_drop_asciidrop_v2_1.source.size = 6

-- Display: Source
nasdaq_nsmequities_drop_asciidrop_v2_1.source.display = function(value)
  return "Source: "..value
end

-- Dissect: Source
nasdaq_nsmequities_drop_asciidrop_v2_1.source.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_drop_asciidrop_v2_1.source.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_drop_asciidrop_v2_1.source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock: The stock symbol.

nasdaq_nsmequities_drop_asciidrop_v2_1.stock = {}

-- Size: Stock
nasdaq_nsmequities_drop_asciidrop_v2_1.stock.size = 6

-- Display: Stock
nasdaq_nsmequities_drop_asciidrop_v2_1.stock.display = function(value)
  return "Stock: "..value
end

-- Dissect: Stock
nasdaq_nsmequities_drop_asciidrop_v2_1.stock.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_drop_asciidrop_v2_1.stock.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_drop_asciidrop_v2_1.stock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.stock, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time In Force: On messages other than executions and breaks the Match field carries the order's
-- Time in Force (TIF).

nasdaq_nsmequities_drop_asciidrop_v2_1.time_in_force = {}

-- Size: Time In Force
nasdaq_nsmequities_drop_asciidrop_v2_1.time_in_force.size = 12

-- Display: Time In Force
nasdaq_nsmequities_drop_asciidrop_v2_1.time_in_force.display = function(value)
  return "Time In Force: "..value
end

-- Dissect: Time In Force
nasdaq_nsmequities_drop_asciidrop_v2_1.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_drop_asciidrop_v2_1.time_in_force.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.time_in_force, range, value, "Time In Force: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.time_in_force, range, value, "Time In Force: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_drop_asciidrop_v2_1.experts.not_a_number, "Time In Force is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_drop_asciidrop_v2_1.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.time_in_force, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Stamp: The time the event occurred, seconds past midnight Eastern with a written decimal
-- point and three decimals (milliseconds)

nasdaq_nsmequities_drop_asciidrop_v2_1.time_stamp = {}

-- Size: Time Stamp
nasdaq_nsmequities_drop_asciidrop_v2_1.time_stamp.size = 9

-- Display: Time Stamp
nasdaq_nsmequities_drop_asciidrop_v2_1.time_stamp.display = function(value)
  return "Time Stamp: "..value
end

-- Dissect: Time Stamp
nasdaq_nsmequities_drop_asciidrop_v2_1.time_stamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_drop_asciidrop_v2_1.time_stamp.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_nsmequities_drop_asciidrop_v2_1.time_stamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.time_stamp, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NsmEquities Drop AsciiDrop 2.1
-----------------------------------------------------------------------

-- ***********************************************************************
-- Existing Order Cancelled Aiq Message: Existing order cancelled (AIQ).

nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_cancelled_aiq_message = {}

-- Size: Existing Order Cancelled Aiq Message
nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_cancelled_aiq_message.size =
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.source.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.order_token.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.replaced_token.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.shares.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.stock.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.price.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.firm.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.reference.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.time_in_force.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.cancel_reason.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.size

-- Display: Existing Order Cancelled Aiq Message
nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_cancelled_aiq_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Existing Order Cancelled Aiq Message
nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_cancelled_aiq_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Separator 1: 1 byte separator, stepped over
  index = index + 1

  -- Source: Alphanumeric
  index, source = nasdaq_nsmequities_drop_asciidrop_v2_1.source.dissect(buffer, index, packet, parent)

  -- Separator 2: 1 byte separator, stepped over
  index = index + 1

  -- Order Token: Alphanumeric
  index, order_token = nasdaq_nsmequities_drop_asciidrop_v2_1.order_token.dissect(buffer, index, packet, parent)

  -- Separator 3: 1 byte separator, stepped over
  index = index + 1

  -- Replaced Token: Alphanumeric
  index, replaced_token = nasdaq_nsmequities_drop_asciidrop_v2_1.replaced_token.dissect(buffer, index, packet, parent)

  -- Separator 4: 1 byte separator, stepped over
  index = index + 1

  -- Buy Sell: Alpha
  index, buy_sell = nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.dissect(buffer, index, packet, parent)

  -- Separator 5: 1 byte separator, stepped over
  index = index + 1

  -- Shares: Numeric
  index, shares = nasdaq_nsmequities_drop_asciidrop_v2_1.shares.dissect(buffer, index, packet, parent)

  -- Separator 6: 1 byte separator, stepped over
  index = index + 1

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_drop_asciidrop_v2_1.stock.dissect(buffer, index, packet, parent)

  -- Separator 7: 1 byte separator, stepped over
  index = index + 1

  -- Price: Numeric
  index, price = nasdaq_nsmequities_drop_asciidrop_v2_1.price.dissect(buffer, index, packet, parent)

  -- Separator 8: 1 byte separator, stepped over
  index = index + 1

  -- Firm: Alpha
  index, firm = nasdaq_nsmequities_drop_asciidrop_v2_1.firm.dissect(buffer, index, packet, parent)

  -- Separator 9: 1 byte separator, stepped over
  index = index + 1

  -- Reference: Numeric
  index, reference = nasdaq_nsmequities_drop_asciidrop_v2_1.reference.dissect(buffer, index, packet, parent)

  -- Separator 10: 1 byte separator, stepped over
  index = index + 1

  -- Time In Force: Numeric
  index, time_in_force = nasdaq_nsmequities_drop_asciidrop_v2_1.time_in_force.dissect(buffer, index, packet, parent)

  -- Separator 11: 1 byte separator, stepped over
  index = index + 1

  -- Capacity: Alpha
  index, capacity = nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.dissect(buffer, index, packet, parent)

  -- Separator 12: 1 byte separator, stepped over
  index = index + 1

  -- Cancel Reason: Alpha
  index, cancel_reason = nasdaq_nsmequities_drop_asciidrop_v2_1.cancel_reason.dissect(buffer, index, packet, parent)

  -- Separator 13: 1 byte separator, stepped over
  index = index + 1

  -- Clearing Code: Alpha
  index, clearing_code = nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Existing Order Cancelled Aiq Message
nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_cancelled_aiq_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.existing_order_cancelled_aiq_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_cancelled_aiq_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_cancelled_aiq_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_cancelled_aiq_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Existing Order Replaced Message: Existing order replaced.

nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_replaced_message = {}

-- Size: Existing Order Replaced Message
nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_replaced_message.size =
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.source.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.order_token.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.replaced_token.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.shares.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.stock.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.price.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.firm.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.reference.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.time_in_force.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.liquidity_code.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.size

-- Display: Existing Order Replaced Message
nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_replaced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Existing Order Replaced Message
nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_replaced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Separator 1: 1 byte separator, stepped over
  index = index + 1

  -- Source: Alphanumeric
  index, source = nasdaq_nsmequities_drop_asciidrop_v2_1.source.dissect(buffer, index, packet, parent)

  -- Separator 2: 1 byte separator, stepped over
  index = index + 1

  -- Order Token: Alphanumeric
  index, order_token = nasdaq_nsmequities_drop_asciidrop_v2_1.order_token.dissect(buffer, index, packet, parent)

  -- Separator 3: 1 byte separator, stepped over
  index = index + 1

  -- Replaced Token: Alphanumeric
  index, replaced_token = nasdaq_nsmequities_drop_asciidrop_v2_1.replaced_token.dissect(buffer, index, packet, parent)

  -- Separator 4: 1 byte separator, stepped over
  index = index + 1

  -- Buy Sell: Alpha
  index, buy_sell = nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.dissect(buffer, index, packet, parent)

  -- Separator 5: 1 byte separator, stepped over
  index = index + 1

  -- Shares: Numeric
  index, shares = nasdaq_nsmequities_drop_asciidrop_v2_1.shares.dissect(buffer, index, packet, parent)

  -- Separator 6: 1 byte separator, stepped over
  index = index + 1

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_drop_asciidrop_v2_1.stock.dissect(buffer, index, packet, parent)

  -- Separator 7: 1 byte separator, stepped over
  index = index + 1

  -- Price: Numeric
  index, price = nasdaq_nsmequities_drop_asciidrop_v2_1.price.dissect(buffer, index, packet, parent)

  -- Separator 8: 1 byte separator, stepped over
  index = index + 1

  -- Firm: Alpha
  index, firm = nasdaq_nsmequities_drop_asciidrop_v2_1.firm.dissect(buffer, index, packet, parent)

  -- Separator 9: 1 byte separator, stepped over
  index = index + 1

  -- Reference: Numeric
  index, reference = nasdaq_nsmequities_drop_asciidrop_v2_1.reference.dissect(buffer, index, packet, parent)

  -- Separator 10: 1 byte separator, stepped over
  index = index + 1

  -- Time In Force: Numeric
  index, time_in_force = nasdaq_nsmequities_drop_asciidrop_v2_1.time_in_force.dissect(buffer, index, packet, parent)

  -- Separator 11: 1 byte separator, stepped over
  index = index + 1

  -- Capacity: Alpha
  index, capacity = nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.dissect(buffer, index, packet, parent)

  -- Separator 12: 1 byte separator, stepped over
  index = index + 1

  -- Liquidity Code: Alpha
  index, liquidity_code = nasdaq_nsmequities_drop_asciidrop_v2_1.liquidity_code.dissect(buffer, index, packet, parent)

  -- Separator 13: 1 byte separator, stepped over
  index = index + 1

  -- Clearing Code: Alpha
  index, clearing_code = nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Existing Order Replaced Message
nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_replaced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.existing_order_replaced_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_replaced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_replaced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_replaced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Previous Execution Broken Message: Previous execution broken.

nasdaq_nsmequities_drop_asciidrop_v2_1.previous_execution_broken_message = {}

-- Size: Previous Execution Broken Message
nasdaq_nsmequities_drop_asciidrop_v2_1.previous_execution_broken_message.size =
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.source.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.order_token.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.replaced_token.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.shares.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.stock.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.price.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.firm.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.reference.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.match_number.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.liquidity_code.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.size

-- Display: Previous Execution Broken Message
nasdaq_nsmequities_drop_asciidrop_v2_1.previous_execution_broken_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Previous Execution Broken Message
nasdaq_nsmequities_drop_asciidrop_v2_1.previous_execution_broken_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Separator 1: 1 byte separator, stepped over
  index = index + 1

  -- Source: Alphanumeric
  index, source = nasdaq_nsmequities_drop_asciidrop_v2_1.source.dissect(buffer, index, packet, parent)

  -- Separator 2: 1 byte separator, stepped over
  index = index + 1

  -- Order Token: Alphanumeric
  index, order_token = nasdaq_nsmequities_drop_asciidrop_v2_1.order_token.dissect(buffer, index, packet, parent)

  -- Separator 3: 1 byte separator, stepped over
  index = index + 1

  -- Replaced Token: Alphanumeric
  index, replaced_token = nasdaq_nsmequities_drop_asciidrop_v2_1.replaced_token.dissect(buffer, index, packet, parent)

  -- Separator 4: 1 byte separator, stepped over
  index = index + 1

  -- Buy Sell: Alpha
  index, buy_sell = nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.dissect(buffer, index, packet, parent)

  -- Separator 5: 1 byte separator, stepped over
  index = index + 1

  -- Shares: Numeric
  index, shares = nasdaq_nsmequities_drop_asciidrop_v2_1.shares.dissect(buffer, index, packet, parent)

  -- Separator 6: 1 byte separator, stepped over
  index = index + 1

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_drop_asciidrop_v2_1.stock.dissect(buffer, index, packet, parent)

  -- Separator 7: 1 byte separator, stepped over
  index = index + 1

  -- Price: Numeric
  index, price = nasdaq_nsmequities_drop_asciidrop_v2_1.price.dissect(buffer, index, packet, parent)

  -- Separator 8: 1 byte separator, stepped over
  index = index + 1

  -- Firm: Alpha
  index, firm = nasdaq_nsmequities_drop_asciidrop_v2_1.firm.dissect(buffer, index, packet, parent)

  -- Separator 9: 1 byte separator, stepped over
  index = index + 1

  -- Reference: Numeric
  index, reference = nasdaq_nsmequities_drop_asciidrop_v2_1.reference.dissect(buffer, index, packet, parent)

  -- Separator 10: 1 byte separator, stepped over
  index = index + 1

  -- Match Number: Numeric
  index, match_number = nasdaq_nsmequities_drop_asciidrop_v2_1.match_number.dissect(buffer, index, packet, parent)

  -- Separator 11: 1 byte separator, stepped over
  index = index + 1

  -- Capacity: Alpha
  index, capacity = nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.dissect(buffer, index, packet, parent)

  -- Separator 12: 1 byte separator, stepped over
  index = index + 1

  -- Liquidity Code: Alpha
  index, liquidity_code = nasdaq_nsmequities_drop_asciidrop_v2_1.liquidity_code.dissect(buffer, index, packet, parent)

  -- Separator 13: 1 byte separator, stepped over
  index = index + 1

  -- Clearing Code: Alpha
  index, clearing_code = nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Previous Execution Broken Message
nasdaq_nsmequities_drop_asciidrop_v2_1.previous_execution_broken_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.previous_execution_broken_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_drop_asciidrop_v2_1.previous_execution_broken_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_drop_asciidrop_v2_1.previous_execution_broken_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_drop_asciidrop_v2_1.previous_execution_broken_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Existing Order Canceled Message: Existing order canceled.

nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_canceled_message = {}

-- Size: Existing Order Canceled Message
nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_canceled_message.size =
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.source.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.order_token.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.replaced_token.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.shares.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.stock.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.price.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.firm.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.reference.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.time_in_force.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.cancel_reason.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.size

-- Display: Existing Order Canceled Message
nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_canceled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Existing Order Canceled Message
nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_canceled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Separator 1: 1 byte separator, stepped over
  index = index + 1

  -- Source: Alphanumeric
  index, source = nasdaq_nsmequities_drop_asciidrop_v2_1.source.dissect(buffer, index, packet, parent)

  -- Separator 2: 1 byte separator, stepped over
  index = index + 1

  -- Order Token: Alphanumeric
  index, order_token = nasdaq_nsmequities_drop_asciidrop_v2_1.order_token.dissect(buffer, index, packet, parent)

  -- Separator 3: 1 byte separator, stepped over
  index = index + 1

  -- Replaced Token: Alphanumeric
  index, replaced_token = nasdaq_nsmequities_drop_asciidrop_v2_1.replaced_token.dissect(buffer, index, packet, parent)

  -- Separator 4: 1 byte separator, stepped over
  index = index + 1

  -- Buy Sell: Alpha
  index, buy_sell = nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.dissect(buffer, index, packet, parent)

  -- Separator 5: 1 byte separator, stepped over
  index = index + 1

  -- Shares: Numeric
  index, shares = nasdaq_nsmequities_drop_asciidrop_v2_1.shares.dissect(buffer, index, packet, parent)

  -- Separator 6: 1 byte separator, stepped over
  index = index + 1

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_drop_asciidrop_v2_1.stock.dissect(buffer, index, packet, parent)

  -- Separator 7: 1 byte separator, stepped over
  index = index + 1

  -- Price: Numeric
  index, price = nasdaq_nsmequities_drop_asciidrop_v2_1.price.dissect(buffer, index, packet, parent)

  -- Separator 8: 1 byte separator, stepped over
  index = index + 1

  -- Firm: Alpha
  index, firm = nasdaq_nsmequities_drop_asciidrop_v2_1.firm.dissect(buffer, index, packet, parent)

  -- Separator 9: 1 byte separator, stepped over
  index = index + 1

  -- Reference: Numeric
  index, reference = nasdaq_nsmequities_drop_asciidrop_v2_1.reference.dissect(buffer, index, packet, parent)

  -- Separator 10: 1 byte separator, stepped over
  index = index + 1

  -- Time In Force: Numeric
  index, time_in_force = nasdaq_nsmequities_drop_asciidrop_v2_1.time_in_force.dissect(buffer, index, packet, parent)

  -- Separator 11: 1 byte separator, stepped over
  index = index + 1

  -- Capacity: Alpha
  index, capacity = nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.dissect(buffer, index, packet, parent)

  -- Separator 12: 1 byte separator, stepped over
  index = index + 1

  -- Cancel Reason: Alpha
  index, cancel_reason = nasdaq_nsmequities_drop_asciidrop_v2_1.cancel_reason.dissect(buffer, index, packet, parent)

  -- Separator 13: 1 byte separator, stepped over
  index = index + 1

  -- Clearing Code: Alpha
  index, clearing_code = nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Existing Order Canceled Message
nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_canceled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.existing_order_canceled_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_canceled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_canceled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_canceled_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Existing Order Executed Message: Existing order executed.

nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_executed_message = {}

-- Size: Existing Order Executed Message
nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_executed_message.size =
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.source.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.order_token.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.replaced_token.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.shares.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.stock.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.price.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.firm.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.reference.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.match_number.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.liquidity_code.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.size

-- Display: Existing Order Executed Message
nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Existing Order Executed Message
nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Separator 1: 1 byte separator, stepped over
  index = index + 1

  -- Source: Alphanumeric
  index, source = nasdaq_nsmequities_drop_asciidrop_v2_1.source.dissect(buffer, index, packet, parent)

  -- Separator 2: 1 byte separator, stepped over
  index = index + 1

  -- Order Token: Alphanumeric
  index, order_token = nasdaq_nsmequities_drop_asciidrop_v2_1.order_token.dissect(buffer, index, packet, parent)

  -- Separator 3: 1 byte separator, stepped over
  index = index + 1

  -- Replaced Token: Alphanumeric
  index, replaced_token = nasdaq_nsmequities_drop_asciidrop_v2_1.replaced_token.dissect(buffer, index, packet, parent)

  -- Separator 4: 1 byte separator, stepped over
  index = index + 1

  -- Buy Sell: Alpha
  index, buy_sell = nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.dissect(buffer, index, packet, parent)

  -- Separator 5: 1 byte separator, stepped over
  index = index + 1

  -- Shares: Numeric
  index, shares = nasdaq_nsmequities_drop_asciidrop_v2_1.shares.dissect(buffer, index, packet, parent)

  -- Separator 6: 1 byte separator, stepped over
  index = index + 1

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_drop_asciidrop_v2_1.stock.dissect(buffer, index, packet, parent)

  -- Separator 7: 1 byte separator, stepped over
  index = index + 1

  -- Price: Numeric
  index, price = nasdaq_nsmequities_drop_asciidrop_v2_1.price.dissect(buffer, index, packet, parent)

  -- Separator 8: 1 byte separator, stepped over
  index = index + 1

  -- Firm: Alpha
  index, firm = nasdaq_nsmequities_drop_asciidrop_v2_1.firm.dissect(buffer, index, packet, parent)

  -- Separator 9: 1 byte separator, stepped over
  index = index + 1

  -- Reference: Numeric
  index, reference = nasdaq_nsmequities_drop_asciidrop_v2_1.reference.dissect(buffer, index, packet, parent)

  -- Separator 10: 1 byte separator, stepped over
  index = index + 1

  -- Match Number: Numeric
  index, match_number = nasdaq_nsmequities_drop_asciidrop_v2_1.match_number.dissect(buffer, index, packet, parent)

  -- Separator 11: 1 byte separator, stepped over
  index = index + 1

  -- Capacity: Alpha
  index, capacity = nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.dissect(buffer, index, packet, parent)

  -- Separator 12: 1 byte separator, stepped over
  index = index + 1

  -- Liquidity Code: Alpha
  index, liquidity_code = nasdaq_nsmequities_drop_asciidrop_v2_1.liquidity_code.dissect(buffer, index, packet, parent)

  -- Separator 13: 1 byte separator, stepped over
  index = index + 1

  -- Clearing Code: Alpha
  index, clearing_code = nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Existing Order Executed Message
nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.existing_order_executed_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Order Accepted Message: New order accepted.

nasdaq_nsmequities_drop_asciidrop_v2_1.new_order_accepted_message = {}

-- Size: New Order Accepted Message
nasdaq_nsmequities_drop_asciidrop_v2_1.new_order_accepted_message.size =
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.source.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.order_token.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.replaced_token.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.shares.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.stock.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.price.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.firm.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.reference.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.time_in_force.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.liquidity_code.size + 
  1 + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.size

-- Display: New Order Accepted Message
nasdaq_nsmequities_drop_asciidrop_v2_1.new_order_accepted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Accepted Message
nasdaq_nsmequities_drop_asciidrop_v2_1.new_order_accepted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Separator 1: 1 byte separator, stepped over
  index = index + 1

  -- Source: Alphanumeric
  index, source = nasdaq_nsmequities_drop_asciidrop_v2_1.source.dissect(buffer, index, packet, parent)

  -- Separator 2: 1 byte separator, stepped over
  index = index + 1

  -- Order Token: Alphanumeric
  index, order_token = nasdaq_nsmequities_drop_asciidrop_v2_1.order_token.dissect(buffer, index, packet, parent)

  -- Separator 3: 1 byte separator, stepped over
  index = index + 1

  -- Replaced Token: Alphanumeric
  index, replaced_token = nasdaq_nsmequities_drop_asciidrop_v2_1.replaced_token.dissect(buffer, index, packet, parent)

  -- Separator 4: 1 byte separator, stepped over
  index = index + 1

  -- Buy Sell: Alpha
  index, buy_sell = nasdaq_nsmequities_drop_asciidrop_v2_1.buy_sell.dissect(buffer, index, packet, parent)

  -- Separator 5: 1 byte separator, stepped over
  index = index + 1

  -- Shares: Numeric
  index, shares = nasdaq_nsmequities_drop_asciidrop_v2_1.shares.dissect(buffer, index, packet, parent)

  -- Separator 6: 1 byte separator, stepped over
  index = index + 1

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_drop_asciidrop_v2_1.stock.dissect(buffer, index, packet, parent)

  -- Separator 7: 1 byte separator, stepped over
  index = index + 1

  -- Price: Numeric
  index, price = nasdaq_nsmequities_drop_asciidrop_v2_1.price.dissect(buffer, index, packet, parent)

  -- Separator 8: 1 byte separator, stepped over
  index = index + 1

  -- Firm: Alpha
  index, firm = nasdaq_nsmequities_drop_asciidrop_v2_1.firm.dissect(buffer, index, packet, parent)

  -- Separator 9: 1 byte separator, stepped over
  index = index + 1

  -- Reference: Numeric
  index, reference = nasdaq_nsmequities_drop_asciidrop_v2_1.reference.dissect(buffer, index, packet, parent)

  -- Separator 10: 1 byte separator, stepped over
  index = index + 1

  -- Time In Force: Numeric
  index, time_in_force = nasdaq_nsmequities_drop_asciidrop_v2_1.time_in_force.dissect(buffer, index, packet, parent)

  -- Separator 11: 1 byte separator, stepped over
  index = index + 1

  -- Capacity: Alpha
  index, capacity = nasdaq_nsmequities_drop_asciidrop_v2_1.capacity.dissect(buffer, index, packet, parent)

  -- Separator 12: 1 byte separator, stepped over
  index = index + 1

  -- Liquidity Code: Alpha
  index, liquidity_code = nasdaq_nsmequities_drop_asciidrop_v2_1.liquidity_code.dissect(buffer, index, packet, parent)

  -- Separator 13: 1 byte separator, stepped over
  index = index + 1

  -- Clearing Code: Alpha
  index, clearing_code = nasdaq_nsmequities_drop_asciidrop_v2_1.clearing_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Accepted Message
nasdaq_nsmequities_drop_asciidrop_v2_1.new_order_accepted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.new_order_accepted_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_drop_asciidrop_v2_1.new_order_accepted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_drop_asciidrop_v2_1.new_order_accepted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_drop_asciidrop_v2_1.new_order_accepted_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Branch

nasdaq_nsmequities_drop_asciidrop_v2_1.message = {}

-- Dispatch: Message
nasdaq_nsmequities_drop_asciidrop_v2_1.message.dispatch = {
  ["A"] = nasdaq_nsmequities_drop_asciidrop_v2_1.new_order_accepted_message.dissect,
  ["E"] = nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_executed_message.dissect,
  ["X"] = nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_canceled_message.dissect,
  ["B"] = nasdaq_nsmequities_drop_asciidrop_v2_1.previous_execution_broken_message.dissect,
  ["U"] = nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_replaced_message.dissect,
  ["Y"] = nasdaq_nsmequities_drop_asciidrop_v2_1.existing_order_cancelled_aiq_message.dissect,
}

-- Dissect: Message
nasdaq_nsmequities_drop_asciidrop_v2_1.message.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_nsmequities_drop_asciidrop_v2_1.message.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Time Stamp and Type opening every Drop message line

nasdaq_nsmequities_drop_asciidrop_v2_1.message_header = {}

-- Size: Message Header
nasdaq_nsmequities_drop_asciidrop_v2_1.message_header.size =
  nasdaq_nsmequities_drop_asciidrop_v2_1.time_stamp.size + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.comma.size + 
  nasdaq_nsmequities_drop_asciidrop_v2_1.message_type.size

-- Display: Message Header
nasdaq_nsmequities_drop_asciidrop_v2_1.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_nsmequities_drop_asciidrop_v2_1.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Stamp: 9 Byte Ascii String
  index, time_stamp = nasdaq_nsmequities_drop_asciidrop_v2_1.time_stamp.dissect(buffer, index, packet, parent)

  -- Comma: 1 Byte Ascii String
  index, comma = nasdaq_nsmequities_drop_asciidrop_v2_1.comma.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 6 values
  index, message_type = nasdaq_nsmequities_drop_asciidrop_v2_1.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_nsmequities_drop_asciidrop_v2_1.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.message_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_drop_asciidrop_v2_1.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_drop_asciidrop_v2_1.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_drop_asciidrop_v2_1.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Frame: A fixed length, comma delimited, CR/LF terminated Drop message line

nasdaq_nsmequities_drop_asciidrop_v2_1.frame = {}

-- Display: Frame
nasdaq_nsmequities_drop_asciidrop_v2_1.frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Frame
nasdaq_nsmequities_drop_asciidrop_v2_1.frame.fields = function(buffer, offset, packet, parent, size_of_frame)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = nasdaq_nsmequities_drop_asciidrop_v2_1.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Message: Runtime Type with 6 branches
  index = nasdaq_nsmequities_drop_asciidrop_v2_1.message.dissect(buffer, index, packet, parent, message_type)

  -- Cr: 1 Byte Unsigned Fixed Width Integer Static
  index, cr = nasdaq_nsmequities_drop_asciidrop_v2_1.cr.dissect(buffer, index, packet, parent)

  -- Lf: 1 Byte Unsigned Fixed Width Integer Static
  index, lf = nasdaq_nsmequities_drop_asciidrop_v2_1.lf.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Frame
nasdaq_nsmequities_drop_asciidrop_v2_1.frame.dissect = function(buffer, offset, packet, parent, size_of_frame)
  local index = offset + size_of_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.fields.frame, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_nsmequities_drop_asciidrop_v2_1.frame.fields, bounded, offset, packet, parent, size_of_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.experts.undecoded, "Frame does not decode within its "..size_of_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_drop_asciidrop_v2_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Frame reads "..(failure - offset).." of its "..size_of_frame.." bytes")
    end
    tree.set_len(parent, size_of_frame)
    local display = nasdaq_nsmequities_drop_asciidrop_v2_1.frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_nsmequities_drop_asciidrop_v2_1.frame.fields, bounded, offset, packet, parent, size_of_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1.experts.undecoded, "Frame does not decode within its "..size_of_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_drop_asciidrop_v2_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Frame reads "..(failure - offset).." of its "..size_of_frame.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Frame
local frame_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- A message runs to the first terminator byte: scan for it
  local terminator = 10
  local current = 0
  while current < remaining and buffer(index + current, 1):uint() ~= terminator do
    current = current + 1
  end

  -- The terminator is not in the bytes available yet: ask for one more segment
  if current >= remaining then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- The message includes the terminator byte it ends on
  current = current + 1

  return remaining, current
end

-- ***********************************************************************
-- Line: Drop line session: a run of CR/LF terminated lines

nasdaq_nsmequities_drop_asciidrop_v2_1.line = {}

-- Verify required size of Tcp packet
nasdaq_nsmequities_drop_asciidrop_v2_1.line.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nsmequities_drop_asciidrop_v2_1.message_header.size
end

-- Dissect Line
nasdaq_nsmequities_drop_asciidrop_v2_1.line.dissect = function(buffer, packet, parent)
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
      index = nasdaq_nsmequities_drop_asciidrop_v2_1.frame.dissect(frame, index, packet, parent, size_of_frame)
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
function omi_nasdaq_nsmequities_drop_asciidrop_v2_1.init()
end

-- Dissector for Nasdaq NsmEquities Drop AsciiDrop 2.1
function omi_nasdaq_nsmequities_drop_asciidrop_v2_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_nsmequities_drop_asciidrop_v2_1.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_nsmequities_drop_asciidrop_v2_1, buffer(), omi_nasdaq_nsmequities_drop_asciidrop_v2_1.description, "("..buffer:len().." Bytes)")
  return nasdaq_nsmequities_drop_asciidrop_v2_1.line.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Line: would its message dispatch accept this frame?
nasdaq_nsmequities_drop_asciidrop_v2_1.line.fingerprint = function(buffer)
  if buffer:len() < 11 then
    return false
  end

  local message_type = buffer(10, 1):string()

  -- New Order Accepted Message
  if message_type == "A" then
    return true
  end

  -- Existing Order Executed Message
  if message_type == "E" then
    return true
  end

  -- Existing Order Canceled Message
  if message_type == "X" then
    return true
  end

  -- Previous Execution Broken Message
  if message_type == "B" then
    return true
  end

  -- Existing Order Replaced Message
  if message_type == "U" then
    return true
  end

  -- Existing Order Cancelled Aiq Message
  if message_type == "Y" then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NsmEquities Drop AsciiDrop 2.1 (Tcp)
local function omi_nasdaq_nsmequities_drop_asciidrop_v2_1_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nsmequities_drop_asciidrop_v2_1.line.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp line message dispatch
  if not nasdaq_nsmequities_drop_asciidrop_v2_1.line.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nsmequities_drop_asciidrop_v2_1
  omi_nasdaq_nsmequities_drop_asciidrop_v2_1.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nasdaq NsmEquities Drop AsciiDrop 2.1
omi_nasdaq_nsmequities_drop_asciidrop_v2_1:register_heuristic("tcp", omi_nasdaq_nsmequities_drop_asciidrop_v2_1_tcp_acceptor_heuristic)

-- Register Nasdaq NsmEquities Drop AsciiDrop 2.1 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_nsmequities_drop_asciidrop_v2_1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 2.1
--   Date: Monday, February 29, 2016
--   Specification: drop_210.pdf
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
