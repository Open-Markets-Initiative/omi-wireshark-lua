-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- NseIndia NseCd MtbtNdal Tbt 6.5 Protocol
local omi_nseindia_nsecd_mtbtndal_tbt_v6_5 = Proto("Omi.NseIndia.NseCd.MtbtNdal.Tbt.v6.5", "NseIndia NseCd MtbtNdal Tbt 6.5")

-- Protocol table
local nseindia_nsecd_mtbtndal_tbt_v6_5 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- NseIndia NseCd MtbtNdal Tbt 6.5 Fields
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.buy_order_id = ProtoField.new("Buy Order Id", "nseindia.nsecd.mtbtndal.tbt.v6.5.buyorderid", ftypes.DOUBLE, nil, nil, nil, "Day Unique Order Reference Number for Buy-Side Order")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.last_sequence_no = ProtoField.new("Last Sequence No", "nseindia.nsecd.mtbtndal.tbt.v6.5.lastsequenceno", ftypes.INT32, nil, nil, nil, "Last sent data sequence no. of the Stream")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.message_length = ProtoField.new("Message Length", "nseindia.nsecd.mtbtndal.tbt.v6.5.messagelength", ftypes.INT16, nil, nil, nil, "Total size of the packet including Stream Header and Stream Data [2, Short]")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.message_type = ProtoField.new("Message Type", "nseindia.nsecd.mtbtndal.tbt.v6.5.messagetype", ftypes.STRING, nil, nil, nil, "cMsgType. Code identifying message type [1, Char]")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.order_id = ProtoField.new("Order Id", "nseindia.nsecd.mtbtndal.tbt.v6.5.orderid", ftypes.DOUBLE, nil, nil, nil, "Day Unique Order Reference Number")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.order_type = ProtoField.new("Order Type", "nseindia.nsecd.mtbtndal.tbt.v6.5.ordertype", ftypes.STRING, nil, nil, nil, "Order Type Values")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.price = ProtoField.new("Price", "nseindia.nsecd.mtbtndal.tbt.v6.5.price", ftypes.DOUBLE, nil, nil, nil, "Price of the order (In Paise)")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.quantity = ProtoField.new("Quantity", "nseindia.nsecd.mtbtndal.tbt.v6.5.quantity", ftypes.INT32, nil, nil, nil, "Quantity of the order")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.sell_order_id = ProtoField.new("Sell Order Id", "nseindia.nsecd.mtbtndal.tbt.v6.5.sellorderid", ftypes.DOUBLE, nil, nil, nil, "Day Unique Order Reference Number for Sell-Side Order")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.sequence_number = ProtoField.new("Sequence Number", "nseindia.nsecd.mtbtndal.tbt.v6.5.sequencenumber", ftypes.UINT32, nil, nil, nil, "Sequence number of the packet for this Stream Id. For Equity Derivative (FO) segment, this field is unsigned int [4, Uint]")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.stream_id = ProtoField.new("Stream Id", "nseindia.nsecd.mtbtndal.tbt.v6.5.streamid", ftypes.INT16, nil, nil, nil, "Identifies a particular stream [2, Short]")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.timestamp_utc = ProtoField.new("Timestamp", "nseindia.nsecd.mtbtndal.tbt.v6.5.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time in nanoseconds from 01-Jan-1980 00:00:00")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.timestamp = ProtoField.new("Timestamp", "nseindia.nsecd.mtbtndal.tbt.v6.5.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time in nanoseconds from 01-Jan-1980 00:00:00")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.token = ProtoField.new("Token", "nseindia.nsecd.mtbtndal.tbt.v6.5.token", ftypes.INT32, nil, nil, nil, "Unique Contract Identifier")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.trade_price = ProtoField.new("Trade Price", "nseindia.nsecd.mtbtndal.tbt.v6.5.tradeprice", ftypes.DOUBLE, nil, nil, nil, "Trade Price (In Paise)")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.trade_quantity = ProtoField.new("Trade Quantity", "nseindia.nsecd.mtbtndal.tbt.v6.5.tradequantity", ftypes.INT32)

-- NseIndia NseCd MtbtNdal Tbt 6.5 Framing
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.message = ProtoField.new("Message", "nseindia.nsecd.mtbtndal.tbt.v6.5.message", ftypes.STRING, nil, nil, nil, "STREAM_DATA. First field is always Message Type and must be read/interpreted first.")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.packet = ProtoField.new("Packet", "nseindia.nsecd.mtbtndal.tbt.v6.5.packet", ftypes.STRING, nil, nil, nil, "Mtbt Udp Packet. One STREAM_DATA message per packet.")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.stream_header = ProtoField.new("Stream Header", "nseindia.nsecd.mtbtndal.tbt.v6.5.streamheader", ftypes.STRING, nil, nil, nil, "STREAM_HEADER")

