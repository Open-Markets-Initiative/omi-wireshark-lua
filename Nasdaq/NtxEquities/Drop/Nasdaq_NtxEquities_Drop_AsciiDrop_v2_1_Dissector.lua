-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NtxEquities Drop AsciiDrop 2.1 Protocol
local omi_nasdaq_ntxequities_drop_asciidrop_v2_1 = Proto("Omi.Nasdaq.NtxEquities.Drop.AsciiDrop.v2.1", "Nasdaq NtxEquities Drop AsciiDrop 2.1")

-- Protocol table
local nasdaq_ntxequities_drop_asciidrop_v2_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NtxEquities Drop AsciiDrop 2.1 Fields
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.buy_sell = ProtoField.new("Buy Sell", "nasdaq.ntxequities.drop.asciidrop.v2.1.buysell", ftypes.STRING, nil, nil, nil, "The side of the trade executed.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.capacity = ProtoField.new("Capacity", "nasdaq.ntxequities.drop.asciidrop.v2.1.capacity", ftypes.STRING, nil, nil, nil, "The capacity as specified by the order entry firm.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.clearing_code = ProtoField.new("Clearing Code", "nasdaq.ntxequities.drop.asciidrop.v2.1.clearingcode", ftypes.STRING, nil, nil, nil, "The clearing path this trade will take.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.comma = ProtoField.new("Comma", "nasdaq.ntxequities.drop.asciidrop.v2.1.comma", ftypes.STRING, nil, nil, nil, "Field separator")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.cr = ProtoField.new("Cr", "nasdaq.ntxequities.drop.asciidrop.v2.1.cr", ftypes.UINT8, nil, nil, nil, "Carriage return ending the line")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.firm = ProtoField.new("Firm", "nasdaq.ntxequities.drop.asciidrop.v2.1.firm", ftypes.STRING, nil, nil, nil, "The order entry firm.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.lf = ProtoField.new("Lf", "nasdaq.ntxequities.drop.asciidrop.v2.1.lf", ftypes.UINT8, nil, nil, nil, "Line feed ending the line")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.liquidity_code = ProtoField.new("Liquidity Code", "nasdaq.ntxequities.drop.asciidrop.v2.1.liquiditycode", ftypes.STRING, nil, nil, nil, "For execution messages, the liquidity code value.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.match_number = ProtoField.new("Match Number", "nasdaq.ntxequities.drop.asciidrop.v2.1.matchnumber", ftypes.UINT64, nil, nil, nil, "The match number assigned by Nasdaq to this trade. Each match consists of an execution between a buy order and a sell order.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.message_type = ProtoField.new("Message Type", "nasdaq.ntxequities.drop.asciidrop.v2.1.messagetype", ftypes.STRING, nil, nil, nil, "The event the line reports")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.price = ProtoField.new("Price", "nasdaq.ntxequities.drop.asciidrop.v2.1.price", ftypes.DOUBLE, nil, nil, nil, "For a new order accepted, the limit price of the order; for an execution, the execution price; for a cancel, the limit price of the open order.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.reference = ProtoField.new("Reference", "nasdaq.ntxequities.drop.asciidrop.v2.1.reference", ftypes.UINT64, nil, nil, nil, "The order unique reference number assigned by Nasdaq to this order.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.replaced_token = ProtoField.new("Replaced Token", "nasdaq.ntxequities.drop.asciidrop.v2.1.replacedtoken", ftypes.STRING, nil, nil, nil, "The free form Token field as specified by the order entry firm when the order was entered. Only used on a replaced message.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.shares = ProtoField.new("Shares", "nasdaq.ntxequities.drop.asciidrop.v2.1.shares", ftypes.UINT24, nil, nil, nil, "For a new order accept, the total number of shares entered; for a cancel, the incremental number of shares canceled; for an execution, the incremental number of shares executed in this trade; for a broken execution, the number of shares in the previously transmitted execution.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.source = ProtoField.new("Source", "nasdaq.ntxequities.drop.asciidrop.v2.1.source", ftypes.STRING, nil, nil, nil, "The source of the order. Typically the account of the OUCH port used to enter the order, but can also have the special value \"$PHON \" for orders received via the phone desk.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.stock = ProtoField.new("Stock", "nasdaq.ntxequities.drop.asciidrop.v2.1.stock", ftypes.STRING, nil, nil, nil, "The stock symbol.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.time_in_force = ProtoField.new("Time In Force", "nasdaq.ntxequities.drop.asciidrop.v2.1.timeinforce", ftypes.UINT64, nil, nil, nil, "On messages other than executions and breaks the Match field carries the order's Time in Force (TIF).")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.time_stamp = ProtoField.new("Time Stamp", "nasdaq.ntxequities.drop.asciidrop.v2.1.timestamp", ftypes.STRING, nil, nil, nil, "The time the event occurred, seconds past midnight Eastern with a written decimal point and three decimals (milliseconds)")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.token = ProtoField.new("Token", "nasdaq.ntxequities.drop.asciidrop.v2.1.token", ftypes.STRING, nil, nil, nil, "The free form Token field as specified by the order entry firm when the order was entered.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.user = ProtoField.new("User", "nasdaq.ntxequities.drop.asciidrop.v2.1.user", ftypes.STRING, nil, nil, nil, "The free form User field as specified by the order entry firm when the order was entered.")

-- Nasdaq NtxEquities Drop AsciiDrop 2.1 Framing
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.frame = ProtoField.new("Frame", "nasdaq.ntxequities.drop.asciidrop.v2.1.frame", ftypes.STRING, nil, nil, nil, "A fixed length, comma delimited, CR/LF terminated Drop message line")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.line = ProtoField.new("Line", "nasdaq.ntxequities.drop.asciidrop.v2.1.line", ftypes.STRING, nil, nil, nil, "Drop line session: a run of CR/LF terminated lines")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.message_header = ProtoField.new("Message Header", "nasdaq.ntxequities.drop.asciidrop.v2.1.messageheader", ftypes.STRING, nil, nil, nil, "Time Stamp and Type opening every Drop message line")

-- Nasdaq NtxEquities Drop 2.1 Application Messages
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.existing_order_canceled_message = ProtoField.new("Existing Order Canceled Message", "nasdaq.ntxequities.drop.asciidrop.v2.1.existingordercanceledmessage", ftypes.STRING, nil, nil, nil, "Existing order canceled.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.existing_order_executed_message = ProtoField.new("Existing Order Executed Message", "nasdaq.ntxequities.drop.asciidrop.v2.1.existingorderexecutedmessage", ftypes.STRING, nil, nil, nil, "Existing order executed.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.existing_order_replaced_message = ProtoField.new("Existing Order Replaced Message", "nasdaq.ntxequities.drop.asciidrop.v2.1.existingorderreplacedmessage", ftypes.STRING, nil, nil, nil, "Existing order replaced.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.new_order_accepted_message = ProtoField.new("New Order Accepted Message", "nasdaq.ntxequities.drop.asciidrop.v2.1.neworderacceptedmessage", ftypes.STRING, nil, nil, nil, "New order accepted.")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.previous_execution_broken_message = ProtoField.new("Previous Execution Broken Message", "nasdaq.ntxequities.drop.asciidrop.v2.1.previousexecutionbrokenmessage", ftypes.STRING, nil, nil, nil, "Previous execution broken.")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_ntxequities_drop_asciidrop_v2_1.experts.not_a_number = ProtoExpert.new("nasdaq.ntxequities.drop.asciidrop.v2.1.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.experts.undecoded = ProtoExpert.new("nasdaq.ntxequities.drop.asciidrop.v2.1.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.experts.trailing_bytes = ProtoExpert.new("nasdaq.ntxequities.drop.asciidrop.v2.1.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq NtxEquities Drop AsciiDrop 2.1 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.padding = false

-- Register Nasdaq NtxEquities Drop AsciiDrop 2.1 Show Options
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_ntxequities_drop_asciidrop_v2_1.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")

-- Handle changed preferences
function omi_nasdaq_ntxequities_drop_asciidrop_v2_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_ntxequities_drop_asciidrop_v2_1.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_ntxequities_drop_asciidrop_v2_1.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_ntxequities_drop_asciidrop_v2_1.prefs.show_headers then
    show.headers = omi_nasdaq_ntxequities_drop_asciidrop_v2_1.prefs.show_headers
  end
  if show.padding ~= omi_nasdaq_ntxequities_drop_asciidrop_v2_1.prefs.show_padding then
    show.padding = omi_nasdaq_ntxequities_drop_asciidrop_v2_1.prefs.show_padding
  end
  if show.structs ~= omi_nasdaq_ntxequities_drop_asciidrop_v2_1.prefs.show_structs then
    show.structs = omi_nasdaq_ntxequities_drop_asciidrop_v2_1.prefs.show_structs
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
-- Nasdaq NtxEquities Drop AsciiDrop 2.1 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Buy Sell: The side of the trade executed.

nasdaq_ntxequities_drop_asciidrop_v2_1.buy_sell = {}

-- Size: Buy Sell
nasdaq_ntxequities_drop_asciidrop_v2_1.buy_sell.size = 1

-- Parse: Buy Sell
nasdaq_ntxequities_drop_asciidrop_v2_1.buy_sell.parse = TvbRange.string

-- Display: Buy Sell
nasdaq_ntxequities_drop_asciidrop_v2_1.buy_sell.labels = {
  ["B"] = "Buy Sell: Bought (B)",
  ["S"] = "Buy Sell: Sold (S)",
  ["T"] = "Buy Sell: Sold Short (T)",
  ["E"] = "Buy Sell: Sold Short Exempt (E)",
}

nasdaq_ntxequities_drop_asciidrop_v2_1.buy_sell.display = function(value)
  return nasdaq_ntxequities_drop_asciidrop_v2_1.buy_sell.labels[value] or "Buy Sell: Unknown("..value..")"
end

-- Dissect: Buy Sell
nasdaq_ntxequities_drop_asciidrop_v2_1.buy_sell.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_1.buy_sell.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_1.buy_sell.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_1.buy_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.buy_sell, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Capacity: The capacity as specified by the order entry firm.

nasdaq_ntxequities_drop_asciidrop_v2_1.capacity = {}

-- Size: Capacity
nasdaq_ntxequities_drop_asciidrop_v2_1.capacity.size = 1

-- Parse: Capacity
nasdaq_ntxequities_drop_asciidrop_v2_1.capacity.parse = TvbRange.string

-- Display: Capacity
nasdaq_ntxequities_drop_asciidrop_v2_1.capacity.labels = {
  ["A"] = "Capacity: Agency (A)",
  ["P"] = "Capacity: Principal (P)",
  ["R"] = "Capacity: Riskless (R)",
}

nasdaq_ntxequities_drop_asciidrop_v2_1.capacity.display = function(value)
  return nasdaq_ntxequities_drop_asciidrop_v2_1.capacity.labels[value] or "Capacity: Unknown("..value..")"
end

-- Dissect: Capacity
nasdaq_ntxequities_drop_asciidrop_v2_1.capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_1.capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_1.capacity.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_1.capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clearing Code: The clearing path this trade will take.

nasdaq_ntxequities_drop_asciidrop_v2_1.clearing_code = {}

-- Size: Clearing Code
nasdaq_ntxequities_drop_asciidrop_v2_1.clearing_code.size = 1

-- Parse: Clearing Code
nasdaq_ntxequities_drop_asciidrop_v2_1.clearing_code.parse = TvbRange.string

-- Display: Clearing Code
nasdaq_ntxequities_drop_asciidrop_v2_1.clearing_code.labels = {
  ["Q"] = "Clearing Code: Qsr (Q)",
}

nasdaq_ntxequities_drop_asciidrop_v2_1.clearing_code.display = function(value)
  return nasdaq_ntxequities_drop_asciidrop_v2_1.clearing_code.labels[value] or "Clearing Code: Unknown("..value..")"
end

-- Dissect: Clearing Code
nasdaq_ntxequities_drop_asciidrop_v2_1.clearing_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_1.clearing_code.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_1.clearing_code.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_1.clearing_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.clearing_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Comma: Field separator

nasdaq_ntxequities_drop_asciidrop_v2_1.comma = {}

-- Size: Comma
nasdaq_ntxequities_drop_asciidrop_v2_1.comma.size = 1

-- Parse: Comma
nasdaq_ntxequities_drop_asciidrop_v2_1.comma.parse = TvbRange.string

-- Display: Comma
nasdaq_ntxequities_drop_asciidrop_v2_1.comma.display = function(value)
  return "Comma: "..value
end

-- Dissect: Comma
nasdaq_ntxequities_drop_asciidrop_v2_1.comma.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_1.comma.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_1.comma.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_1.comma.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.comma, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cr: Carriage return ending the line

nasdaq_ntxequities_drop_asciidrop_v2_1.cr = {}

-- Size: Cr
nasdaq_ntxequities_drop_asciidrop_v2_1.cr.size = 1

-- Parse: Cr
nasdaq_ntxequities_drop_asciidrop_v2_1.cr.parse = TvbRange.uint

-- Display: Cr
nasdaq_ntxequities_drop_asciidrop_v2_1.cr.display = function(value)
  if value == 13 then
    return "Cr: Carriage Return (13)"
  end

  return "Cr: Unknown("..value..")"
end

-- Dissect: Cr
nasdaq_ntxequities_drop_asciidrop_v2_1.cr.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_1.cr.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_1.cr.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_1.cr.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.cr, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Firm: The order entry firm.

nasdaq_ntxequities_drop_asciidrop_v2_1.firm = {}

-- Size: Firm
nasdaq_ntxequities_drop_asciidrop_v2_1.firm.size = 4

-- Display: Firm
nasdaq_ntxequities_drop_asciidrop_v2_1.firm.display = function(value)
  return "Firm: "..value
end

-- Dissect: Firm
nasdaq_ntxequities_drop_asciidrop_v2_1.firm.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_1.firm.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxequities_drop_asciidrop_v2_1.firm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.firm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lf: Line feed ending the line

nasdaq_ntxequities_drop_asciidrop_v2_1.lf = {}

-- Size: Lf
nasdaq_ntxequities_drop_asciidrop_v2_1.lf.size = 1

-- Parse: Lf
nasdaq_ntxequities_drop_asciidrop_v2_1.lf.parse = TvbRange.uint

-- Display: Lf
nasdaq_ntxequities_drop_asciidrop_v2_1.lf.display = function(value)
  if value == 10 then
    return "Lf: Line Feed (10)"
  end

  return "Lf: Unknown("..value..")"
end

-- Dissect: Lf
nasdaq_ntxequities_drop_asciidrop_v2_1.lf.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_1.lf.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_1.lf.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_1.lf.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.lf, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity Code: For execution messages, the liquidity code value.

nasdaq_ntxequities_drop_asciidrop_v2_1.liquidity_code = {}

-- Size: Liquidity Code
nasdaq_ntxequities_drop_asciidrop_v2_1.liquidity_code.size = 1

-- Parse: Liquidity Code
nasdaq_ntxequities_drop_asciidrop_v2_1.liquidity_code.parse = TvbRange.string

-- Display: Liquidity Code
nasdaq_ntxequities_drop_asciidrop_v2_1.liquidity_code.labels = {
  ["A"] = "Liquidity Code: Added Liquidity (A)",
  ["R"] = "Liquidity Code: Reduced Liquidity (R)",
  ["J"] = "Liquidity Code: Non Displayed And Added Liquidity (J)",
  ["X"] = "Liquidity Code: Routed (X)",
  ["D"] = "Liquidity Code: Dot Routed (D)",
  ["F"] = "Liquidity Code: Opening Trade On Nyse (F)",
  ["G"] = "Liquidity Code: On Close Order On Nyse (G)",
  ["Y"] = "Liquidity Code: Re Routed By Nyse (Y)",
  ["S"] = "Liquidity Code: Odd Lot Executions On Nyse (S)",
  ["U"] = "Liquidity Code: Added Liquidity On Nyse (U)",
  ["E"] = "Liquidity Code: Nyse Other (E)",
  ["P"] = "Liquidity Code: Routed To Psx (P)",
  ["T"] = "Liquidity Code: Opening Trade On Arca (T)",
  ["Z"] = "Liquidity Code: On Close Order On Arca (Z)",
  ["Q"] = "Liquidity Code: Routed To Nasdaq (Q)",
  ["m"] = "Liquidity Code: Removed Liquidity At A Midpoint (m)",
  ["k"] = "Liquidity Code: Added Liquidity Via A Midpoint Order (k)",
  ["j"] = "Liquidity Code: Rpi Retail Price Improving Order Provides Liquidity (j)",
  ["r"] = "Liquidity Code: Rmo Retail Order Removes Rpi Liquidity (r)",
  ["t"] = "Liquidity Code: Rmo Retail Order Removes Price Improving Non Displayed Liquidity Other Than Rpi Liquidity (t)",
  ["q"] = "Liquidity Code: Rmo Retail Order Removes Non Rpi Midpoint Liquidity (q)",
  ["7"] = "Liquidity Code: Displayed Liquidity Adding Order Improves The Nbbo (7)",
  ["8"] = "Liquidity Code: Displayed Liquidity Adding Order Sets The Bxbbo While Joining The Nbbo (8)",
  ["p"] = "Liquidity Code: Removed Price Improving Non Displayed Liquidity (p)",
  ["N"] = "Liquidity Code: Passive Midpoint Execution (N)",
}

nasdaq_ntxequities_drop_asciidrop_v2_1.liquidity_code.display = function(value)
  return nasdaq_ntxequities_drop_asciidrop_v2_1.liquidity_code.labels[value] or "Liquidity Code: Unknown("..value..")"
end

-- Dissect: Liquidity Code
nasdaq_ntxequities_drop_asciidrop_v2_1.liquidity_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_1.liquidity_code.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_1.liquidity_code.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_1.liquidity_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.liquidity_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: The match number assigned by Nasdaq to this trade. Each match consists of an
-- execution between a buy order and a sell order.

nasdaq_ntxequities_drop_asciidrop_v2_1.match_number = {}

-- Size: Match Number
nasdaq_ntxequities_drop_asciidrop_v2_1.match_number.size = 12

-- Display: Match Number
nasdaq_ntxequities_drop_asciidrop_v2_1.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
nasdaq_ntxequities_drop_asciidrop_v2_1.match_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_1.match_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.match_number, range, value, "Match Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.match_number, range, value, "Match Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_ntxequities_drop_asciidrop_v2_1.experts.not_a_number, "Match Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_ntxequities_drop_asciidrop_v2_1.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: The event the line reports

nasdaq_ntxequities_drop_asciidrop_v2_1.message_type = {}

-- Size: Message Type
nasdaq_ntxequities_drop_asciidrop_v2_1.message_type.size = 1

-- Parse: Message Type
nasdaq_ntxequities_drop_asciidrop_v2_1.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_ntxequities_drop_asciidrop_v2_1.message_type.labels = {
  ["A"] = "Message Type: New Order Accepted Message (A)",
  ["E"] = "Message Type: Existing Order Executed Message (E)",
  ["X"] = "Message Type: Existing Order Canceled Message (X)",
  ["B"] = "Message Type: Previous Execution Broken Message (B)",
  ["U"] = "Message Type: Existing Order Replaced Message (U)",
}

nasdaq_ntxequities_drop_asciidrop_v2_1.message_type.display = function(value)
  return nasdaq_ntxequities_drop_asciidrop_v2_1.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_ntxequities_drop_asciidrop_v2_1.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_1.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxequities_drop_asciidrop_v2_1.message_type.parse(range)
  local display = nasdaq_ntxequities_drop_asciidrop_v2_1.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: For a new order accepted, the limit price of the order; for an execution, the execution
-- price; for a cancel, the limit price of the open order.

nasdaq_ntxequities_drop_asciidrop_v2_1.price = {}

-- Size: Price
nasdaq_ntxequities_drop_asciidrop_v2_1.price.size = 11

-- Display: Price
nasdaq_ntxequities_drop_asciidrop_v2_1.price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, nasdaq_ntxequities_drop_asciidrop_v2_1.price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Price: No Value"
  end

  return "Price: "..text
end

-- Dissect: Price
nasdaq_ntxequities_drop_asciidrop_v2_1.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_1.price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.price, range, value, "Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_ntxequities_drop_asciidrop_v2_1.experts.not_a_number, "Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_ntxequities_drop_asciidrop_v2_1.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference: The order unique reference number assigned by Nasdaq to this order.

nasdaq_ntxequities_drop_asciidrop_v2_1.reference = {}

-- Size: Reference
nasdaq_ntxequities_drop_asciidrop_v2_1.reference.size = 12

-- Display: Reference
nasdaq_ntxequities_drop_asciidrop_v2_1.reference.display = function(value)
  return "Reference: "..value
end

-- Dissect: Reference
nasdaq_ntxequities_drop_asciidrop_v2_1.reference.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_1.reference.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.reference, range, value, "Reference: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.reference, range, value, "Reference: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_ntxequities_drop_asciidrop_v2_1.experts.not_a_number, "Reference is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_ntxequities_drop_asciidrop_v2_1.reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.reference, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Replaced Token: The free form Token field as specified by the order entry firm when the order was
-- entered. Only used on a replaced message.

nasdaq_ntxequities_drop_asciidrop_v2_1.replaced_token = {}

-- Size: Replaced Token
nasdaq_ntxequities_drop_asciidrop_v2_1.replaced_token.size = 10

-- Display: Replaced Token
nasdaq_ntxequities_drop_asciidrop_v2_1.replaced_token.display = function(value)
  return "Replaced Token: "..value
end

-- Dissect: Replaced Token
nasdaq_ntxequities_drop_asciidrop_v2_1.replaced_token.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_1.replaced_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxequities_drop_asciidrop_v2_1.replaced_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.replaced_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares: For a new order accept, the total number of shares entered; for a cancel, the incremental
-- number of shares canceled; for an execution, the incremental number of shares executed in this
-- trade; for a broken execution, the number of shares in the previously transmitted execution.

nasdaq_ntxequities_drop_asciidrop_v2_1.shares = {}

-- Size: Shares
nasdaq_ntxequities_drop_asciidrop_v2_1.shares.size = 6

-- Display: Shares
nasdaq_ntxequities_drop_asciidrop_v2_1.shares.display = function(value)
  return "Shares: "..value
end

-- Dissect: Shares
nasdaq_ntxequities_drop_asciidrop_v2_1.shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_1.shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.shares, range, value, "Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.shares, range, value, "Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_ntxequities_drop_asciidrop_v2_1.experts.not_a_number, "Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_ntxequities_drop_asciidrop_v2_1.shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source: The source of the order. Typically the account of the OUCH port used to enter the order,
-- but can also have the special value "$PHON " for orders received via the phone desk.

nasdaq_ntxequities_drop_asciidrop_v2_1.source = {}

-- Size: Source
nasdaq_ntxequities_drop_asciidrop_v2_1.source.size = 6

-- Display: Source
nasdaq_ntxequities_drop_asciidrop_v2_1.source.display = function(value)
  return "Source: "..value
end

-- Dissect: Source
nasdaq_ntxequities_drop_asciidrop_v2_1.source.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_1.source.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxequities_drop_asciidrop_v2_1.source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock: The stock symbol.

nasdaq_ntxequities_drop_asciidrop_v2_1.stock = {}

-- Size: Stock
nasdaq_ntxequities_drop_asciidrop_v2_1.stock.size = 6

-- Display: Stock
nasdaq_ntxequities_drop_asciidrop_v2_1.stock.display = function(value)
  return "Stock: "..value
end

-- Dissect: Stock
nasdaq_ntxequities_drop_asciidrop_v2_1.stock.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_1.stock.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxequities_drop_asciidrop_v2_1.stock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.stock, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time In Force: On messages other than executions and breaks the Match field carries the order's
-- Time in Force (TIF).

nasdaq_ntxequities_drop_asciidrop_v2_1.time_in_force = {}

-- Size: Time In Force
nasdaq_ntxequities_drop_asciidrop_v2_1.time_in_force.size = 12

-- Display: Time In Force
nasdaq_ntxequities_drop_asciidrop_v2_1.time_in_force.display = function(value)
  return "Time In Force: "..value
end

-- Dissect: Time In Force
nasdaq_ntxequities_drop_asciidrop_v2_1.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_1.time_in_force.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.time_in_force, range, value, "Time In Force: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.time_in_force, range, value, "Time In Force: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_ntxequities_drop_asciidrop_v2_1.experts.not_a_number, "Time In Force is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_ntxequities_drop_asciidrop_v2_1.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.time_in_force, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Stamp: The time the event occurred, seconds past midnight Eastern with a written decimal
-- point and three decimals (milliseconds)

nasdaq_ntxequities_drop_asciidrop_v2_1.time_stamp = {}

-- Size: Time Stamp
nasdaq_ntxequities_drop_asciidrop_v2_1.time_stamp.size = 9

-- Display: Time Stamp
nasdaq_ntxequities_drop_asciidrop_v2_1.time_stamp.display = function(value)
  return "Time Stamp: "..value
end

-- Dissect: Time Stamp
nasdaq_ntxequities_drop_asciidrop_v2_1.time_stamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_1.time_stamp.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_ntxequities_drop_asciidrop_v2_1.time_stamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.time_stamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Token: The free form Token field as specified by the order entry firm when the order was entered.

nasdaq_ntxequities_drop_asciidrop_v2_1.token = {}

-- Size: Token
nasdaq_ntxequities_drop_asciidrop_v2_1.token.size = 10

-- Display: Token
nasdaq_ntxequities_drop_asciidrop_v2_1.token.display = function(value)
  return "Token: "..value
end

-- Dissect: Token
nasdaq_ntxequities_drop_asciidrop_v2_1.token.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_1.token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxequities_drop_asciidrop_v2_1.token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User: The free form User field as specified by the order entry firm when the order was entered.

nasdaq_ntxequities_drop_asciidrop_v2_1.user = {}

-- Size: User
nasdaq_ntxequities_drop_asciidrop_v2_1.user.size = 4

-- Display: User
nasdaq_ntxequities_drop_asciidrop_v2_1.user.display = function(value)
  return "User: "..value
end

-- Dissect: User
nasdaq_ntxequities_drop_asciidrop_v2_1.user.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxequities_drop_asciidrop_v2_1.user.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxequities_drop_asciidrop_v2_1.user.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.user, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NtxEquities Drop AsciiDrop 2.1
-----------------------------------------------------------------------

-- ***********************************************************************
-- Existing Order Replaced Message: Existing order replaced.

nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_replaced_message = {}

-- Size: Existing Order Replaced Message
nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_replaced_message.size =
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.source.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.user.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.replaced_token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.buy_sell.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.shares.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.stock.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.price.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.firm.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.reference.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.time_in_force.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.capacity.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.liquidity_code.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.clearing_code.size

-- Display: Existing Order Replaced Message
nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_replaced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Existing Order Replaced Message
nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_replaced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Separator 1: 1 byte separator, stepped over
  index = index + 1

  -- Source: Alphanumeric
  index, source = nasdaq_ntxequities_drop_asciidrop_v2_1.source.dissect(buffer, index, packet, parent)

  -- Separator 2: 1 byte separator, stepped over
  index = index + 1

  -- User: Alphanumeric
  index, user = nasdaq_ntxequities_drop_asciidrop_v2_1.user.dissect(buffer, index, packet, parent)

  -- Separator 3: 1 byte separator, stepped over
  index = index + 1

  -- Token: Alphanumeric
  index, token = nasdaq_ntxequities_drop_asciidrop_v2_1.token.dissect(buffer, index, packet, parent)

  -- Separator 4: 1 byte separator, stepped over
  index = index + 1

  -- Replaced Token: Alphanumeric
  index, replaced_token = nasdaq_ntxequities_drop_asciidrop_v2_1.replaced_token.dissect(buffer, index, packet, parent)

  -- Separator 5: 1 byte separator, stepped over
  index = index + 1

  -- Buy Sell: Alpha
  index, buy_sell = nasdaq_ntxequities_drop_asciidrop_v2_1.buy_sell.dissect(buffer, index, packet, parent)

  -- Separator 6: 1 byte separator, stepped over
  index = index + 1

  -- Shares: Numeric
  index, shares = nasdaq_ntxequities_drop_asciidrop_v2_1.shares.dissect(buffer, index, packet, parent)

  -- Separator 7: 1 byte separator, stepped over
  index = index + 1

  -- Stock: Alpha
  index, stock = nasdaq_ntxequities_drop_asciidrop_v2_1.stock.dissect(buffer, index, packet, parent)

  -- Separator 8: 1 byte separator, stepped over
  index = index + 1

  -- Price: Numeric
  index, price = nasdaq_ntxequities_drop_asciidrop_v2_1.price.dissect(buffer, index, packet, parent)

  -- Separator 9: 1 byte separator, stepped over
  index = index + 1

  -- Firm: Alpha
  index, firm = nasdaq_ntxequities_drop_asciidrop_v2_1.firm.dissect(buffer, index, packet, parent)

  -- Separator 10: 1 byte separator, stepped over
  index = index + 1

  -- Reference: Numeric
  index, reference = nasdaq_ntxequities_drop_asciidrop_v2_1.reference.dissect(buffer, index, packet, parent)

  -- Separator 11: 1 byte separator, stepped over
  index = index + 1

  -- Time In Force: Numeric
  index, time_in_force = nasdaq_ntxequities_drop_asciidrop_v2_1.time_in_force.dissect(buffer, index, packet, parent)

  -- Separator 12: 1 byte separator, stepped over
  index = index + 1

  -- Capacity: Alpha
  index, capacity = nasdaq_ntxequities_drop_asciidrop_v2_1.capacity.dissect(buffer, index, packet, parent)

  -- Separator 13: 1 byte separator, stepped over
  index = index + 1

  -- Liquidity Code: Alpha
  index, liquidity_code = nasdaq_ntxequities_drop_asciidrop_v2_1.liquidity_code.dissect(buffer, index, packet, parent)

  -- Separator 14: 1 byte separator, stepped over
  index = index + 1

  -- Clearing Code: Alpha
  index, clearing_code = nasdaq_ntxequities_drop_asciidrop_v2_1.clearing_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Existing Order Replaced Message
nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_replaced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.existing_order_replaced_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_replaced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_replaced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_replaced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Previous Execution Broken Message: Previous execution broken.

nasdaq_ntxequities_drop_asciidrop_v2_1.previous_execution_broken_message = {}

-- Size: Previous Execution Broken Message
nasdaq_ntxequities_drop_asciidrop_v2_1.previous_execution_broken_message.size =
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.source.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.user.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.replaced_token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.buy_sell.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.shares.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.stock.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.price.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.firm.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.reference.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.match_number.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.capacity.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.liquidity_code.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.clearing_code.size

-- Display: Previous Execution Broken Message
nasdaq_ntxequities_drop_asciidrop_v2_1.previous_execution_broken_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Previous Execution Broken Message
nasdaq_ntxequities_drop_asciidrop_v2_1.previous_execution_broken_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Separator 1: 1 byte separator, stepped over
  index = index + 1

  -- Source: Alphanumeric
  index, source = nasdaq_ntxequities_drop_asciidrop_v2_1.source.dissect(buffer, index, packet, parent)

  -- Separator 2: 1 byte separator, stepped over
  index = index + 1

  -- User: Alphanumeric
  index, user = nasdaq_ntxequities_drop_asciidrop_v2_1.user.dissect(buffer, index, packet, parent)

  -- Separator 3: 1 byte separator, stepped over
  index = index + 1

  -- Token: Alphanumeric
  index, token = nasdaq_ntxequities_drop_asciidrop_v2_1.token.dissect(buffer, index, packet, parent)

  -- Separator 4: 1 byte separator, stepped over
  index = index + 1

  -- Replaced Token: Alphanumeric
  index, replaced_token = nasdaq_ntxequities_drop_asciidrop_v2_1.replaced_token.dissect(buffer, index, packet, parent)

  -- Separator 5: 1 byte separator, stepped over
  index = index + 1

  -- Buy Sell: Alpha
  index, buy_sell = nasdaq_ntxequities_drop_asciidrop_v2_1.buy_sell.dissect(buffer, index, packet, parent)

  -- Separator 6: 1 byte separator, stepped over
  index = index + 1

  -- Shares: Numeric
  index, shares = nasdaq_ntxequities_drop_asciidrop_v2_1.shares.dissect(buffer, index, packet, parent)

  -- Separator 7: 1 byte separator, stepped over
  index = index + 1

  -- Stock: Alpha
  index, stock = nasdaq_ntxequities_drop_asciidrop_v2_1.stock.dissect(buffer, index, packet, parent)

  -- Separator 8: 1 byte separator, stepped over
  index = index + 1

  -- Price: Numeric
  index, price = nasdaq_ntxequities_drop_asciidrop_v2_1.price.dissect(buffer, index, packet, parent)

  -- Separator 9: 1 byte separator, stepped over
  index = index + 1

  -- Firm: Alpha
  index, firm = nasdaq_ntxequities_drop_asciidrop_v2_1.firm.dissect(buffer, index, packet, parent)

  -- Separator 10: 1 byte separator, stepped over
  index = index + 1

  -- Reference: Numeric
  index, reference = nasdaq_ntxequities_drop_asciidrop_v2_1.reference.dissect(buffer, index, packet, parent)

  -- Separator 11: 1 byte separator, stepped over
  index = index + 1

  -- Match Number: Numeric
  index, match_number = nasdaq_ntxequities_drop_asciidrop_v2_1.match_number.dissect(buffer, index, packet, parent)

  -- Separator 12: 1 byte separator, stepped over
  index = index + 1

  -- Capacity: Alpha
  index, capacity = nasdaq_ntxequities_drop_asciidrop_v2_1.capacity.dissect(buffer, index, packet, parent)

  -- Separator 13: 1 byte separator, stepped over
  index = index + 1

  -- Liquidity Code: Alpha
  index, liquidity_code = nasdaq_ntxequities_drop_asciidrop_v2_1.liquidity_code.dissect(buffer, index, packet, parent)

  -- Separator 14: 1 byte separator, stepped over
  index = index + 1

  -- Clearing Code: Alpha
  index, clearing_code = nasdaq_ntxequities_drop_asciidrop_v2_1.clearing_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Previous Execution Broken Message
nasdaq_ntxequities_drop_asciidrop_v2_1.previous_execution_broken_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.previous_execution_broken_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_1.previous_execution_broken_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_1.previous_execution_broken_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_1.previous_execution_broken_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Existing Order Canceled Message: Existing order canceled.

nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_canceled_message = {}

-- Size: Existing Order Canceled Message
nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_canceled_message.size =
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.source.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.user.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.replaced_token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.buy_sell.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.shares.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.stock.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.price.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.firm.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.reference.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.time_in_force.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.capacity.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.liquidity_code.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.clearing_code.size

-- Display: Existing Order Canceled Message
nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_canceled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Existing Order Canceled Message
nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_canceled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Separator 1: 1 byte separator, stepped over
  index = index + 1

  -- Source: Alphanumeric
  index, source = nasdaq_ntxequities_drop_asciidrop_v2_1.source.dissect(buffer, index, packet, parent)

  -- Separator 2: 1 byte separator, stepped over
  index = index + 1

  -- User: Alphanumeric
  index, user = nasdaq_ntxequities_drop_asciidrop_v2_1.user.dissect(buffer, index, packet, parent)

  -- Separator 3: 1 byte separator, stepped over
  index = index + 1

  -- Token: Alphanumeric
  index, token = nasdaq_ntxequities_drop_asciidrop_v2_1.token.dissect(buffer, index, packet, parent)

  -- Separator 4: 1 byte separator, stepped over
  index = index + 1

  -- Replaced Token: Alphanumeric
  index, replaced_token = nasdaq_ntxequities_drop_asciidrop_v2_1.replaced_token.dissect(buffer, index, packet, parent)

  -- Separator 5: 1 byte separator, stepped over
  index = index + 1

  -- Buy Sell: Alpha
  index, buy_sell = nasdaq_ntxequities_drop_asciidrop_v2_1.buy_sell.dissect(buffer, index, packet, parent)

  -- Separator 6: 1 byte separator, stepped over
  index = index + 1

  -- Shares: Numeric
  index, shares = nasdaq_ntxequities_drop_asciidrop_v2_1.shares.dissect(buffer, index, packet, parent)

  -- Separator 7: 1 byte separator, stepped over
  index = index + 1

  -- Stock: Alpha
  index, stock = nasdaq_ntxequities_drop_asciidrop_v2_1.stock.dissect(buffer, index, packet, parent)

  -- Separator 8: 1 byte separator, stepped over
  index = index + 1

  -- Price: Numeric
  index, price = nasdaq_ntxequities_drop_asciidrop_v2_1.price.dissect(buffer, index, packet, parent)

  -- Separator 9: 1 byte separator, stepped over
  index = index + 1

  -- Firm: Alpha
  index, firm = nasdaq_ntxequities_drop_asciidrop_v2_1.firm.dissect(buffer, index, packet, parent)

  -- Separator 10: 1 byte separator, stepped over
  index = index + 1

  -- Reference: Numeric
  index, reference = nasdaq_ntxequities_drop_asciidrop_v2_1.reference.dissect(buffer, index, packet, parent)

  -- Separator 11: 1 byte separator, stepped over
  index = index + 1

  -- Time In Force: Numeric
  index, time_in_force = nasdaq_ntxequities_drop_asciidrop_v2_1.time_in_force.dissect(buffer, index, packet, parent)

  -- Separator 12: 1 byte separator, stepped over
  index = index + 1

  -- Capacity: Alpha
  index, capacity = nasdaq_ntxequities_drop_asciidrop_v2_1.capacity.dissect(buffer, index, packet, parent)

  -- Separator 13: 1 byte separator, stepped over
  index = index + 1

  -- Liquidity Code: Alpha
  index, liquidity_code = nasdaq_ntxequities_drop_asciidrop_v2_1.liquidity_code.dissect(buffer, index, packet, parent)

  -- Separator 14: 1 byte separator, stepped over
  index = index + 1

  -- Clearing Code: Alpha
  index, clearing_code = nasdaq_ntxequities_drop_asciidrop_v2_1.clearing_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Existing Order Canceled Message
nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_canceled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.existing_order_canceled_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_canceled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_canceled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_canceled_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Existing Order Executed Message: Existing order executed.

nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_executed_message = {}

-- Size: Existing Order Executed Message
nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_executed_message.size =
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.source.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.user.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.replaced_token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.buy_sell.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.shares.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.stock.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.price.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.firm.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.reference.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.match_number.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.capacity.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.liquidity_code.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.clearing_code.size

-- Display: Existing Order Executed Message
nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Existing Order Executed Message
nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Separator 1: 1 byte separator, stepped over
  index = index + 1

  -- Source: Alphanumeric
  index, source = nasdaq_ntxequities_drop_asciidrop_v2_1.source.dissect(buffer, index, packet, parent)

  -- Separator 2: 1 byte separator, stepped over
  index = index + 1

  -- User: Alphanumeric
  index, user = nasdaq_ntxequities_drop_asciidrop_v2_1.user.dissect(buffer, index, packet, parent)

  -- Separator 3: 1 byte separator, stepped over
  index = index + 1

  -- Token: Alphanumeric
  index, token = nasdaq_ntxequities_drop_asciidrop_v2_1.token.dissect(buffer, index, packet, parent)

  -- Separator 4: 1 byte separator, stepped over
  index = index + 1

  -- Replaced Token: Alphanumeric
  index, replaced_token = nasdaq_ntxequities_drop_asciidrop_v2_1.replaced_token.dissect(buffer, index, packet, parent)

  -- Separator 5: 1 byte separator, stepped over
  index = index + 1

  -- Buy Sell: Alpha
  index, buy_sell = nasdaq_ntxequities_drop_asciidrop_v2_1.buy_sell.dissect(buffer, index, packet, parent)

  -- Separator 6: 1 byte separator, stepped over
  index = index + 1

  -- Shares: Numeric
  index, shares = nasdaq_ntxequities_drop_asciidrop_v2_1.shares.dissect(buffer, index, packet, parent)

  -- Separator 7: 1 byte separator, stepped over
  index = index + 1

  -- Stock: Alpha
  index, stock = nasdaq_ntxequities_drop_asciidrop_v2_1.stock.dissect(buffer, index, packet, parent)

  -- Separator 8: 1 byte separator, stepped over
  index = index + 1

  -- Price: Numeric
  index, price = nasdaq_ntxequities_drop_asciidrop_v2_1.price.dissect(buffer, index, packet, parent)

  -- Separator 9: 1 byte separator, stepped over
  index = index + 1

  -- Firm: Alpha
  index, firm = nasdaq_ntxequities_drop_asciidrop_v2_1.firm.dissect(buffer, index, packet, parent)

  -- Separator 10: 1 byte separator, stepped over
  index = index + 1

  -- Reference: Numeric
  index, reference = nasdaq_ntxequities_drop_asciidrop_v2_1.reference.dissect(buffer, index, packet, parent)

  -- Separator 11: 1 byte separator, stepped over
  index = index + 1

  -- Match Number: Numeric
  index, match_number = nasdaq_ntxequities_drop_asciidrop_v2_1.match_number.dissect(buffer, index, packet, parent)

  -- Separator 12: 1 byte separator, stepped over
  index = index + 1

  -- Capacity: Alpha
  index, capacity = nasdaq_ntxequities_drop_asciidrop_v2_1.capacity.dissect(buffer, index, packet, parent)

  -- Separator 13: 1 byte separator, stepped over
  index = index + 1

  -- Liquidity Code: Alpha
  index, liquidity_code = nasdaq_ntxequities_drop_asciidrop_v2_1.liquidity_code.dissect(buffer, index, packet, parent)

  -- Separator 14: 1 byte separator, stepped over
  index = index + 1

  -- Clearing Code: Alpha
  index, clearing_code = nasdaq_ntxequities_drop_asciidrop_v2_1.clearing_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Existing Order Executed Message
nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.existing_order_executed_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Order Accepted Message: New order accepted.

nasdaq_ntxequities_drop_asciidrop_v2_1.new_order_accepted_message = {}

-- Size: New Order Accepted Message
nasdaq_ntxequities_drop_asciidrop_v2_1.new_order_accepted_message.size =
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.source.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.user.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.replaced_token.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.buy_sell.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.shares.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.stock.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.price.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.firm.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.reference.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.time_in_force.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.capacity.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.liquidity_code.size + 
  1 + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.clearing_code.size

-- Display: New Order Accepted Message
nasdaq_ntxequities_drop_asciidrop_v2_1.new_order_accepted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Accepted Message
nasdaq_ntxequities_drop_asciidrop_v2_1.new_order_accepted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Separator 1: 1 byte separator, stepped over
  index = index + 1

  -- Source: Alphanumeric
  index, source = nasdaq_ntxequities_drop_asciidrop_v2_1.source.dissect(buffer, index, packet, parent)

  -- Separator 2: 1 byte separator, stepped over
  index = index + 1

  -- User: Alphanumeric
  index, user = nasdaq_ntxequities_drop_asciidrop_v2_1.user.dissect(buffer, index, packet, parent)

  -- Separator 3: 1 byte separator, stepped over
  index = index + 1

  -- Token: Alphanumeric
  index, token = nasdaq_ntxequities_drop_asciidrop_v2_1.token.dissect(buffer, index, packet, parent)

  -- Separator 4: 1 byte separator, stepped over
  index = index + 1

  -- Replaced Token: Alphanumeric
  index, replaced_token = nasdaq_ntxequities_drop_asciidrop_v2_1.replaced_token.dissect(buffer, index, packet, parent)

  -- Separator 5: 1 byte separator, stepped over
  index = index + 1

  -- Buy Sell: Alpha
  index, buy_sell = nasdaq_ntxequities_drop_asciidrop_v2_1.buy_sell.dissect(buffer, index, packet, parent)

  -- Separator 6: 1 byte separator, stepped over
  index = index + 1

  -- Shares: Numeric
  index, shares = nasdaq_ntxequities_drop_asciidrop_v2_1.shares.dissect(buffer, index, packet, parent)

  -- Separator 7: 1 byte separator, stepped over
  index = index + 1

  -- Stock: Alpha
  index, stock = nasdaq_ntxequities_drop_asciidrop_v2_1.stock.dissect(buffer, index, packet, parent)

  -- Separator 8: 1 byte separator, stepped over
  index = index + 1

  -- Price: Numeric
  index, price = nasdaq_ntxequities_drop_asciidrop_v2_1.price.dissect(buffer, index, packet, parent)

  -- Separator 9: 1 byte separator, stepped over
  index = index + 1

  -- Firm: Alpha
  index, firm = nasdaq_ntxequities_drop_asciidrop_v2_1.firm.dissect(buffer, index, packet, parent)

  -- Separator 10: 1 byte separator, stepped over
  index = index + 1

  -- Reference: Numeric
  index, reference = nasdaq_ntxequities_drop_asciidrop_v2_1.reference.dissect(buffer, index, packet, parent)

  -- Separator 11: 1 byte separator, stepped over
  index = index + 1

  -- Time In Force: Numeric
  index, time_in_force = nasdaq_ntxequities_drop_asciidrop_v2_1.time_in_force.dissect(buffer, index, packet, parent)

  -- Separator 12: 1 byte separator, stepped over
  index = index + 1

  -- Capacity: Alpha
  index, capacity = nasdaq_ntxequities_drop_asciidrop_v2_1.capacity.dissect(buffer, index, packet, parent)

  -- Separator 13: 1 byte separator, stepped over
  index = index + 1

  -- Liquidity Code: Alpha
  index, liquidity_code = nasdaq_ntxequities_drop_asciidrop_v2_1.liquidity_code.dissect(buffer, index, packet, parent)

  -- Separator 14: 1 byte separator, stepped over
  index = index + 1

  -- Clearing Code: Alpha
  index, clearing_code = nasdaq_ntxequities_drop_asciidrop_v2_1.clearing_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Accepted Message
nasdaq_ntxequities_drop_asciidrop_v2_1.new_order_accepted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.new_order_accepted_message, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_1.new_order_accepted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_1.new_order_accepted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_1.new_order_accepted_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Branch

nasdaq_ntxequities_drop_asciidrop_v2_1.message = {}

-- Dispatch: Message
nasdaq_ntxequities_drop_asciidrop_v2_1.message.dispatch = {
  ["A"] = nasdaq_ntxequities_drop_asciidrop_v2_1.new_order_accepted_message.dissect,
  ["E"] = nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_executed_message.dissect,
  ["X"] = nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_canceled_message.dissect,
  ["B"] = nasdaq_ntxequities_drop_asciidrop_v2_1.previous_execution_broken_message.dissect,
  ["U"] = nasdaq_ntxequities_drop_asciidrop_v2_1.existing_order_replaced_message.dissect,
}

-- Dissect: Message
nasdaq_ntxequities_drop_asciidrop_v2_1.message.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_ntxequities_drop_asciidrop_v2_1.message.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Time Stamp and Type opening every Drop message line

nasdaq_ntxequities_drop_asciidrop_v2_1.message_header = {}

-- Size: Message Header
nasdaq_ntxequities_drop_asciidrop_v2_1.message_header.size =
  nasdaq_ntxequities_drop_asciidrop_v2_1.time_stamp.size + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.comma.size + 
  nasdaq_ntxequities_drop_asciidrop_v2_1.message_type.size

-- Display: Message Header
nasdaq_ntxequities_drop_asciidrop_v2_1.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_ntxequities_drop_asciidrop_v2_1.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Stamp: 9 Byte Ascii String
  index, time_stamp = nasdaq_ntxequities_drop_asciidrop_v2_1.time_stamp.dissect(buffer, index, packet, parent)

  -- Comma: 1 Byte Ascii String
  index, comma = nasdaq_ntxequities_drop_asciidrop_v2_1.comma.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 5 values
  index, message_type = nasdaq_ntxequities_drop_asciidrop_v2_1.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_ntxequities_drop_asciidrop_v2_1.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.message_header, buffer(offset, 0))
    local index = nasdaq_ntxequities_drop_asciidrop_v2_1.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_1.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxequities_drop_asciidrop_v2_1.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Frame: A fixed length, comma delimited, CR/LF terminated Drop message line

nasdaq_ntxequities_drop_asciidrop_v2_1.frame = {}

-- Display: Frame
nasdaq_ntxequities_drop_asciidrop_v2_1.frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Frame
nasdaq_ntxequities_drop_asciidrop_v2_1.frame.fields = function(buffer, offset, packet, parent, size_of_frame)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = nasdaq_ntxequities_drop_asciidrop_v2_1.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Message: Runtime Type with 5 branches
  index = nasdaq_ntxequities_drop_asciidrop_v2_1.message.dissect(buffer, index, packet, parent, message_type)

  -- Cr: 1 Byte Unsigned Fixed Width Integer Static
  index, cr = nasdaq_ntxequities_drop_asciidrop_v2_1.cr.dissect(buffer, index, packet, parent)

  -- Lf: 1 Byte Unsigned Fixed Width Integer Static
  index, lf = nasdaq_ntxequities_drop_asciidrop_v2_1.lf.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Frame
nasdaq_ntxequities_drop_asciidrop_v2_1.frame.dissect = function(buffer, offset, packet, parent, size_of_frame)
  local index = offset + size_of_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.fields.frame, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_ntxequities_drop_asciidrop_v2_1.frame.fields, bounded, offset, packet, parent, size_of_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.experts.undecoded, "Frame does not decode within its "..size_of_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_ntxequities_drop_asciidrop_v2_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Frame reads "..(failure - offset).." of its "..size_of_frame.." bytes")
    end
    tree.set_len(parent, size_of_frame)
    local display = nasdaq_ntxequities_drop_asciidrop_v2_1.frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_ntxequities_drop_asciidrop_v2_1.frame.fields, bounded, offset, packet, parent, size_of_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1.experts.undecoded, "Frame does not decode within its "..size_of_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_ntxequities_drop_asciidrop_v2_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Frame reads "..(failure - offset).." of its "..size_of_frame.." bytes")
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

nasdaq_ntxequities_drop_asciidrop_v2_1.line = {}

-- Verify required size of Tcp packet
nasdaq_ntxequities_drop_asciidrop_v2_1.line.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_ntxequities_drop_asciidrop_v2_1.message_header.size
end

-- Dissect Line
nasdaq_ntxequities_drop_asciidrop_v2_1.line.dissect = function(buffer, packet, parent)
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
      index = nasdaq_ntxequities_drop_asciidrop_v2_1.frame.dissect(frame, index, packet, parent, size_of_frame)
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
function omi_nasdaq_ntxequities_drop_asciidrop_v2_1.init()
end

-- Dissector for Nasdaq NtxEquities Drop AsciiDrop 2.1
function omi_nasdaq_ntxequities_drop_asciidrop_v2_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_ntxequities_drop_asciidrop_v2_1.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_ntxequities_drop_asciidrop_v2_1, buffer(), omi_nasdaq_ntxequities_drop_asciidrop_v2_1.description, "("..buffer:len().." Bytes)")
  return nasdaq_ntxequities_drop_asciidrop_v2_1.line.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Line: would its message dispatch accept this frame?
nasdaq_ntxequities_drop_asciidrop_v2_1.line.fingerprint = function(buffer)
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

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NtxEquities Drop AsciiDrop 2.1 (Tcp)
local function omi_nasdaq_ntxequities_drop_asciidrop_v2_1_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_ntxequities_drop_asciidrop_v2_1.line.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp line message dispatch
  if not nasdaq_ntxequities_drop_asciidrop_v2_1.line.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_ntxequities_drop_asciidrop_v2_1
  omi_nasdaq_ntxequities_drop_asciidrop_v2_1.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nasdaq NtxEquities Drop AsciiDrop 2.1
omi_nasdaq_ntxequities_drop_asciidrop_v2_1:register_heuristic("tcp", omi_nasdaq_ntxequities_drop_asciidrop_v2_1_tcp_acceptor_heuristic)

-- Register Nasdaq NtxEquities Drop AsciiDrop 2.1 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_ntxequities_drop_asciidrop_v2_1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 2.1
--   Date: Monday, April 23, 2018
--   Specification: NQBX_DROP2.1.pdf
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