-- NseIndia NseCd MtbtNdal 6.5 Application Messages
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "nseindia.nsecd.mtbtndal.tbt.v6.5.heartbeatmessage", ftypes.STRING, nil, nil, nil, "Sent when there is no data available for a few seconds, on all Streams. The sequence number field in the Stream Header will have the value 0 (zero) for this message.")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.new_order_message = ProtoField.new("New Order Message", "nseindia.nsecd.mtbtndal.tbt.v6.5.newordermessage", ftypes.STRING, nil, nil, nil, "For every new order request, this message is sent.")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.new_spread_order_message = ProtoField.new("New Spread Order Message", "nseindia.nsecd.mtbtndal.tbt.v6.5.newspreadordermessage", ftypes.STRING, nil, nil, nil, "CD segment only. For every new spread order request, this message is sent.")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.order_cancellation_message = ProtoField.new("Order Cancellation Message", "nseindia.nsecd.mtbtndal.tbt.v6.5.ordercancellationmessage", ftypes.STRING, nil, nil, nil, "For every order cancellation request, this message is sent.")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.order_modification_message = ProtoField.new("Order Modification Message", "nseindia.nsecd.mtbtndal.tbt.v6.5.ordermodificationmessage", ftypes.STRING, nil, nil, nil, "For every order modification request, this message is sent.")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.spread_order_cancellation_message = ProtoField.new("Spread Order Cancellation Message", "nseindia.nsecd.mtbtndal.tbt.v6.5.spreadordercancellationmessage", ftypes.STRING, nil, nil, nil, "CD segment only. For every spread order cancellation request, this message is sent.")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.spread_order_modification_message = ProtoField.new("Spread Order Modification Message", "nseindia.nsecd.mtbtndal.tbt.v6.5.spreadordermodificationmessage", ftypes.STRING, nil, nil, nil, "CD segment only. For every spread order modification request, this message is sent.")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.spread_trade_message = ProtoField.new("Spread Trade Message", "nseindia.nsecd.mtbtndal.tbt.v6.5.spreadtrademessage", ftypes.STRING, nil, nil, nil, "CD segment only. Sent whenever a spread order in the order book gets executed fully or partially. Either Buy Order ID or Sell Order ID can be zero, in which case that Order ID should be ignored.")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.trade_cancel_message = ProtoField.new("Trade Cancel Message", "nseindia.nsecd.mtbtndal.tbt.v6.5.tradecancelmessage", ftypes.STRING, nil, nil, nil, "CM segment only. Sent whenever a Trade gets cancelled. Both the Order IDs will have value as zero in this message.")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.trade_message = ProtoField.new("Trade Message", "nseindia.nsecd.mtbtndal.tbt.v6.5.trademessage", ftypes.STRING, nil, nil, nil, "Sent whenever an order in the order book gets executed fully or partially. Either Buy Order ID or Sell Order ID can be zero, in which case that Order ID should be ignored.")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nseindia_nsecd_mtbtndal_tbt_v6_5.experts.undecoded = ProtoExpert.new("nseindia.nsecd.mtbtndal.tbt.v6.5.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.experts.trailing_bytes = ProtoExpert.new("nseindia.nsecd.mtbtndal.tbt.v6.5.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.experts.message_type_unknown = ProtoExpert.new("nseindia.nsecd.mtbtndal.tbt.v6.5.messagetypeunknown", "Message Type names nothing Payload dissects", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- NseIndia NseCd MtbtNdal Tbt 6.5 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 },
  { 3, "DateTime Asia/Kolkata", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp_format = 3

-- Offset of the source's zone from utc in seconds, as the reader states it
nseindia_nsecd_mtbtndal_tbt_v6_5.zone_offset = 0


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- NseIndia NseCd MtbtNdal Tbt 6.5 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.sequences = true

-- Register NseIndia NseCd MtbtNdal Tbt 6.5 Show Options
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nseindia_nsecd_mtbtndal_tbt_v6_5.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)
omi_nseindia_nsecd_mtbtndal_tbt_v6_5.prefs.zone_offset = Pref.string("Asia/Kolkata Utc Offset", "", "Offset of Asia/Kolkata from Utc, as +HH:MM. This protocol names that zone and not its offset: stated here, a time kept on its clock reads as an instant, and an instant reads on its clock")

-- Handle changed preferences
function omi_nseindia_nsecd_mtbtndal_tbt_v6_5.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nseindia_nsecd_mtbtndal_tbt_v6_5.prefs.show_application_messages then
    show.application_messages = omi_nseindia_nsecd_mtbtndal_tbt_v6_5.prefs.show_application_messages
  end
  if show.headers ~= omi_nseindia_nsecd_mtbtndal_tbt_v6_5.prefs.show_headers then
    show.headers = omi_nseindia_nsecd_mtbtndal_tbt_v6_5.prefs.show_headers
  end
  if show.structs ~= omi_nseindia_nsecd_mtbtndal_tbt_v6_5.prefs.show_structs then
    show.structs = omi_nseindia_nsecd_mtbtndal_tbt_v6_5.prefs.show_structs
  end
  if show.sequences ~= omi_nseindia_nsecd_mtbtndal_tbt_v6_5.prefs.show_sequences then
    show.sequences = omi_nseindia_nsecd_mtbtndal_tbt_v6_5.prefs.show_sequences
  end
  if nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp_format ~= omi_nseindia_nsecd_mtbtndal_tbt_v6_5.prefs.timestamp_format then
    nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp_format = omi_nseindia_nsecd_mtbtndal_tbt_v6_5.prefs.timestamp_format
  end
  local sign, hours, minutes = string.match(omi_nseindia_nsecd_mtbtndal_tbt_v6_5.prefs.zone_offset, "^%s*([+-]?)(%d%d?):?(%d?%d?)%s*$")

  nseindia_nsecd_mtbtndal_tbt_v6_5.zone_offset = 0

  if hours then
    nseindia_nsecd_mtbtndal_tbt_v6_5.zone_offset = tonumber(hours) * 3600 + (tonumber(minutes) or 0) * 60
  end

  if sign == "-" then
    nseindia_nsecd_mtbtndal_tbt_v6_5.zone_offset = -nseindia_nsecd_mtbtndal_tbt_v6_5.zone_offset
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
-- Protocol Conversation State
-----------------------------------------------------------------------

-- State, keyed by src/dst tuple
nseindia_nsecd_mtbtndal_tbt_v6_5.conversation = {}
nseindia_nsecd_mtbtndal_tbt_v6_5.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
nseindia_nsecd_mtbtndal_tbt_v6_5.stream_frame = nil
nseindia_nsecd_mtbtndal_tbt_v6_5.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
nseindia_nsecd_mtbtndal_tbt_v6_5.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nseindia_nsecd_mtbtndal_tbt_v6_5.conversation.data = function(packet)
  local key = nseindia_nsecd_mtbtndal_tbt_v6_5.conversation.key(packet)
  local data = nseindia_nsecd_mtbtndal_tbt_v6_5.conversation.flows[key]
  if data == nil then
    data = { sequence = { next = nil, frames = {} } }
    nseindia_nsecd_mtbtndal_tbt_v6_5.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nseindia_nsecd_mtbtndal_tbt_v6_5.conversation.current = nil


-----------------------------------------------------------------------
-- Protocol Functions
-----------------------------------------------------------------------


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- NseIndia NseCd MtbtNdal Tbt 6.5 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Buy Order Id: Day Unique Order Reference Number for Buy-Side Order

nseindia_nsecd_mtbtndal_tbt_v6_5.buy_order_id = {}

-- Size: Buy Order Id
nseindia_nsecd_mtbtndal_tbt_v6_5.buy_order_id.size = 8

-- Parse: Buy Order Id
nseindia_nsecd_mtbtndal_tbt_v6_5.buy_order_id.parse = TvbRange.le_float

-- Display: Buy Order Id
nseindia_nsecd_mtbtndal_tbt_v6_5.buy_order_id.display = function(value)
  return "Buy Order Id: "..string.format("%.0f", value)
end

-- Dissect: Buy Order Id
nseindia_nsecd_mtbtndal_tbt_v6_5.buy_order_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecd_mtbtndal_tbt_v6_5.buy_order_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsecd_mtbtndal_tbt_v6_5.buy_order_id.parse(range)
  local display = nseindia_nsecd_mtbtndal_tbt_v6_5.buy_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.buy_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Sequence No: Last sent data sequence no. of the Stream

nseindia_nsecd_mtbtndal_tbt_v6_5.last_sequence_no = {}

-- Size: Last Sequence No
nseindia_nsecd_mtbtndal_tbt_v6_5.last_sequence_no.size = 4

-- Parse: Last Sequence No
nseindia_nsecd_mtbtndal_tbt_v6_5.last_sequence_no.parse = TvbRange.le_int

-- Display: Last Sequence No
nseindia_nsecd_mtbtndal_tbt_v6_5.last_sequence_no.display = function(value)
  return "Last Sequence No: "..value
end

-- Dissect: Last Sequence No
nseindia_nsecd_mtbtndal_tbt_v6_5.last_sequence_no.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecd_mtbtndal_tbt_v6_5.last_sequence_no.size
  local range = buffer(offset, length)
  local value = nseindia_nsecd_mtbtndal_tbt_v6_5.last_sequence_no.parse(range)
  local display = nseindia_nsecd_mtbtndal_tbt_v6_5.last_sequence_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.last_sequence_no, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Total size of the packet including Stream Header and Stream Data [2, Short]

nseindia_nsecd_mtbtndal_tbt_v6_5.message_length = {}

-- Size: Message Length
nseindia_nsecd_mtbtndal_tbt_v6_5.message_length.size = 2

-- Parse: Message Length
nseindia_nsecd_mtbtndal_tbt_v6_5.message_length.parse = TvbRange.le_int

-- Display: Message Length
nseindia_nsecd_mtbtndal_tbt_v6_5.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nseindia_nsecd_mtbtndal_tbt_v6_5.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecd_mtbtndal_tbt_v6_5.message_length.size
  local range = buffer(offset, length)
  local value = nseindia_nsecd_mtbtndal_tbt_v6_5.message_length.parse(range)
  local display = nseindia_nsecd_mtbtndal_tbt_v6_5.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: cMsgType. Code identifying message type [1, Char]

nseindia_nsecd_mtbtndal_tbt_v6_5.message_type = {}

-- Size: Message Type
nseindia_nsecd_mtbtndal_tbt_v6_5.message_type.size = 1

-- Parse: Message Type
nseindia_nsecd_mtbtndal_tbt_v6_5.message_type.parse = TvbRange.string

-- Display: Message Type
nseindia_nsecd_mtbtndal_tbt_v6_5.message_type.labels = {
  ["N"] = "Message Type: New Order Message (N)",
  ["M"] = "Message Type: Order Modification Message (M)",
  ["X"] = "Message Type: Order Cancellation Message (X)",
  ["T"] = "Message Type: Trade Message (T)",
  ["G"] = "Message Type: New Spread Order Message (G)",
  ["H"] = "Message Type: Spread Order Modification Message (H)",
  ["J"] = "Message Type: Spread Order Cancellation Message (J)",
  ["K"] = "Message Type: Spread Trade Message (K)",
  ["C"] = "Message Type: Trade Cancel Message (C)",
  ["Z"] = "Message Type: Heartbeat Message (Z)",
}

nseindia_nsecd_mtbtndal_tbt_v6_5.message_type.display = function(value)
  return nseindia_nsecd_mtbtndal_tbt_v6_5.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nseindia_nsecd_mtbtndal_tbt_v6_5.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecd_mtbtndal_tbt_v6_5.message_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsecd_mtbtndal_tbt_v6_5.message_type.parse(range)
  local display = nseindia_nsecd_mtbtndal_tbt_v6_5.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: Day Unique Order Reference Number

nseindia_nsecd_mtbtndal_tbt_v6_5.order_id = {}

-- Size: Order Id
nseindia_nsecd_mtbtndal_tbt_v6_5.order_id.size = 8

-- Parse: Order Id
nseindia_nsecd_mtbtndal_tbt_v6_5.order_id.parse = TvbRange.le_float

-- Display: Order Id
nseindia_nsecd_mtbtndal_tbt_v6_5.order_id.display = function(value)
  return "Order Id: "..string.format("%.0f", value)
end

-- Dissect: Order Id
nseindia_nsecd_mtbtndal_tbt_v6_5.order_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecd_mtbtndal_tbt_v6_5.order_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsecd_mtbtndal_tbt_v6_5.order_id.parse(range)
  local display = nseindia_nsecd_mtbtndal_tbt_v6_5.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Type: Order Type Values

nseindia_nsecd_mtbtndal_tbt_v6_5.order_type = {}

-- Size: Order Type
nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.size = 1

-- Parse: Order Type
nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.parse = TvbRange.string

-- Display: Order Type
nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.labels = {
  ["B"] = "Order Type: Buy Order (B)",
  ["S"] = "Order Type: Sell Order (S)",
}

nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.display = function(value)
  return nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.parse(range)
  local display = nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.order_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Price of the order (In Paise)

nseindia_nsecd_mtbtndal_tbt_v6_5.price = {}

-- Size: Price
nseindia_nsecd_mtbtndal_tbt_v6_5.price.size = 4

-- Parse: Price
nseindia_nsecd_mtbtndal_tbt_v6_5.price.parse = TvbRange.le_int

-- Display: Price
nseindia_nsecd_mtbtndal_tbt_v6_5.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nseindia_nsecd_mtbtndal_tbt_v6_5.price.translate = function(raw)
  return raw/10000000
end

-- Dissect: Price
nseindia_nsecd_mtbtndal_tbt_v6_5.price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecd_mtbtndal_tbt_v6_5.price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecd_mtbtndal_tbt_v6_5.price.parse(range)
  local value = nseindia_nsecd_mtbtndal_tbt_v6_5.price.translate(raw)
  local display = nseindia_nsecd_mtbtndal_tbt_v6_5.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity: Quantity of the order

nseindia_nsecd_mtbtndal_tbt_v6_5.quantity = {}

-- Size: Quantity
nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.size = 4

-- Parse: Quantity
nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.parse = TvbRange.le_int

-- Display: Quantity
nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.parse(range)
  local display = nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sell Order Id: Day Unique Order Reference Number for Sell-Side Order

nseindia_nsecd_mtbtndal_tbt_v6_5.sell_order_id = {}

-- Size: Sell Order Id
nseindia_nsecd_mtbtndal_tbt_v6_5.sell_order_id.size = 8

-- Parse: Sell Order Id
nseindia_nsecd_mtbtndal_tbt_v6_5.sell_order_id.parse = TvbRange.le_float

-- Display: Sell Order Id
nseindia_nsecd_mtbtndal_tbt_v6_5.sell_order_id.display = function(value)
  return "Sell Order Id: "..string.format("%.0f", value)
end

-- Dissect: Sell Order Id
nseindia_nsecd_mtbtndal_tbt_v6_5.sell_order_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecd_mtbtndal_tbt_v6_5.sell_order_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsecd_mtbtndal_tbt_v6_5.sell_order_id.parse(range)
  local display = nseindia_nsecd_mtbtndal_tbt_v6_5.sell_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.sell_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: Sequence number of the packet for this Stream Id. For Equity Derivative (FO)
-- segment, this field is unsigned int [4, Uint]

nseindia_nsecd_mtbtndal_tbt_v6_5.sequence_number = {}

-- Size: Sequence Number
nseindia_nsecd_mtbtndal_tbt_v6_5.sequence_number.size = 4

-- Parse: Sequence Number
nseindia_nsecd_mtbtndal_tbt_v6_5.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
nseindia_nsecd_mtbtndal_tbt_v6_5.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nseindia_nsecd_mtbtndal_tbt_v6_5.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecd_mtbtndal_tbt_v6_5.sequence_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecd_mtbtndal_tbt_v6_5.sequence_number.parse(range)
  local display = nseindia_nsecd_mtbtndal_tbt_v6_5.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stream Id: Identifies a particular stream [2, Short]

nseindia_nsecd_mtbtndal_tbt_v6_5.stream_id = {}

-- Size: Stream Id
nseindia_nsecd_mtbtndal_tbt_v6_5.stream_id.size = 2

-- Parse: Stream Id
nseindia_nsecd_mtbtndal_tbt_v6_5.stream_id.parse = TvbRange.le_int

-- Display: Stream Id
nseindia_nsecd_mtbtndal_tbt_v6_5.stream_id.display = function(value)
  return "Stream Id: "..value
end

-- Dissect: Stream Id
nseindia_nsecd_mtbtndal_tbt_v6_5.stream_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecd_mtbtndal_tbt_v6_5.stream_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsecd_mtbtndal_tbt_v6_5.stream_id.parse(range)
  local display = nseindia_nsecd_mtbtndal_tbt_v6_5.stream_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.stream_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp: Time in nanoseconds from 01-Jan-1980 00:00:00

nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp = {}

-- Size: Timestamp
nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.size = 8

-- Parse: Timestamp
nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.parse = TvbRange.le_int64

-- Dissect: Timestamp
nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.size
  local range = buffer(offset, length)
  local value = nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.timestamp
  if nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp_format == 3 then field = omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.timestamp_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = (value / UInt64(1000000000)):tonumber() + 315532800
  local nanos = (value % UInt64(1000000000)):tonumber()

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, nanos))
    item:set_text("Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", seconds)..string.format("%09d", nanos).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecd_mtbtndal_tbt_v6_5.zone_offset, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Token: Unique Contract Identifier

nseindia_nsecd_mtbtndal_tbt_v6_5.token = {}

-- Size: Token
nseindia_nsecd_mtbtndal_tbt_v6_5.token.size = 4

-- Parse: Token
nseindia_nsecd_mtbtndal_tbt_v6_5.token.parse = TvbRange.le_int

-- Display: Token
nseindia_nsecd_mtbtndal_tbt_v6_5.token.display = function(value)
  return "Token: "..value
end

-- Dissect: Token
nseindia_nsecd_mtbtndal_tbt_v6_5.token.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecd_mtbtndal_tbt_v6_5.token.size
  local range = buffer(offset, length)
  local value = nseindia_nsecd_mtbtndal_tbt_v6_5.token.parse(range)
  local display = nseindia_nsecd_mtbtndal_tbt_v6_5.token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.token, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Price: Trade Price (In Paise)

nseindia_nsecd_mtbtndal_tbt_v6_5.trade_price = {}

-- Size: Trade Price
nseindia_nsecd_mtbtndal_tbt_v6_5.trade_price.size = 4

-- Parse: Trade Price
nseindia_nsecd_mtbtndal_tbt_v6_5.trade_price.parse = TvbRange.le_int

-- Display: Trade Price
nseindia_nsecd_mtbtndal_tbt_v6_5.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
nseindia_nsecd_mtbtndal_tbt_v6_5.trade_price.translate = function(raw)
  return raw/10000000
end

-- Dissect: Trade Price
nseindia_nsecd_mtbtndal_tbt_v6_5.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecd_mtbtndal_tbt_v6_5.trade_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecd_mtbtndal_tbt_v6_5.trade_price.parse(range)
  local value = nseindia_nsecd_mtbtndal_tbt_v6_5.trade_price.translate(raw)
  local display = nseindia_nsecd_mtbtndal_tbt_v6_5.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.trade_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Quantity

nseindia_nsecd_mtbtndal_tbt_v6_5.trade_quantity = {}

-- Size: Trade Quantity
nseindia_nsecd_mtbtndal_tbt_v6_5.trade_quantity.size = 4

-- Parse: Trade Quantity
nseindia_nsecd_mtbtndal_tbt_v6_5.trade_quantity.parse = TvbRange.le_int

-- Display: Trade Quantity
nseindia_nsecd_mtbtndal_tbt_v6_5.trade_quantity.display = function(value)
  return "Trade Quantity: "..value
end

-- Dissect: Trade Quantity
nseindia_nsecd_mtbtndal_tbt_v6_5.trade_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecd_mtbtndal_tbt_v6_5.trade_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nsecd_mtbtndal_tbt_v6_5.trade_quantity.parse(range)
  local display = nseindia_nsecd_mtbtndal_tbt_v6_5.trade_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.trade_quantity, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect NseIndia NseCd MtbtNdal Tbt 6.5
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Heartbeat Message: Sent when there is no data available for a few seconds, on all Streams. The
-- sequence number field in the Stream Header will have the value 0 (zero) for this message.

nseindia_nsecd_mtbtndal_tbt_v6_5.heartbeat_message = {}

-- Size: Heartbeat Message
nseindia_nsecd_mtbtndal_tbt_v6_5.heartbeat_message.size =
  nseindia_nsecd_mtbtndal_tbt_v6_5.last_sequence_no.size

-- Display: Heartbeat Message
nseindia_nsecd_mtbtndal_tbt_v6_5.heartbeat_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Message
nseindia_nsecd_mtbtndal_tbt_v6_5.heartbeat_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Sequence No: INT
  index, last_sequence_no = nseindia_nsecd_mtbtndal_tbt_v6_5.last_sequence_no.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Message
nseindia_nsecd_mtbtndal_tbt_v6_5.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.heartbeat_message, buffer(offset, 0))
    local index = nseindia_nsecd_mtbtndal_tbt_v6_5.heartbeat_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecd_mtbtndal_tbt_v6_5.heartbeat_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecd_mtbtndal_tbt_v6_5.heartbeat_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Cancel Message: CM segment only. Sent whenever a Trade gets cancelled. Both the Order IDs
-- will have value as zero in this message.

nseindia_nsecd_mtbtndal_tbt_v6_5.trade_cancel_message = {}

-- Size: Trade Cancel Message
nseindia_nsecd_mtbtndal_tbt_v6_5.trade_cancel_message.size =
  nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.buy_order_id.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.sell_order_id.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.token.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.trade_price.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.trade_quantity.size

-- Display: Trade Cancel Message
nseindia_nsecd_mtbtndal_tbt_v6_5.trade_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Message
nseindia_nsecd_mtbtndal_tbt_v6_5.trade_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: LONG
  index, timestamp = nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.dissect(buffer, index, packet, parent)

  -- Buy Order Id: DOUBLE
  index, buy_order_id = nseindia_nsecd_mtbtndal_tbt_v6_5.buy_order_id.dissect(buffer, index, packet, parent)

  -- Sell Order Id: DOUBLE
  index, sell_order_id = nseindia_nsecd_mtbtndal_tbt_v6_5.sell_order_id.dissect(buffer, index, packet, parent)

  -- Token: INT
  index, token = nseindia_nsecd_mtbtndal_tbt_v6_5.token.dissect(buffer, index, packet, parent)

  -- Trade Price: INT
  index, trade_price = nseindia_nsecd_mtbtndal_tbt_v6_5.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Quantity: INT
  index, trade_quantity = nseindia_nsecd_mtbtndal_tbt_v6_5.trade_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Message
nseindia_nsecd_mtbtndal_tbt_v6_5.trade_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.trade_cancel_message, buffer(offset, 0))
    local index = nseindia_nsecd_mtbtndal_tbt_v6_5.trade_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecd_mtbtndal_tbt_v6_5.trade_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecd_mtbtndal_tbt_v6_5.trade_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Spread Trade Message: CD segment only. Sent whenever a spread order in the order book gets
-- executed fully or partially. Either Buy Order ID or Sell Order ID can be zero, in which case that
-- Order ID should be ignored.

nseindia_nsecd_mtbtndal_tbt_v6_5.spread_trade_message = {}

-- Size: Spread Trade Message
nseindia_nsecd_mtbtndal_tbt_v6_5.spread_trade_message.size =
  nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.buy_order_id.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.sell_order_id.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.token.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.trade_price.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.size

-- Display: Spread Trade Message
nseindia_nsecd_mtbtndal_tbt_v6_5.spread_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spread Trade Message
nseindia_nsecd_mtbtndal_tbt_v6_5.spread_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: LONG
  index, timestamp = nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.dissect(buffer, index, packet, parent)

  -- Buy Order Id: DOUBLE
  index, buy_order_id = nseindia_nsecd_mtbtndal_tbt_v6_5.buy_order_id.dissect(buffer, index, packet, parent)

  -- Sell Order Id: DOUBLE
  index, sell_order_id = nseindia_nsecd_mtbtndal_tbt_v6_5.sell_order_id.dissect(buffer, index, packet, parent)

  -- Token: INT
  index, token = nseindia_nsecd_mtbtndal_tbt_v6_5.token.dissect(buffer, index, packet, parent)

  -- Trade Price: INT
  index, trade_price = nseindia_nsecd_mtbtndal_tbt_v6_5.trade_price.dissect(buffer, index, packet, parent)

  -- Quantity: INT
  index, quantity = nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spread Trade Message
nseindia_nsecd_mtbtndal_tbt_v6_5.spread_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.spread_trade_message, buffer(offset, 0))
    local index = nseindia_nsecd_mtbtndal_tbt_v6_5.spread_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecd_mtbtndal_tbt_v6_5.spread_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecd_mtbtndal_tbt_v6_5.spread_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Spread Order Cancellation Message: CD segment only. For every spread order cancellation request,
-- this message is sent.

nseindia_nsecd_mtbtndal_tbt_v6_5.spread_order_cancellation_message = {}

-- Size: Spread Order Cancellation Message
nseindia_nsecd_mtbtndal_tbt_v6_5.spread_order_cancellation_message.size =
  nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.order_id.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.token.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.price.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.size

-- Display: Spread Order Cancellation Message
nseindia_nsecd_mtbtndal_tbt_v6_5.spread_order_cancellation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spread Order Cancellation Message
nseindia_nsecd_mtbtndal_tbt_v6_5.spread_order_cancellation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: LONG
  index, timestamp = nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: DOUBLE
  index, order_id = nseindia_nsecd_mtbtndal_tbt_v6_5.order_id.dissect(buffer, index, packet, parent)

  -- Token: INT
  index, token = nseindia_nsecd_mtbtndal_tbt_v6_5.token.dissect(buffer, index, packet, parent)

  -- Order Type: CHAR
  index, order_type = nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.dissect(buffer, index, packet, parent)

  -- Price: INT
  index, price = nseindia_nsecd_mtbtndal_tbt_v6_5.price.dissect(buffer, index, packet, parent)

  -- Quantity: INT
  index, quantity = nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spread Order Cancellation Message
nseindia_nsecd_mtbtndal_tbt_v6_5.spread_order_cancellation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.spread_order_cancellation_message, buffer(offset, 0))
    local index = nseindia_nsecd_mtbtndal_tbt_v6_5.spread_order_cancellation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecd_mtbtndal_tbt_v6_5.spread_order_cancellation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecd_mtbtndal_tbt_v6_5.spread_order_cancellation_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Spread Order Modification Message: CD segment only. For every spread order modification request,
-- this message is sent.

nseindia_nsecd_mtbtndal_tbt_v6_5.spread_order_modification_message = {}

-- Size: Spread Order Modification Message
nseindia_nsecd_mtbtndal_tbt_v6_5.spread_order_modification_message.size =
  nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.order_id.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.token.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.price.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.size

-- Display: Spread Order Modification Message
nseindia_nsecd_mtbtndal_tbt_v6_5.spread_order_modification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spread Order Modification Message
nseindia_nsecd_mtbtndal_tbt_v6_5.spread_order_modification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: LONG
  index, timestamp = nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: DOUBLE
  index, order_id = nseindia_nsecd_mtbtndal_tbt_v6_5.order_id.dissect(buffer, index, packet, parent)

  -- Token: INT
  index, token = nseindia_nsecd_mtbtndal_tbt_v6_5.token.dissect(buffer, index, packet, parent)

  -- Order Type: CHAR
  index, order_type = nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.dissect(buffer, index, packet, parent)

  -- Price: INT
  index, price = nseindia_nsecd_mtbtndal_tbt_v6_5.price.dissect(buffer, index, packet, parent)

  -- Quantity: INT
  index, quantity = nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spread Order Modification Message
nseindia_nsecd_mtbtndal_tbt_v6_5.spread_order_modification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.spread_order_modification_message, buffer(offset, 0))
    local index = nseindia_nsecd_mtbtndal_tbt_v6_5.spread_order_modification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecd_mtbtndal_tbt_v6_5.spread_order_modification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecd_mtbtndal_tbt_v6_5.spread_order_modification_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Spread Order Message: CD segment only. For every new spread order request, this message is
-- sent.

nseindia_nsecd_mtbtndal_tbt_v6_5.new_spread_order_message = {}

-- Size: New Spread Order Message
nseindia_nsecd_mtbtndal_tbt_v6_5.new_spread_order_message.size =
  nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.order_id.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.token.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.price.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.size

-- Display: New Spread Order Message
nseindia_nsecd_mtbtndal_tbt_v6_5.new_spread_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Spread Order Message
nseindia_nsecd_mtbtndal_tbt_v6_5.new_spread_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: LONG
  index, timestamp = nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: DOUBLE
  index, order_id = nseindia_nsecd_mtbtndal_tbt_v6_5.order_id.dissect(buffer, index, packet, parent)

  -- Token: INT
  index, token = nseindia_nsecd_mtbtndal_tbt_v6_5.token.dissect(buffer, index, packet, parent)

  -- Order Type: CHAR
  index, order_type = nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.dissect(buffer, index, packet, parent)

  -- Price: INT
  index, price = nseindia_nsecd_mtbtndal_tbt_v6_5.price.dissect(buffer, index, packet, parent)

  -- Quantity: INT
  index, quantity = nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Spread Order Message
nseindia_nsecd_mtbtndal_tbt_v6_5.new_spread_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.new_spread_order_message, buffer(offset, 0))
    local index = nseindia_nsecd_mtbtndal_tbt_v6_5.new_spread_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecd_mtbtndal_tbt_v6_5.new_spread_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecd_mtbtndal_tbt_v6_5.new_spread_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Message: Sent whenever an order in the order book gets executed fully or partially. Either
-- Buy Order ID or Sell Order ID can be zero, in which case that Order ID should be ignored.

nseindia_nsecd_mtbtndal_tbt_v6_5.trade_message = {}

-- Size: Trade Message
nseindia_nsecd_mtbtndal_tbt_v6_5.trade_message.size =
  nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.buy_order_id.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.sell_order_id.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.token.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.trade_price.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.trade_quantity.size

-- Display: Trade Message
nseindia_nsecd_mtbtndal_tbt_v6_5.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
nseindia_nsecd_mtbtndal_tbt_v6_5.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: LONG
  index, timestamp = nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.dissect(buffer, index, packet, parent)

  -- Buy Order Id: DOUBLE
  index, buy_order_id = nseindia_nsecd_mtbtndal_tbt_v6_5.buy_order_id.dissect(buffer, index, packet, parent)

  -- Sell Order Id: DOUBLE
  index, sell_order_id = nseindia_nsecd_mtbtndal_tbt_v6_5.sell_order_id.dissect(buffer, index, packet, parent)

  -- Token: INT
  index, token = nseindia_nsecd_mtbtndal_tbt_v6_5.token.dissect(buffer, index, packet, parent)

  -- Trade Price: INT
  index, trade_price = nseindia_nsecd_mtbtndal_tbt_v6_5.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Quantity: INT
  index, trade_quantity = nseindia_nsecd_mtbtndal_tbt_v6_5.trade_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
nseindia_nsecd_mtbtndal_tbt_v6_5.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.trade_message, buffer(offset, 0))
    local index = nseindia_nsecd_mtbtndal_tbt_v6_5.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecd_mtbtndal_tbt_v6_5.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecd_mtbtndal_tbt_v6_5.trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Cancellation Message: For every order cancellation request, this message is sent.

nseindia_nsecd_mtbtndal_tbt_v6_5.order_cancellation_message = {}

-- Size: Order Cancellation Message
nseindia_nsecd_mtbtndal_tbt_v6_5.order_cancellation_message.size =
  nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.order_id.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.token.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.price.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.size

-- Display: Order Cancellation Message
nseindia_nsecd_mtbtndal_tbt_v6_5.order_cancellation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancellation Message
nseindia_nsecd_mtbtndal_tbt_v6_5.order_cancellation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: LONG
  index, timestamp = nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: DOUBLE
  index, order_id = nseindia_nsecd_mtbtndal_tbt_v6_5.order_id.dissect(buffer, index, packet, parent)

  -- Token: INT
  index, token = nseindia_nsecd_mtbtndal_tbt_v6_5.token.dissect(buffer, index, packet, parent)

  -- Order Type: CHAR
  index, order_type = nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.dissect(buffer, index, packet, parent)

  -- Price: INT
  index, price = nseindia_nsecd_mtbtndal_tbt_v6_5.price.dissect(buffer, index, packet, parent)

  -- Quantity: INT
  index, quantity = nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancellation Message
nseindia_nsecd_mtbtndal_tbt_v6_5.order_cancellation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.order_cancellation_message, buffer(offset, 0))
    local index = nseindia_nsecd_mtbtndal_tbt_v6_5.order_cancellation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecd_mtbtndal_tbt_v6_5.order_cancellation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecd_mtbtndal_tbt_v6_5.order_cancellation_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Modification Message: For every order modification request, this message is sent.

nseindia_nsecd_mtbtndal_tbt_v6_5.order_modification_message = {}

-- Size: Order Modification Message
nseindia_nsecd_mtbtndal_tbt_v6_5.order_modification_message.size =
  nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.order_id.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.token.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.price.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.size

-- Display: Order Modification Message
nseindia_nsecd_mtbtndal_tbt_v6_5.order_modification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modification Message
nseindia_nsecd_mtbtndal_tbt_v6_5.order_modification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: LONG
  index, timestamp = nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: DOUBLE
  index, order_id = nseindia_nsecd_mtbtndal_tbt_v6_5.order_id.dissect(buffer, index, packet, parent)

  -- Token: INT
  index, token = nseindia_nsecd_mtbtndal_tbt_v6_5.token.dissect(buffer, index, packet, parent)

  -- Order Type: CHAR
  index, order_type = nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.dissect(buffer, index, packet, parent)

  -- Price: INT
  index, price = nseindia_nsecd_mtbtndal_tbt_v6_5.price.dissect(buffer, index, packet, parent)

  -- Quantity: INT
  index, quantity = nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Modification Message
nseindia_nsecd_mtbtndal_tbt_v6_5.order_modification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.order_modification_message, buffer(offset, 0))
    local index = nseindia_nsecd_mtbtndal_tbt_v6_5.order_modification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecd_mtbtndal_tbt_v6_5.order_modification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecd_mtbtndal_tbt_v6_5.order_modification_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Order Message: For every new order request, this message is sent.

nseindia_nsecd_mtbtndal_tbt_v6_5.new_order_message = {}

-- Size: New Order Message
nseindia_nsecd_mtbtndal_tbt_v6_5.new_order_message.size =
  nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.order_id.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.token.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.price.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.size

-- Display: New Order Message
nseindia_nsecd_mtbtndal_tbt_v6_5.new_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Message
nseindia_nsecd_mtbtndal_tbt_v6_5.new_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: LONG
  index, timestamp = nseindia_nsecd_mtbtndal_tbt_v6_5.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: DOUBLE
  index, order_id = nseindia_nsecd_mtbtndal_tbt_v6_5.order_id.dissect(buffer, index, packet, parent)

  -- Token: INT
  index, token = nseindia_nsecd_mtbtndal_tbt_v6_5.token.dissect(buffer, index, packet, parent)

  -- Order Type: CHAR
  index, order_type = nseindia_nsecd_mtbtndal_tbt_v6_5.order_type.dissect(buffer, index, packet, parent)

  -- Price: INT
  index, price = nseindia_nsecd_mtbtndal_tbt_v6_5.price.dissect(buffer, index, packet, parent)

  -- Quantity: INT
  index, quantity = nseindia_nsecd_mtbtndal_tbt_v6_5.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Message
nseindia_nsecd_mtbtndal_tbt_v6_5.new_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.new_order_message, buffer(offset, 0))
    local index = nseindia_nsecd_mtbtndal_tbt_v6_5.new_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecd_mtbtndal_tbt_v6_5.new_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecd_mtbtndal_tbt_v6_5.new_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

nseindia_nsecd_mtbtndal_tbt_v6_5.payload = {}

-- Dispatch: Payload
nseindia_nsecd_mtbtndal_tbt_v6_5.payload.dispatch = {
  ["N"] = nseindia_nsecd_mtbtndal_tbt_v6_5.new_order_message.dissect,
  ["M"] = nseindia_nsecd_mtbtndal_tbt_v6_5.order_modification_message.dissect,
  ["X"] = nseindia_nsecd_mtbtndal_tbt_v6_5.order_cancellation_message.dissect,
  ["T"] = nseindia_nsecd_mtbtndal_tbt_v6_5.trade_message.dissect,
  ["G"] = nseindia_nsecd_mtbtndal_tbt_v6_5.new_spread_order_message.dissect,
  ["H"] = nseindia_nsecd_mtbtndal_tbt_v6_5.spread_order_modification_message.dissect,
  ["J"] = nseindia_nsecd_mtbtndal_tbt_v6_5.spread_order_cancellation_message.dissect,
  ["K"] = nseindia_nsecd_mtbtndal_tbt_v6_5.spread_trade_message.dissect,
  ["C"] = nseindia_nsecd_mtbtndal_tbt_v6_5.trade_cancel_message.dissect,
  ["Z"] = nseindia_nsecd_mtbtndal_tbt_v6_5.heartbeat_message.dissect,
}

-- Dissect: Payload
nseindia_nsecd_mtbtndal_tbt_v6_5.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nseindia_nsecd_mtbtndal_tbt_v6_5.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message: STREAM_DATA. First field is always Message Type and must be read/interpreted first.

nseindia_nsecd_mtbtndal_tbt_v6_5.message = {}

-- Display: Message
nseindia_nsecd_mtbtndal_tbt_v6_5.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nseindia_nsecd_mtbtndal_tbt_v6_5.message.fields = function(buffer, offset, packet, parent, size_of_message)
  local index = offset

  -- Message Type: Char
  index, message_type = nseindia_nsecd_mtbtndal_tbt_v6_5.message_type.dissect(buffer, index, packet, parent)

  -- Dependency for Payload
  local end_of_payload = offset + size_of_message

  -- Payload: Runtime Type with 10 branches
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Payload: Runtime Type with 10 branches
    index = nseindia_nsecd_mtbtndal_tbt_v6_5.payload.dissect(buffer, index, packet, parent, message_type)

    -- Stop where the entry's dispatch names nothing it dissects
    if index <= start_of_entry then
      parent:add_proto_expert_info(omi_nseindia_nsecd_mtbtndal_tbt_v6_5.experts.message_type_unknown, "Message Type "..tostring(message_type).." names nothing Payload dissects")
      break
    end
  end

  return index
end

-- Dissect: Message
nseindia_nsecd_mtbtndal_tbt_v6_5.message.dissect = function(buffer, offset, packet, parent, size_of_message)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(nseindia_nsecd_mtbtndal_tbt_v6_5.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nseindia_nsecd_mtbtndal_tbt_v6_5.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = nseindia_nsecd_mtbtndal_tbt_v6_5.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nseindia_nsecd_mtbtndal_tbt_v6_5.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nseindia_nsecd_mtbtndal_tbt_v6_5.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Stream Header: STREAM_HEADER

nseindia_nsecd_mtbtndal_tbt_v6_5.stream_header = {}

-- Size: Stream Header
nseindia_nsecd_mtbtndal_tbt_v6_5.stream_header.size =
  nseindia_nsecd_mtbtndal_tbt_v6_5.message_length.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.stream_id.size + 
  nseindia_nsecd_mtbtndal_tbt_v6_5.sequence_number.size

-- Display: Stream Header
nseindia_nsecd_mtbtndal_tbt_v6_5.stream_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stream Header
nseindia_nsecd_mtbtndal_tbt_v6_5.stream_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: Short
  index, message_length = nseindia_nsecd_mtbtndal_tbt_v6_5.message_length.dissect(buffer, index, packet, parent)

  -- Stream Id: Short
  index, stream_id = nseindia_nsecd_mtbtndal_tbt_v6_5.stream_id.dissect(buffer, index, packet, parent)

  -- Sequence Number: Uint
  index, sequence_number = nseindia_nsecd_mtbtndal_tbt_v6_5.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stream Header
nseindia_nsecd_mtbtndal_tbt_v6_5.stream_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5.fields.stream_header, buffer(offset, 0))
    local index = nseindia_nsecd_mtbtndal_tbt_v6_5.stream_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecd_mtbtndal_tbt_v6_5.stream_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecd_mtbtndal_tbt_v6_5.stream_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Mtbt Udp Packet. One STREAM_DATA message per packet.

nseindia_nsecd_mtbtndal_tbt_v6_5.packet = {}

-- Verify required size of Udp packet
nseindia_nsecd_mtbtndal_tbt_v6_5.packet.requiredsize = function(buffer)
  return buffer:len() >= nseindia_nsecd_mtbtndal_tbt_v6_5.stream_header.size
end

-- Dissect Packet
nseindia_nsecd_mtbtndal_tbt_v6_5.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Stream Header: Struct of 3 fields
  index, stream_header = nseindia_nsecd_mtbtndal_tbt_v6_5.stream_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Length
  local message_length = buffer(index - 8, 2):le_int()

  -- Runtime Size Of: Message
  local size_of_message = message_length - 8

  -- Message: Struct of 2 fields
  index, message = nseindia_nsecd_mtbtndal_tbt_v6_5.message.dissect(buffer, index, packet, parent, size_of_message)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nseindia_nsecd_mtbtndal_tbt_v6_5.init()
end

-- Dissector for NseIndia NseCd MtbtNdal Tbt 6.5
function omi_nseindia_nsecd_mtbtndal_tbt_v6_5.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nseindia_nsecd_mtbtndal_tbt_v6_5.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nseindia_nsecd_mtbtndal_tbt_v6_5, buffer(), omi_nseindia_nsecd_mtbtndal_tbt_v6_5.description, "("..buffer:len().." Bytes)")
  return nseindia_nsecd_mtbtndal_tbt_v6_5.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for NseIndia NseCd MtbtNdal Tbt 6.5 (Udp)
local function omi_nseindia_nsecd_mtbtndal_tbt_v6_5_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nseindia_nsecd_mtbtndal_tbt_v6_5.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nseindia_nsecd_mtbtndal_tbt_v6_5
  omi_nseindia_nsecd_mtbtndal_tbt_v6_5.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for NseIndia NseCd MtbtNdal Tbt 6.5
omi_nseindia_nsecd_mtbtndal_tbt_v6_5:register_heuristic("udp", omi_nseindia_nsecd_mtbtndal_tbt_v6_5_udp_heuristic)

-- Register NseIndia NseCd MtbtNdal Tbt 6.5 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nseindia_nsecd_mtbtndal_tbt_v6_5)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Stock Exchange of India Ltd
--   Version: 6.5
--   Date: Monday, August 3, 2026
--   Specification: Realtime_CM_CD_TBT_ver_6.5.pdf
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
