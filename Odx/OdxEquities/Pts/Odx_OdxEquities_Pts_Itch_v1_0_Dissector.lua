-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Odx OdxEquities Pts Itch 1.0 Protocol
local omi_odx_odxequities_pts_itch_v1_0 = Proto("Omi.Odx.OdxEquities.Pts.Itch.v1.0", "Odx OdxEquities Pts Itch 1.0")

-- Protocol table
local odx_odxequities_pts_itch_v1_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Odx OdxEquities Pts Itch 1.0 Fields
omi_odx_odxequities_pts_itch_v1_0.fields.attribution = ProtoField.new("Attribution", "odx.odxequities.pts.itch.v1.0.attribution", ftypes.STRING, nil, nil, nil, "Reserved Always blank")
omi_odx_odxequities_pts_itch_v1_0.fields.buy_sell_indicator = ProtoField.new("Buy Sell Indicator", "odx.odxequities.pts.itch.v1.0.buysellindicator", ftypes.STRING, nil, nil, nil, "Side of the order Ignore if reference price message")
omi_odx_odxequities_pts_itch_v1_0.fields.executed_quantity = ProtoField.new("Executed Quantity", "odx.odxequities.pts.itch.v1.0.executedquantity", ftypes.UINT32, nil, nil, nil, "Number of shares executed")
omi_odx_odxequities_pts_itch_v1_0.fields.group = ProtoField.new("Group", "odx.odxequities.pts.itch.v1.0.group", ftypes.STRING, nil, nil, nil, "Orderbook group identifier Blank if system wide event")
omi_odx_odxequities_pts_itch_v1_0.fields.lower_price_limit = ProtoField.new("Lower Price Limit", "odx.odxequities.pts.itch.v1.0.lowerpricelimit", ftypes.DOUBLE, nil, nil, nil, "Minimum tradable price")
omi_odx_odxequities_pts_itch_v1_0.fields.match_number = ProtoField.new("Match Number", "odx.odxequities.pts.itch.v1.0.matchnumber", ftypes.UINT64, nil, nil, nil, "Reference number of the match")
omi_odx_odxequities_pts_itch_v1_0.fields.message_count = ProtoField.new("Message Count", "odx.odxequities.pts.itch.v1.0.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_odx_odxequities_pts_itch_v1_0.fields.message_length = ProtoField.new("Message Length", "odx.odxequities.pts.itch.v1.0.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_odx_odxequities_pts_itch_v1_0.fields.message_type = ProtoField.new("Message Type", "odx.odxequities.pts.itch.v1.0.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_odx_odxequities_pts_itch_v1_0.fields.nanoseconds = ProtoField.new("Nanoseconds", "odx.odxequities.pts.itch.v1.0.nanoseconds", ftypes.UINT32, nil, nil, nil, "Number of nanoseconds since last Timestamp Seconds Message")
omi_odx_odxequities_pts_itch_v1_0.fields.new_order_number = ProtoField.new("New Order Number", "odx.odxequities.pts.itch.v1.0.newordernumber", ftypes.UINT64, nil, nil, nil, "Reference number of the replaced order")
omi_odx_odxequities_pts_itch_v1_0.fields.order_number = ProtoField.new("Order Number", "odx.odxequities.pts.itch.v1.0.ordernumber", ftypes.UINT64, nil, nil, nil, "Reference number of the accepted order Zero indicates a reference price message")
omi_odx_odxequities_pts_itch_v1_0.fields.order_type = ProtoField.new("Order Type", "odx.odxequities.pts.itch.v1.0.ordertype", ftypes.STRING, nil, nil, nil, "Type of the order")
omi_odx_odxequities_pts_itch_v1_0.fields.orderbook_code = ProtoField.new("Orderbook Code", "odx.odxequities.pts.itch.v1.0.orderbookcode", ftypes.STRING, nil, nil, nil, "International Securities Identification Number (ISIN)")
omi_odx_odxequities_pts_itch_v1_0.fields.orderbook_id = ProtoField.new("Orderbook Id", "odx.odxequities.pts.itch.v1.0.orderbookid", ftypes.UINT32, nil, nil, nil, "4 digit Quick code")
omi_odx_odxequities_pts_itch_v1_0.fields.original_order_number = ProtoField.new("Original Order Number", "odx.odxequities.pts.itch.v1.0.originalordernumber", ftypes.UINT64, nil, nil, nil, "Reference number of the original order")
omi_odx_odxequities_pts_itch_v1_0.fields.price = ProtoField.new("Price", "odx.odxequities.pts.itch.v1.0.price", ftypes.DOUBLE, nil, nil, nil, "Price of the order")
omi_odx_odxequities_pts_itch_v1_0.fields.price_decimals = ProtoField.new("Price Decimals", "odx.odxequities.pts.itch.v1.0.pricedecimals", ftypes.UINT32, nil, nil, nil, "Number of decimal places in price fields Value is 1")
omi_odx_odxequities_pts_itch_v1_0.fields.price_start = ProtoField.new("Price Start", "odx.odxequities.pts.itch.v1.0.pricestart", ftypes.DOUBLE, nil, nil, nil, "Start of price range for this price tick size")
omi_odx_odxequities_pts_itch_v1_0.fields.price_tick_size = ProtoField.new("Price Tick Size", "odx.odxequities.pts.itch.v1.0.priceticksize", ftypes.DOUBLE)
omi_odx_odxequities_pts_itch_v1_0.fields.price_tick_size_table_id = ProtoField.new("Price Tick Size Table Id", "odx.odxequities.pts.itch.v1.0.priceticksizetableid", ftypes.UINT32, nil, nil, nil, "Price tick size table identifier")
omi_odx_odxequities_pts_itch_v1_0.fields.quantity = ProtoField.new("Quantity", "odx.odxequities.pts.itch.v1.0.quantity", ftypes.UINT32, nil, nil, nil, "Total number of shares added to the book Ignore if reference price message")
omi_odx_odxequities_pts_itch_v1_0.fields.round_lot_size = ProtoField.new("Round Lot Size", "odx.odxequities.pts.itch.v1.0.roundlotsize", ftypes.UINT32, nil, nil, nil, "Number of shares that represent a round lot")
omi_odx_odxequities_pts_itch_v1_0.fields.seconds = ProtoField.new("Seconds", "odx.odxequities.pts.itch.v1.0.seconds", ftypes.UINT32, nil, nil, nil, "Number of seconds since midnight")
omi_odx_odxequities_pts_itch_v1_0.fields.sequence_number = ProtoField.new("Sequence Number", "odx.odxequities.pts.itch.v1.0.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_odx_odxequities_pts_itch_v1_0.fields.session = ProtoField.new("Session", "odx.odxequities.pts.itch.v1.0.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_odx_odxequities_pts_itch_v1_0.fields.short_selling_state = ProtoField.new("Short Selling State", "odx.odxequities.pts.itch.v1.0.shortsellingstate", ftypes.STRING, nil, nil, nil, "Current short selling price restriction state")
omi_odx_odxequities_pts_itch_v1_0.fields.system_event = ProtoField.new("System Event", "odx.odxequities.pts.itch.v1.0.systemevent", ftypes.STRING, nil, nil, nil, "System event code")
omi_odx_odxequities_pts_itch_v1_0.fields.trading_state = ProtoField.new("Trading State", "odx.odxequities.pts.itch.v1.0.tradingstate", ftypes.STRING, nil, nil, nil, "Current trading state")
omi_odx_odxequities_pts_itch_v1_0.fields.upper_price_limit = ProtoField.new("Upper Price Limit", "odx.odxequities.pts.itch.v1.0.upperpricelimit", ftypes.DOUBLE, nil, nil, nil, "Maximum tradable price")

-- Odx OdxEquities Pts Itch 1.0 Framing
omi_odx_odxequities_pts_itch_v1_0.fields.message = ProtoField.new("Message", "odx.odxequities.pts.itch.v1.0.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_odx_odxequities_pts_itch_v1_0.fields.message_header = ProtoField.new("Message Header", "odx.odxequities.pts.itch.v1.0.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_odx_odxequities_pts_itch_v1_0.fields.packet = ProtoField.new("Packet", "odx.odxequities.pts.itch.v1.0.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_odx_odxequities_pts_itch_v1_0.fields.packet_header = ProtoField.new("Packet Header", "odx.odxequities.pts.itch.v1.0.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- Odx OdxEquities Pts 1.0 Session Messages
omi_odx_odxequities_pts_itch_v1_0.fields.end_of_session = ProtoField.new("End Of Session", "odx.odxequities.pts.itch.v1.0.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_odx_odxequities_pts_itch_v1_0.fields.heartbeat = ProtoField.new("Heartbeat", "odx.odxequities.pts.itch.v1.0.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- Odx OdxEquities Pts 1.0 Application Messages
omi_odx_odxequities_pts_itch_v1_0.fields.order_added_message = ProtoField.new("Order Added Message", "odx.odxequities.pts.itch.v1.0.orderaddedmessage", ftypes.STRING, nil, nil, nil, "An Order Added Message is generated each time a new order is accepted by the ODX PTS execution system")
omi_odx_odxequities_pts_itch_v1_0.fields.order_added_with_attributes_message = ProtoField.new("Order Added With Attributes Message", "odx.odxequities.pts.itch.v1.0.orderaddedwithattributesmessage", ftypes.STRING, nil, nil, nil, "An Order Added with Attributes Message is generated for orders with market specific attributes accepted by the ODX PTS execution system")
omi_odx_odxequities_pts_itch_v1_0.fields.order_deleted_message = ProtoField.new("Order Deleted Message", "odx.odxequities.pts.itch.v1.0.orderdeletedmessage", ftypes.STRING, nil, nil, nil, "An Order Deleted Message is sent whenever an order on the book is cancelled")
omi_odx_odxequities_pts_itch_v1_0.fields.order_executed_message = ProtoField.new("Order Executed Message", "odx.odxequities.pts.itch.v1.0.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "An Order Executed Message is sent whenever an order on the book is executed in whole or in part")
omi_odx_odxequities_pts_itch_v1_0.fields.order_replaced_message = ProtoField.new("Order Replaced Message", "odx.odxequities.pts.itch.v1.0.orderreplacedmessage", ftypes.STRING, nil, nil, nil, "An Order Replaced Message is sent whenever an order on the book is replaced")
omi_odx_odxequities_pts_itch_v1_0.fields.orderbook_directory_message = ProtoField.new("Orderbook Directory Message", "odx.odxequities.pts.itch.v1.0.orderbookdirectorymessage", ftypes.STRING, nil, nil, nil, "The Orderbook Directory Message is used to disseminate orderbook information for all active orderbooks")
omi_odx_odxequities_pts_itch_v1_0.fields.price_tick_size_message = ProtoField.new("Price Tick Size Message", "odx.odxequities.pts.itch.v1.0.priceticksizemessage", ftypes.STRING, nil, nil, nil, "The Price Tick Size Message is used to communicate tick size information for a given price range")
omi_odx_odxequities_pts_itch_v1_0.fields.seconds_message = ProtoField.new("Seconds Message", "odx.odxequities.pts.itch.v1.0.secondsmessage", ftypes.STRING, nil, nil, nil, "Reflects the number of seconds past midnight")
omi_odx_odxequities_pts_itch_v1_0.fields.short_selling_price_restriction_state_message = ProtoField.new("Short Selling Price Restriction State Message", "odx.odxequities.pts.itch.v1.0.shortsellingpricerestrictionstatemessage", ftypes.STRING, nil, nil, nil, "The Short Selling Price Restriction State Message is used to indicate the current short selling price restriction state of an orderbook")
omi_odx_odxequities_pts_itch_v1_0.fields.system_event_message = ProtoField.new("System Event Message", "odx.odxequities.pts.itch.v1.0.systemeventmessage", ftypes.STRING, nil, nil, nil, "System Event Messages signal data feed, system and market events")
omi_odx_odxequities_pts_itch_v1_0.fields.trading_state_message = ProtoField.new("Trading State Message", "odx.odxequities.pts.itch.v1.0.tradingstatemessage", ftypes.STRING, nil, nil, nil, "The Trading State Message is used to indicate the current trading state of an orderbook")

-- Odx OdxEquities Pts Itch 1.0 Generated Fields
omi_odx_odxequities_pts_itch_v1_0.fields.message_index = ProtoField.new("Message Index", "odx.odxequities.pts.itch.v1.0.messageindex", ftypes.UINT16)
omi_odx_odxequities_pts_itch_v1_0.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "odx.odxequities.pts.itch.v1.0.messagesequencenumber", ftypes.UINT64)
omi_odx_odxequities_pts_itch_v1_0.fields.timestamp = ProtoField.new("Timestamp", "odx.odxequities.pts.itch.v1.0.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Odx OdxEquities Pts Itch 1.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
odx_odxequities_pts_itch_v1_0.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Odx OdxEquities Pts Itch 1.0 Element Dissection Options
show.structs = true
show.headers = true
show.application_messages = true
show.indexes = true
show.sequences = true

-- Register Odx OdxEquities Pts Itch 1.0 Show Options
omi_odx_odxequities_pts_itch_v1_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_odx_odxequities_pts_itch_v1_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_odx_odxequities_pts_itch_v1_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_odx_odxequities_pts_itch_v1_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_odx_odxequities_pts_itch_v1_0.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_odx_odxequities_pts_itch_v1_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_odx_odxequities_pts_itch_v1_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_odx_odxequities_pts_itch_v1_0.prefs.show_application_messages then
    show.application_messages = omi_odx_odxequities_pts_itch_v1_0.prefs.show_application_messages
  end
  if show.headers ~= omi_odx_odxequities_pts_itch_v1_0.prefs.show_headers then
    show.headers = omi_odx_odxequities_pts_itch_v1_0.prefs.show_headers
  end
  if show.structs ~= omi_odx_odxequities_pts_itch_v1_0.prefs.show_structs then
    show.structs = omi_odx_odxequities_pts_itch_v1_0.prefs.show_structs
  end
  if show.indexes ~= omi_odx_odxequities_pts_itch_v1_0.prefs.show_indexes then
    show.indexes = omi_odx_odxequities_pts_itch_v1_0.prefs.show_indexes
  end
  if show.sequences ~= omi_odx_odxequities_pts_itch_v1_0.prefs.show_sequences then
    show.sequences = omi_odx_odxequities_pts_itch_v1_0.prefs.show_sequences
  end
  if odx_odxequities_pts_itch_v1_0.timestamp_format ~= omi_odx_odxequities_pts_itch_v1_0.prefs.timestamp_format then
    odx_odxequities_pts_itch_v1_0.timestamp_format = omi_odx_odxequities_pts_itch_v1_0.prefs.timestamp_format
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
odx_odxequities_pts_itch_v1_0.conversation = {}
odx_odxequities_pts_itch_v1_0.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
odx_odxequities_pts_itch_v1_0.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
odx_odxequities_pts_itch_v1_0.conversation.data = function(packet)
  local key = odx_odxequities_pts_itch_v1_0.conversation.key(packet)
  local data = odx_odxequities_pts_itch_v1_0.conversation.flows[key]
  if data == nil then
    data = { seconds = { last = nil, frames = {} } }
    odx_odxequities_pts_itch_v1_0.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
odx_odxequities_pts_itch_v1_0.conversation.current = nil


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
-- Odx OdxEquities Pts Itch 1.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Attribution: Reserved Always blank

odx_odxequities_pts_itch_v1_0.attribution = {}

-- Size: Attribution
odx_odxequities_pts_itch_v1_0.attribution.size = 4

-- Display: Attribution
odx_odxequities_pts_itch_v1_0.attribution.display = function(value)
  return "Attribution: "..value
end

-- Dissect: Attribution
odx_odxequities_pts_itch_v1_0.attribution.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.attribution.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = odx_odxequities_pts_itch_v1_0.attribution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.attribution, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Sell Indicator: Side of the order Ignore if reference price message

odx_odxequities_pts_itch_v1_0.buy_sell_indicator = {}

-- Size: Buy Sell Indicator
odx_odxequities_pts_itch_v1_0.buy_sell_indicator.size = 1

-- Parse: Buy Sell Indicator
odx_odxequities_pts_itch_v1_0.buy_sell_indicator.parse = TvbRange.string

-- Display: Buy Sell Indicator
odx_odxequities_pts_itch_v1_0.buy_sell_indicator.labels = {
  ["B"] = "Buy Sell Indicator: Buy (B)",
  ["S"] = "Buy Sell Indicator: Sell (S)",
}

odx_odxequities_pts_itch_v1_0.buy_sell_indicator.display = function(value)
  return odx_odxequities_pts_itch_v1_0.buy_sell_indicator.labels[value] or "Buy Sell Indicator: Unknown("..value..")"
end

-- Dissect: Buy Sell Indicator
odx_odxequities_pts_itch_v1_0.buy_sell_indicator.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.buy_sell_indicator.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.buy_sell_indicator.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.buy_sell_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.buy_sell_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Quantity: Number of shares executed

odx_odxequities_pts_itch_v1_0.executed_quantity = {}

-- Size: Executed Quantity
odx_odxequities_pts_itch_v1_0.executed_quantity.size = 4

-- Parse: Executed Quantity
odx_odxequities_pts_itch_v1_0.executed_quantity.parse = TvbRange.uint

-- Display: Executed Quantity
odx_odxequities_pts_itch_v1_0.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
odx_odxequities_pts_itch_v1_0.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.executed_quantity.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.executed_quantity.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Group: Orderbook group identifier Blank if system wide event

odx_odxequities_pts_itch_v1_0.group = {}

-- Size: Group
odx_odxequities_pts_itch_v1_0.group.size = 4

-- Display: Group
odx_odxequities_pts_itch_v1_0.group.display = function(value)
  return "Group: "..value
end

-- Dissect: Group
odx_odxequities_pts_itch_v1_0.group.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.group.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = odx_odxequities_pts_itch_v1_0.group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Price Limit: Minimum tradable price

odx_odxequities_pts_itch_v1_0.lower_price_limit = {}

-- Size: Lower Price Limit
odx_odxequities_pts_itch_v1_0.lower_price_limit.size = 4

-- Parse: Lower Price Limit
odx_odxequities_pts_itch_v1_0.lower_price_limit.parse = TvbRange.uint

-- Display: Lower Price Limit
odx_odxequities_pts_itch_v1_0.lower_price_limit.display = function(value)
  return "Lower Price Limit: "..value
end

-- Translate: Lower Price Limit
odx_odxequities_pts_itch_v1_0.lower_price_limit.translate = function(raw)
  return raw/10
end

-- Dissect: Lower Price Limit
odx_odxequities_pts_itch_v1_0.lower_price_limit.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.lower_price_limit.size
  local range = buffer(offset, length)
  local raw = odx_odxequities_pts_itch_v1_0.lower_price_limit.parse(range)
  local value = odx_odxequities_pts_itch_v1_0.lower_price_limit.translate(raw)
  local display = odx_odxequities_pts_itch_v1_0.lower_price_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.lower_price_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: Reference number of the match

odx_odxequities_pts_itch_v1_0.match_number = {}

-- Size: Match Number
odx_odxequities_pts_itch_v1_0.match_number.size = 8

-- Parse: Match Number
odx_odxequities_pts_itch_v1_0.match_number.parse = TvbRange.uint64

-- Display: Match Number
odx_odxequities_pts_itch_v1_0.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
odx_odxequities_pts_itch_v1_0.match_number.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.match_number.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.match_number.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

odx_odxequities_pts_itch_v1_0.message_count = {}

-- Size: Message Count
odx_odxequities_pts_itch_v1_0.message_count.size = 2

-- Parse: Message Count
odx_odxequities_pts_itch_v1_0.message_count.parse = TvbRange.uint

-- Display: Message Count
odx_odxequities_pts_itch_v1_0.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
odx_odxequities_pts_itch_v1_0.message_count.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.message_count.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.message_count.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

odx_odxequities_pts_itch_v1_0.message_length = {}

-- Size: Message Length
odx_odxequities_pts_itch_v1_0.message_length.size = 2

-- Parse: Message Length
odx_odxequities_pts_itch_v1_0.message_length.parse = TvbRange.uint

-- Display: Message Length
odx_odxequities_pts_itch_v1_0.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
odx_odxequities_pts_itch_v1_0.message_length.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.message_length.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.message_length.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

odx_odxequities_pts_itch_v1_0.message_type = {}

-- Size: Message Type
odx_odxequities_pts_itch_v1_0.message_type.size = 1

-- Parse: Message Type
odx_odxequities_pts_itch_v1_0.message_type.parse = TvbRange.string

-- Display: Message Type
odx_odxequities_pts_itch_v1_0.message_type.labels = {
  ["T"] = "Message Type: Seconds Message (T)",
  ["S"] = "Message Type: System Event Message (S)",
  ["L"] = "Message Type: Price Tick Size Message (L)",
  ["R"] = "Message Type: Orderbook Directory Message (R)",
  ["H"] = "Message Type: Trading State Message (H)",
  ["Y"] = "Message Type: Short Selling Price Restriction State Message (Y)",
  ["A"] = "Message Type: Order Added Message (A)",
  ["F"] = "Message Type: Order Added With Attributes Message (F)",
  ["E"] = "Message Type: Order Executed Message (E)",
  ["D"] = "Message Type: Order Deleted Message (D)",
  ["U"] = "Message Type: Order Replaced Message (U)",
}

odx_odxequities_pts_itch_v1_0.message_type.display = function(value)
  return odx_odxequities_pts_itch_v1_0.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
odx_odxequities_pts_itch_v1_0.message_type.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.message_type.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.message_type.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Number of nanoseconds since last Timestamp Seconds Message

odx_odxequities_pts_itch_v1_0.nanoseconds = {}

-- Size: Nanoseconds
odx_odxequities_pts_itch_v1_0.nanoseconds.size = 4

-- Parse: Nanoseconds
odx_odxequities_pts_itch_v1_0.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
odx_odxequities_pts_itch_v1_0.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
odx_odxequities_pts_itch_v1_0.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.nanoseconds.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.nanoseconds.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Order Number: Reference number of the replaced order

odx_odxequities_pts_itch_v1_0.new_order_number = {}

-- Size: New Order Number
odx_odxequities_pts_itch_v1_0.new_order_number.size = 8

-- Parse: New Order Number
odx_odxequities_pts_itch_v1_0.new_order_number.parse = TvbRange.uint64

-- Display: New Order Number
odx_odxequities_pts_itch_v1_0.new_order_number.display = function(value)
  return "New Order Number: "..value
end

-- Dissect: New Order Number
odx_odxequities_pts_itch_v1_0.new_order_number.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.new_order_number.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.new_order_number.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.new_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.new_order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Number: Reference number of the accepted order Zero indicates a reference price message

odx_odxequities_pts_itch_v1_0.order_number = {}

-- Size: Order Number
odx_odxequities_pts_itch_v1_0.order_number.size = 8

-- Parse: Order Number
odx_odxequities_pts_itch_v1_0.order_number.parse = TvbRange.uint64

-- Display: Order Number
odx_odxequities_pts_itch_v1_0.order_number.display = function(value)
  return "Order Number: "..value
end

-- Dissect: Order Number
odx_odxequities_pts_itch_v1_0.order_number.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.order_number.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.order_number.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Type: Type of the order

odx_odxequities_pts_itch_v1_0.order_type = {}

-- Size: Order Type
odx_odxequities_pts_itch_v1_0.order_type.size = 1

-- Parse: Order Type
odx_odxequities_pts_itch_v1_0.order_type.parse = TvbRange.string

-- Display: Order Type
odx_odxequities_pts_itch_v1_0.order_type.labels = {
  ["Q"] = "Order Type: Dlp Order (Q)",
}

odx_odxequities_pts_itch_v1_0.order_type.display = function(value)
  return odx_odxequities_pts_itch_v1_0.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
odx_odxequities_pts_itch_v1_0.order_type.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.order_type.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.order_type.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.order_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orderbook Code: International Securities Identification Number (ISIN)

odx_odxequities_pts_itch_v1_0.orderbook_code = {}

-- Size: Orderbook Code
odx_odxequities_pts_itch_v1_0.orderbook_code.size = 12

-- Display: Orderbook Code
odx_odxequities_pts_itch_v1_0.orderbook_code.display = function(value)
  return "Orderbook Code: "..value
end

-- Dissect: Orderbook Code
odx_odxequities_pts_itch_v1_0.orderbook_code.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.orderbook_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = odx_odxequities_pts_itch_v1_0.orderbook_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.orderbook_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orderbook Id: 4 digit Quick code

odx_odxequities_pts_itch_v1_0.orderbook_id = {}

-- Size: Orderbook Id
odx_odxequities_pts_itch_v1_0.orderbook_id.size = 4

-- Parse: Orderbook Id
odx_odxequities_pts_itch_v1_0.orderbook_id.parse = TvbRange.uint

-- Display: Orderbook Id
odx_odxequities_pts_itch_v1_0.orderbook_id.display = function(value)
  return "Orderbook Id: "..value
end

-- Dissect: Orderbook Id
odx_odxequities_pts_itch_v1_0.orderbook_id.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.orderbook_id.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.orderbook_id.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.orderbook_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.orderbook_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Order Number: Reference number of the original order

odx_odxequities_pts_itch_v1_0.original_order_number = {}

-- Size: Original Order Number
odx_odxequities_pts_itch_v1_0.original_order_number.size = 8

-- Parse: Original Order Number
odx_odxequities_pts_itch_v1_0.original_order_number.parse = TvbRange.uint64

-- Display: Original Order Number
odx_odxequities_pts_itch_v1_0.original_order_number.display = function(value)
  return "Original Order Number: "..value
end

-- Dissect: Original Order Number
odx_odxequities_pts_itch_v1_0.original_order_number.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.original_order_number.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.original_order_number.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.original_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.original_order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Price of the order

odx_odxequities_pts_itch_v1_0.price = {}

-- Size: Price
odx_odxequities_pts_itch_v1_0.price.size = 4

-- Parse: Price
odx_odxequities_pts_itch_v1_0.price.parse = TvbRange.uint

-- Display: Price
odx_odxequities_pts_itch_v1_0.price.display = function(raw, value)
  -- Check null sentinel value
  if raw == 2147483647 then
    return "Price: No Reference Price"
  end

  return "Price: "..value
end

-- Translate: Price
odx_odxequities_pts_itch_v1_0.price.translate = function(raw)
  -- Check null sentinel value
  if raw == 2147483647 then
    return 0/0
  end

  return raw/10
end

-- Dissect: Price
odx_odxequities_pts_itch_v1_0.price.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.price.size
  local range = buffer(offset, length)
  local raw = odx_odxequities_pts_itch_v1_0.price.parse(range)
  local value = odx_odxequities_pts_itch_v1_0.price.translate(raw)
  local display = odx_odxequities_pts_itch_v1_0.price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Decimals: Number of decimal places in price fields Value is 1

odx_odxequities_pts_itch_v1_0.price_decimals = {}

-- Size: Price Decimals
odx_odxequities_pts_itch_v1_0.price_decimals.size = 4

-- Parse: Price Decimals
odx_odxequities_pts_itch_v1_0.price_decimals.parse = TvbRange.uint

-- Display: Price Decimals
odx_odxequities_pts_itch_v1_0.price_decimals.display = function(value)
  return "Price Decimals: "..value
end

-- Dissect: Price Decimals
odx_odxequities_pts_itch_v1_0.price_decimals.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.price_decimals.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.price_decimals.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.price_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.price_decimals, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Start: Start of price range for this price tick size

odx_odxequities_pts_itch_v1_0.price_start = {}

-- Size: Price Start
odx_odxequities_pts_itch_v1_0.price_start.size = 4

-- Parse: Price Start
odx_odxequities_pts_itch_v1_0.price_start.parse = TvbRange.uint

-- Display: Price Start
odx_odxequities_pts_itch_v1_0.price_start.display = function(value)
  return "Price Start: "..value
end

-- Translate: Price Start
odx_odxequities_pts_itch_v1_0.price_start.translate = function(raw)
  return raw/10
end

-- Dissect: Price Start
odx_odxequities_pts_itch_v1_0.price_start.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.price_start.size
  local range = buffer(offset, length)
  local raw = odx_odxequities_pts_itch_v1_0.price_start.parse(range)
  local value = odx_odxequities_pts_itch_v1_0.price_start.translate(raw)
  local display = odx_odxequities_pts_itch_v1_0.price_start.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.price_start, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Tick Size

odx_odxequities_pts_itch_v1_0.price_tick_size = {}

-- Size: Price Tick Size
odx_odxequities_pts_itch_v1_0.price_tick_size.size = 4

-- Parse: Price Tick Size
odx_odxequities_pts_itch_v1_0.price_tick_size.parse = TvbRange.uint

-- Display: Price Tick Size
odx_odxequities_pts_itch_v1_0.price_tick_size.display = function(value)
  return "Price Tick Size: "..value
end

-- Translate: Price Tick Size
odx_odxequities_pts_itch_v1_0.price_tick_size.translate = function(raw)
  return raw/10
end

-- Dissect: Price Tick Size
odx_odxequities_pts_itch_v1_0.price_tick_size.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.price_tick_size.size
  local range = buffer(offset, length)
  local raw = odx_odxequities_pts_itch_v1_0.price_tick_size.parse(range)
  local value = odx_odxequities_pts_itch_v1_0.price_tick_size.translate(raw)
  local display = odx_odxequities_pts_itch_v1_0.price_tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.price_tick_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Tick Size Table Id: Price tick size table identifier

odx_odxequities_pts_itch_v1_0.price_tick_size_table_id = {}

-- Size: Price Tick Size Table Id
odx_odxequities_pts_itch_v1_0.price_tick_size_table_id.size = 4

-- Parse: Price Tick Size Table Id
odx_odxequities_pts_itch_v1_0.price_tick_size_table_id.parse = TvbRange.uint

-- Display: Price Tick Size Table Id
odx_odxequities_pts_itch_v1_0.price_tick_size_table_id.display = function(value)
  return "Price Tick Size Table Id: "..value
end

-- Dissect: Price Tick Size Table Id
odx_odxequities_pts_itch_v1_0.price_tick_size_table_id.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.price_tick_size_table_id.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.price_tick_size_table_id.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.price_tick_size_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.price_tick_size_table_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Total number of shares added to the book Ignore if reference price message

odx_odxequities_pts_itch_v1_0.quantity = {}

-- Size: Quantity
odx_odxequities_pts_itch_v1_0.quantity.size = 4

-- Parse: Quantity
odx_odxequities_pts_itch_v1_0.quantity.parse = TvbRange.uint

-- Display: Quantity
odx_odxequities_pts_itch_v1_0.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
odx_odxequities_pts_itch_v1_0.quantity.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.quantity.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.quantity.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Number of shares that represent a round lot

odx_odxequities_pts_itch_v1_0.round_lot_size = {}

-- Size: Round Lot Size
odx_odxequities_pts_itch_v1_0.round_lot_size.size = 4

-- Parse: Round Lot Size
odx_odxequities_pts_itch_v1_0.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
odx_odxequities_pts_itch_v1_0.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
odx_odxequities_pts_itch_v1_0.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.round_lot_size.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.round_lot_size.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Number of seconds since midnight

odx_odxequities_pts_itch_v1_0.seconds = {}

-- Size: Seconds
odx_odxequities_pts_itch_v1_0.seconds.size = 4

-- Parse: Seconds
odx_odxequities_pts_itch_v1_0.seconds.parse = TvbRange.uint

-- Store: Seconds
odx_odxequities_pts_itch_v1_0.seconds.current = nil

-- Generated: Seconds
odx_odxequities_pts_itch_v1_0.seconds.generated = function(value, range, packet, parent)
  local display = odx_odxequities_pts_itch_v1_0.seconds.display(value)
  local seconds = tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.seconds, range, value, display)
  tree.set_generated(seconds)
end

-- Display: Seconds
odx_odxequities_pts_itch_v1_0.seconds.display = function(value)
  return "Seconds: "..value
end

-- Dissect: Seconds
odx_odxequities_pts_itch_v1_0.seconds.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.seconds.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.seconds.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.seconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.seconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

odx_odxequities_pts_itch_v1_0.sequence_number = {}

-- Size: Sequence Number
odx_odxequities_pts_itch_v1_0.sequence_number.size = 8

-- Parse: Sequence Number
odx_odxequities_pts_itch_v1_0.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
odx_odxequities_pts_itch_v1_0.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
odx_odxequities_pts_itch_v1_0.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.sequence_number.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.sequence_number.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

odx_odxequities_pts_itch_v1_0.session = {}

-- Size: Session
odx_odxequities_pts_itch_v1_0.session.size = 10

-- Display: Session
odx_odxequities_pts_itch_v1_0.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
odx_odxequities_pts_itch_v1_0.session.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.session.size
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

  local display = odx_odxequities_pts_itch_v1_0.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Selling State: Current short selling price restriction state

odx_odxequities_pts_itch_v1_0.short_selling_state = {}

-- Size: Short Selling State
odx_odxequities_pts_itch_v1_0.short_selling_state.size = 1

-- Parse: Short Selling State
odx_odxequities_pts_itch_v1_0.short_selling_state.parse = TvbRange.string

-- Display: Short Selling State
odx_odxequities_pts_itch_v1_0.short_selling_state.labels = {
  ["0"] = "Short Selling State: No Price Restriction (0)",
  ["1"] = "Short Selling State: Price Restriction In Effect (1)",
}

odx_odxequities_pts_itch_v1_0.short_selling_state.display = function(value)
  return odx_odxequities_pts_itch_v1_0.short_selling_state.labels[value] or "Short Selling State: Unknown("..value..")"
end

-- Dissect: Short Selling State
odx_odxequities_pts_itch_v1_0.short_selling_state.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.short_selling_state.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.short_selling_state.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.short_selling_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.short_selling_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Event: System event code

odx_odxequities_pts_itch_v1_0.system_event = {}

-- Size: System Event
odx_odxequities_pts_itch_v1_0.system_event.size = 1

-- Parse: System Event
odx_odxequities_pts_itch_v1_0.system_event.parse = TvbRange.string

-- Display: System Event
odx_odxequities_pts_itch_v1_0.system_event.labels = {
  ["O"] = "System Event: Start Of Messages (O)",
  ["S"] = "System Event: Start Of System Hours (S)",
  ["Q"] = "System Event: Start Of Market Hours (Q)",
  ["M"] = "System Event: End Of Market Hours (M)",
  ["E"] = "System Event: End Of System Hours (E)",
  ["C"] = "System Event: End Of Messages (C)",
}

odx_odxequities_pts_itch_v1_0.system_event.display = function(value)
  return odx_odxequities_pts_itch_v1_0.system_event.labels[value] or "System Event: Unknown("..value..")"
end

-- Dissect: System Event
odx_odxequities_pts_itch_v1_0.system_event.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.system_event.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.system_event.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.system_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.system_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading State: Current trading state

odx_odxequities_pts_itch_v1_0.trading_state = {}

-- Size: Trading State
odx_odxequities_pts_itch_v1_0.trading_state.size = 1

-- Parse: Trading State
odx_odxequities_pts_itch_v1_0.trading_state.parse = TvbRange.string

-- Display: Trading State
odx_odxequities_pts_itch_v1_0.trading_state.labels = {
  ["T"] = "Trading State: Trading (T)",
  ["V"] = "Trading State: Suspended (V)",
}

odx_odxequities_pts_itch_v1_0.trading_state.display = function(value)
  return odx_odxequities_pts_itch_v1_0.trading_state.labels[value] or "Trading State: Unknown("..value..")"
end

-- Dissect: Trading State
odx_odxequities_pts_itch_v1_0.trading_state.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.trading_state.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_itch_v1_0.trading_state.parse(range)
  local display = odx_odxequities_pts_itch_v1_0.trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper Price Limit: Maximum tradable price

odx_odxequities_pts_itch_v1_0.upper_price_limit = {}

-- Size: Upper Price Limit
odx_odxequities_pts_itch_v1_0.upper_price_limit.size = 4

-- Parse: Upper Price Limit
odx_odxequities_pts_itch_v1_0.upper_price_limit.parse = TvbRange.uint

-- Display: Upper Price Limit
odx_odxequities_pts_itch_v1_0.upper_price_limit.display = function(value)
  return "Upper Price Limit: "..value
end

-- Translate: Upper Price Limit
odx_odxequities_pts_itch_v1_0.upper_price_limit.translate = function(raw)
  return raw/10
end

-- Dissect: Upper Price Limit
odx_odxequities_pts_itch_v1_0.upper_price_limit.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.upper_price_limit.size
  local range = buffer(offset, length)
  local raw = odx_odxequities_pts_itch_v1_0.upper_price_limit.parse(range)
  local value = odx_odxequities_pts_itch_v1_0.upper_price_limit.translate(raw)
  local display = odx_odxequities_pts_itch_v1_0.upper_price_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.upper_price_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

odx_odxequities_pts_itch_v1_0.timestamp = {}

-- Translate: Timestamp
odx_odxequities_pts_itch_v1_0.timestamp.translate = function(nanoseconds, stored_seconds)
  return UInt64.new(stored_seconds) * 1000000000 + nanoseconds
end

-- Display: Timestamp
odx_odxequities_pts_itch_v1_0.timestamp.display = function(nanoseconds, stored_seconds, packet)
  -- Raw display mode
  if odx_odxequities_pts_itch_v1_0.timestamp_format == 0 then
    return "Timestamp: "..(stored_seconds * 1000000000 + nanoseconds)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_seconds + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if odx_odxequities_pts_itch_v1_0.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = odx_odxequities_pts_itch_v1_0.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
odx_odxequities_pts_itch_v1_0.timestamp.composite = function(buffer, offset, stored_seconds, packet, parent)
  local length = odx_odxequities_pts_itch_v1_0.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:uint()
  local value = odx_odxequities_pts_itch_v1_0.timestamp.translate(nanoseconds, stored_seconds)
  local display = odx_odxequities_pts_itch_v1_0.timestamp.display(nanoseconds, stored_seconds, packet)
  parent = tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.timestamp, range, value, display)

  odx_odxequities_pts_itch_v1_0.seconds.generated(stored_seconds, range, packet, parent)

  display = odx_odxequities_pts_itch_v1_0.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
odx_odxequities_pts_itch_v1_0.timestamp.dissect = function(buffer, offset, packet, parent)
  if odx_odxequities_pts_itch_v1_0.timestamp_format ~= 0 then
    local stored_seconds = odx_odxequities_pts_itch_v1_0.seconds.current

    if stored_seconds ~= nil then
      return odx_odxequities_pts_itch_v1_0.timestamp.composite(buffer, offset, stored_seconds, packet, parent)
    end
  end

  return odx_odxequities_pts_itch_v1_0.nanoseconds.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Odx OdxEquities Pts Itch 1.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- Order Replaced Message: An Order Replaced Message is sent whenever an order on the book is
-- replaced

odx_odxequities_pts_itch_v1_0.order_replaced_message = {}

-- Size: Order Replaced Message
odx_odxequities_pts_itch_v1_0.order_replaced_message.size =
  odx_odxequities_pts_itch_v1_0.nanoseconds.size + 
  odx_odxequities_pts_itch_v1_0.original_order_number.size + 
  odx_odxequities_pts_itch_v1_0.new_order_number.size + 
  odx_odxequities_pts_itch_v1_0.quantity.size + 
  odx_odxequities_pts_itch_v1_0.price.size

-- Display: Order Replaced Message
odx_odxequities_pts_itch_v1_0.order_replaced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replaced Message
odx_odxequities_pts_itch_v1_0.order_replaced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = odx_odxequities_pts_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Original Order Number: Integer
  index, original_order_number = odx_odxequities_pts_itch_v1_0.original_order_number.dissect(buffer, index, packet, parent)

  -- New Order Number: Integer
  index, new_order_number = odx_odxequities_pts_itch_v1_0.new_order_number.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = odx_odxequities_pts_itch_v1_0.quantity.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = odx_odxequities_pts_itch_v1_0.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replaced Message
odx_odxequities_pts_itch_v1_0.order_replaced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.order_replaced_message, buffer(offset, 0))
    local index = odx_odxequities_pts_itch_v1_0.order_replaced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_itch_v1_0.order_replaced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_itch_v1_0.order_replaced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Deleted Message: An Order Deleted Message is sent whenever an order on the book is
-- cancelled

odx_odxequities_pts_itch_v1_0.order_deleted_message = {}

-- Size: Order Deleted Message
odx_odxequities_pts_itch_v1_0.order_deleted_message.size =
  odx_odxequities_pts_itch_v1_0.nanoseconds.size + 
  odx_odxequities_pts_itch_v1_0.order_number.size

-- Display: Order Deleted Message
odx_odxequities_pts_itch_v1_0.order_deleted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Deleted Message
odx_odxequities_pts_itch_v1_0.order_deleted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = odx_odxequities_pts_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = odx_odxequities_pts_itch_v1_0.order_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Deleted Message
odx_odxequities_pts_itch_v1_0.order_deleted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.order_deleted_message, buffer(offset, 0))
    local index = odx_odxequities_pts_itch_v1_0.order_deleted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_itch_v1_0.order_deleted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_itch_v1_0.order_deleted_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: An Order Executed Message is sent whenever an order on the book is
-- executed in whole or in part

odx_odxequities_pts_itch_v1_0.order_executed_message = {}

-- Size: Order Executed Message
odx_odxequities_pts_itch_v1_0.order_executed_message.size =
  odx_odxequities_pts_itch_v1_0.nanoseconds.size + 
  odx_odxequities_pts_itch_v1_0.order_number.size + 
  odx_odxequities_pts_itch_v1_0.executed_quantity.size + 
  odx_odxequities_pts_itch_v1_0.match_number.size

-- Display: Order Executed Message
odx_odxequities_pts_itch_v1_0.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
odx_odxequities_pts_itch_v1_0.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = odx_odxequities_pts_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = odx_odxequities_pts_itch_v1_0.order_number.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Integer
  index, executed_quantity = odx_odxequities_pts_itch_v1_0.executed_quantity.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = odx_odxequities_pts_itch_v1_0.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
odx_odxequities_pts_itch_v1_0.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.order_executed_message, buffer(offset, 0))
    local index = odx_odxequities_pts_itch_v1_0.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_itch_v1_0.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_itch_v1_0.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Added With Attributes Message: An Order Added with Attributes Message is generated for
-- orders with market specific attributes accepted by the ODX PTS execution system

odx_odxequities_pts_itch_v1_0.order_added_with_attributes_message = {}

-- Size: Order Added With Attributes Message
odx_odxequities_pts_itch_v1_0.order_added_with_attributes_message.size =
  odx_odxequities_pts_itch_v1_0.nanoseconds.size + 
  odx_odxequities_pts_itch_v1_0.order_number.size + 
  odx_odxequities_pts_itch_v1_0.buy_sell_indicator.size + 
  odx_odxequities_pts_itch_v1_0.quantity.size + 
  odx_odxequities_pts_itch_v1_0.orderbook_id.size + 
  odx_odxequities_pts_itch_v1_0.group.size + 
  odx_odxequities_pts_itch_v1_0.price.size + 
  odx_odxequities_pts_itch_v1_0.attribution.size + 
  odx_odxequities_pts_itch_v1_0.order_type.size

-- Display: Order Added With Attributes Message
odx_odxequities_pts_itch_v1_0.order_added_with_attributes_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Added With Attributes Message
odx_odxequities_pts_itch_v1_0.order_added_with_attributes_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = odx_odxequities_pts_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = odx_odxequities_pts_itch_v1_0.order_number.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alpha
  index, buy_sell_indicator = odx_odxequities_pts_itch_v1_0.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = odx_odxequities_pts_itch_v1_0.quantity.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Integer
  index, orderbook_id = odx_odxequities_pts_itch_v1_0.orderbook_id.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = odx_odxequities_pts_itch_v1_0.group.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = odx_odxequities_pts_itch_v1_0.price.dissect(buffer, index, packet, parent)

  -- Attribution: Alpha
  index, attribution = odx_odxequities_pts_itch_v1_0.attribution.dissect(buffer, index, packet, parent)

  -- Order Type: Alpha
  index, order_type = odx_odxequities_pts_itch_v1_0.order_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Added With Attributes Message
odx_odxequities_pts_itch_v1_0.order_added_with_attributes_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.order_added_with_attributes_message, buffer(offset, 0))
    local index = odx_odxequities_pts_itch_v1_0.order_added_with_attributes_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_itch_v1_0.order_added_with_attributes_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_itch_v1_0.order_added_with_attributes_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Added Message: An Order Added Message is generated each time a new order is accepted by the
-- ODX PTS execution system

odx_odxequities_pts_itch_v1_0.order_added_message = {}

-- Size: Order Added Message
odx_odxequities_pts_itch_v1_0.order_added_message.size =
  odx_odxequities_pts_itch_v1_0.nanoseconds.size + 
  odx_odxequities_pts_itch_v1_0.order_number.size + 
  odx_odxequities_pts_itch_v1_0.buy_sell_indicator.size + 
  odx_odxequities_pts_itch_v1_0.quantity.size + 
  odx_odxequities_pts_itch_v1_0.orderbook_id.size + 
  odx_odxequities_pts_itch_v1_0.group.size + 
  odx_odxequities_pts_itch_v1_0.price.size

-- Display: Order Added Message
odx_odxequities_pts_itch_v1_0.order_added_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Added Message
odx_odxequities_pts_itch_v1_0.order_added_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = odx_odxequities_pts_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = odx_odxequities_pts_itch_v1_0.order_number.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alpha
  index, buy_sell_indicator = odx_odxequities_pts_itch_v1_0.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = odx_odxequities_pts_itch_v1_0.quantity.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Integer
  index, orderbook_id = odx_odxequities_pts_itch_v1_0.orderbook_id.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = odx_odxequities_pts_itch_v1_0.group.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = odx_odxequities_pts_itch_v1_0.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Added Message
odx_odxequities_pts_itch_v1_0.order_added_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.order_added_message, buffer(offset, 0))
    local index = odx_odxequities_pts_itch_v1_0.order_added_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_itch_v1_0.order_added_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_itch_v1_0.order_added_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Short Selling Price Restriction State Message: The Short Selling Price Restriction State Message
-- is used to indicate the current short selling price restriction state of an orderbook

odx_odxequities_pts_itch_v1_0.short_selling_price_restriction_state_message = {}

-- Size: Short Selling Price Restriction State Message
odx_odxequities_pts_itch_v1_0.short_selling_price_restriction_state_message.size =
  odx_odxequities_pts_itch_v1_0.nanoseconds.size + 
  odx_odxequities_pts_itch_v1_0.orderbook_id.size + 
  odx_odxequities_pts_itch_v1_0.group.size + 
  odx_odxequities_pts_itch_v1_0.short_selling_state.size

-- Display: Short Selling Price Restriction State Message
odx_odxequities_pts_itch_v1_0.short_selling_price_restriction_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Short Selling Price Restriction State Message
odx_odxequities_pts_itch_v1_0.short_selling_price_restriction_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = odx_odxequities_pts_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Integer
  index, orderbook_id = odx_odxequities_pts_itch_v1_0.orderbook_id.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = odx_odxequities_pts_itch_v1_0.group.dissect(buffer, index, packet, parent)

  -- Short Selling State: Alpha
  index, short_selling_state = odx_odxequities_pts_itch_v1_0.short_selling_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Short Selling Price Restriction State Message
odx_odxequities_pts_itch_v1_0.short_selling_price_restriction_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.short_selling_price_restriction_state_message, buffer(offset, 0))
    local index = odx_odxequities_pts_itch_v1_0.short_selling_price_restriction_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_itch_v1_0.short_selling_price_restriction_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_itch_v1_0.short_selling_price_restriction_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading State Message: The Trading State Message is used to indicate the current trading state of
-- an orderbook

odx_odxequities_pts_itch_v1_0.trading_state_message = {}

-- Size: Trading State Message
odx_odxequities_pts_itch_v1_0.trading_state_message.size =
  odx_odxequities_pts_itch_v1_0.nanoseconds.size + 
  odx_odxequities_pts_itch_v1_0.orderbook_id.size + 
  odx_odxequities_pts_itch_v1_0.group.size + 
  odx_odxequities_pts_itch_v1_0.trading_state.size

-- Display: Trading State Message
odx_odxequities_pts_itch_v1_0.trading_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading State Message
odx_odxequities_pts_itch_v1_0.trading_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = odx_odxequities_pts_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Integer
  index, orderbook_id = odx_odxequities_pts_itch_v1_0.orderbook_id.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = odx_odxequities_pts_itch_v1_0.group.dissect(buffer, index, packet, parent)

  -- Trading State: Alpha
  index, trading_state = odx_odxequities_pts_itch_v1_0.trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading State Message
odx_odxequities_pts_itch_v1_0.trading_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.trading_state_message, buffer(offset, 0))
    local index = odx_odxequities_pts_itch_v1_0.trading_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_itch_v1_0.trading_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_itch_v1_0.trading_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Orderbook Directory Message: The Orderbook Directory Message is used to disseminate orderbook
-- information for all active orderbooks

odx_odxequities_pts_itch_v1_0.orderbook_directory_message = {}

-- Size: Orderbook Directory Message
odx_odxequities_pts_itch_v1_0.orderbook_directory_message.size =
  odx_odxequities_pts_itch_v1_0.nanoseconds.size + 
  odx_odxequities_pts_itch_v1_0.orderbook_id.size + 
  odx_odxequities_pts_itch_v1_0.orderbook_code.size + 
  odx_odxequities_pts_itch_v1_0.group.size + 
  odx_odxequities_pts_itch_v1_0.round_lot_size.size + 
  odx_odxequities_pts_itch_v1_0.price_tick_size_table_id.size + 
  odx_odxequities_pts_itch_v1_0.price_decimals.size + 
  odx_odxequities_pts_itch_v1_0.upper_price_limit.size + 
  odx_odxequities_pts_itch_v1_0.lower_price_limit.size

-- Display: Orderbook Directory Message
odx_odxequities_pts_itch_v1_0.orderbook_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orderbook Directory Message
odx_odxequities_pts_itch_v1_0.orderbook_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = odx_odxequities_pts_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Integer
  index, orderbook_id = odx_odxequities_pts_itch_v1_0.orderbook_id.dissect(buffer, index, packet, parent)

  -- Orderbook Code: Alpha
  index, orderbook_code = odx_odxequities_pts_itch_v1_0.orderbook_code.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = odx_odxequities_pts_itch_v1_0.group.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Integer
  index, round_lot_size = odx_odxequities_pts_itch_v1_0.round_lot_size.dissect(buffer, index, packet, parent)

  -- Price Tick Size Table Id: Integer
  index, price_tick_size_table_id = odx_odxequities_pts_itch_v1_0.price_tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Price Decimals: Integer
  index, price_decimals = odx_odxequities_pts_itch_v1_0.price_decimals.dissect(buffer, index, packet, parent)

  -- Upper Price Limit: Integer
  index, upper_price_limit = odx_odxequities_pts_itch_v1_0.upper_price_limit.dissect(buffer, index, packet, parent)

  -- Lower Price Limit: Integer
  index, lower_price_limit = odx_odxequities_pts_itch_v1_0.lower_price_limit.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Orderbook Directory Message
odx_odxequities_pts_itch_v1_0.orderbook_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.orderbook_directory_message, buffer(offset, 0))
    local index = odx_odxequities_pts_itch_v1_0.orderbook_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_itch_v1_0.orderbook_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_itch_v1_0.orderbook_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Tick Size Message: The Price Tick Size Message is used to communicate tick size information
-- for a given price range

odx_odxequities_pts_itch_v1_0.price_tick_size_message = {}

-- Size: Price Tick Size Message
odx_odxequities_pts_itch_v1_0.price_tick_size_message.size =
  odx_odxequities_pts_itch_v1_0.nanoseconds.size + 
  odx_odxequities_pts_itch_v1_0.price_tick_size_table_id.size + 
  odx_odxequities_pts_itch_v1_0.price_tick_size.size + 
  odx_odxequities_pts_itch_v1_0.price_start.size

-- Display: Price Tick Size Message
odx_odxequities_pts_itch_v1_0.price_tick_size_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Tick Size Message
odx_odxequities_pts_itch_v1_0.price_tick_size_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = odx_odxequities_pts_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Price Tick Size Table Id: Integer
  index, price_tick_size_table_id = odx_odxequities_pts_itch_v1_0.price_tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Price Tick Size: Integer
  index, price_tick_size = odx_odxequities_pts_itch_v1_0.price_tick_size.dissect(buffer, index, packet, parent)

  -- Price Start: Integer
  index, price_start = odx_odxequities_pts_itch_v1_0.price_start.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Tick Size Message
odx_odxequities_pts_itch_v1_0.price_tick_size_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.price_tick_size_message, buffer(offset, 0))
    local index = odx_odxequities_pts_itch_v1_0.price_tick_size_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_itch_v1_0.price_tick_size_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_itch_v1_0.price_tick_size_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: System Event Messages signal data feed, system and market events

odx_odxequities_pts_itch_v1_0.system_event_message = {}

-- Size: System Event Message
odx_odxequities_pts_itch_v1_0.system_event_message.size =
  odx_odxequities_pts_itch_v1_0.nanoseconds.size + 
  odx_odxequities_pts_itch_v1_0.group.size + 
  odx_odxequities_pts_itch_v1_0.system_event.size

-- Display: System Event Message
odx_odxequities_pts_itch_v1_0.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
odx_odxequities_pts_itch_v1_0.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = odx_odxequities_pts_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = odx_odxequities_pts_itch_v1_0.group.dissect(buffer, index, packet, parent)

  -- System Event: Alpha
  index, system_event = odx_odxequities_pts_itch_v1_0.system_event.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
odx_odxequities_pts_itch_v1_0.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.system_event_message, buffer(offset, 0))
    local index = odx_odxequities_pts_itch_v1_0.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_itch_v1_0.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_itch_v1_0.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Seconds Message: Reflects the number of seconds past midnight

odx_odxequities_pts_itch_v1_0.seconds_message = {}

-- Size: Seconds Message
odx_odxequities_pts_itch_v1_0.seconds_message.size =
  odx_odxequities_pts_itch_v1_0.seconds.size

-- Display: Seconds Message
odx_odxequities_pts_itch_v1_0.seconds_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Seconds Message
odx_odxequities_pts_itch_v1_0.seconds_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = odx_odxequities_pts_itch_v1_0.seconds.dissect(buffer, index, packet, parent)

  -- Store Seconds Value
  odx_odxequities_pts_itch_v1_0.seconds.current = seconds

  if not packet.visited then
    odx_odxequities_pts_itch_v1_0.conversation.current.seconds.last = seconds
  end

  return index
end

-- Dissect: Seconds Message
odx_odxequities_pts_itch_v1_0.seconds_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.seconds_message, buffer(offset, 0))
    local index = odx_odxequities_pts_itch_v1_0.seconds_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_itch_v1_0.seconds_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_itch_v1_0.seconds_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

odx_odxequities_pts_itch_v1_0.payload = {}

-- Dispatch: Payload
odx_odxequities_pts_itch_v1_0.payload.dispatch = {
  ["T"] = odx_odxequities_pts_itch_v1_0.seconds_message.dissect,
  ["S"] = odx_odxequities_pts_itch_v1_0.system_event_message.dissect,
  ["L"] = odx_odxequities_pts_itch_v1_0.price_tick_size_message.dissect,
  ["R"] = odx_odxequities_pts_itch_v1_0.orderbook_directory_message.dissect,
  ["H"] = odx_odxequities_pts_itch_v1_0.trading_state_message.dissect,
  ["Y"] = odx_odxequities_pts_itch_v1_0.short_selling_price_restriction_state_message.dissect,
  ["A"] = odx_odxequities_pts_itch_v1_0.order_added_message.dissect,
  ["F"] = odx_odxequities_pts_itch_v1_0.order_added_with_attributes_message.dissect,
  ["E"] = odx_odxequities_pts_itch_v1_0.order_executed_message.dissect,
  ["D"] = odx_odxequities_pts_itch_v1_0.order_deleted_message.dissect,
  ["U"] = odx_odxequities_pts_itch_v1_0.order_replaced_message.dissect,
}

-- Dissect: Payload
odx_odxequities_pts_itch_v1_0.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = odx_odxequities_pts_itch_v1_0.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

odx_odxequities_pts_itch_v1_0.message_header = {}

-- Size: Message Header
odx_odxequities_pts_itch_v1_0.message_header.size =
  odx_odxequities_pts_itch_v1_0.message_length.size + 
  odx_odxequities_pts_itch_v1_0.message_type.size

-- Display: Message Header
odx_odxequities_pts_itch_v1_0.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
odx_odxequities_pts_itch_v1_0.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = odx_odxequities_pts_itch_v1_0.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 11 values
  index, message_type = odx_odxequities_pts_itch_v1_0.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
odx_odxequities_pts_itch_v1_0.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.message_header, buffer(offset, 0))
    local index = odx_odxequities_pts_itch_v1_0.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_itch_v1_0.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_itch_v1_0.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

odx_odxequities_pts_itch_v1_0.message = {}

-- Read runtime size of: Message
odx_odxequities_pts_itch_v1_0.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
odx_odxequities_pts_itch_v1_0.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
odx_odxequities_pts_itch_v1_0.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and odx_odxequities_pts_itch_v1_0.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.message_sequence_number, UInt64.new(odx_odxequities_pts_itch_v1_0.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = odx_odxequities_pts_itch_v1_0.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 11 branches
  index = odx_odxequities_pts_itch_v1_0.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
odx_odxequities_pts_itch_v1_0.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = odx_odxequities_pts_itch_v1_0.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.message, buffer(offset, 0))
    local current = odx_odxequities_pts_itch_v1_0.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = odx_odxequities_pts_itch_v1_0.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    odx_odxequities_pts_itch_v1_0.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

odx_odxequities_pts_itch_v1_0.end_of_session = {}

-- Display: End Of Session
odx_odxequities_pts_itch_v1_0.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
odx_odxequities_pts_itch_v1_0.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = odx_odxequities_pts_itch_v1_0.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

odx_odxequities_pts_itch_v1_0.heartbeat = {}

-- Display: Heartbeat
odx_odxequities_pts_itch_v1_0.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
odx_odxequities_pts_itch_v1_0.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = odx_odxequities_pts_itch_v1_0.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

odx_odxequities_pts_itch_v1_0.messages = {}

-- Dispatch: Messages
odx_odxequities_pts_itch_v1_0.messages.dispatch = {
  [0] = odx_odxequities_pts_itch_v1_0.heartbeat.dissect,
  [65535] = odx_odxequities_pts_itch_v1_0.end_of_session.dissect,
}

-- Dissect: Messages
odx_odxequities_pts_itch_v1_0.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = odx_odxequities_pts_itch_v1_0.messages.dispatch[message_count]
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
    offset = odx_odxequities_pts_itch_v1_0.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

odx_odxequities_pts_itch_v1_0.packet_header = {}

-- Size: Packet Header
odx_odxequities_pts_itch_v1_0.packet_header.size =
  odx_odxequities_pts_itch_v1_0.session.size + 
  odx_odxequities_pts_itch_v1_0.sequence_number.size + 
  odx_odxequities_pts_itch_v1_0.message_count.size

-- Display: Packet Header
odx_odxequities_pts_itch_v1_0.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
odx_odxequities_pts_itch_v1_0.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = odx_odxequities_pts_itch_v1_0.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = odx_odxequities_pts_itch_v1_0.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = odx_odxequities_pts_itch_v1_0.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  odx_odxequities_pts_itch_v1_0.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
odx_odxequities_pts_itch_v1_0.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_itch_v1_0.fields.packet_header, buffer(offset, 0))
    local index = odx_odxequities_pts_itch_v1_0.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_itch_v1_0.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_itch_v1_0.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

odx_odxequities_pts_itch_v1_0.packet = {}

-- Verify required size of Udp packet
odx_odxequities_pts_itch_v1_0.packet.requiredsize = function(buffer)
  return buffer:len() >= odx_odxequities_pts_itch_v1_0.packet_header.size
end

-- Dissect Packet
odx_odxequities_pts_itch_v1_0.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = odx_odxequities_pts_itch_v1_0.conversation.data(packet)
  if not packet.visited then
    data.seconds.frames[packet.number] = data.seconds.last
  end
  odx_odxequities_pts_itch_v1_0.seconds.current = data.seconds.frames[packet.number]
  odx_odxequities_pts_itch_v1_0.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = odx_odxequities_pts_itch_v1_0.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = odx_odxequities_pts_itch_v1_0.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_odx_odxequities_pts_itch_v1_0.init()
  odx_odxequities_pts_itch_v1_0.seconds.current = nil
  odx_odxequities_pts_itch_v1_0.conversation.current = nil
  odx_odxequities_pts_itch_v1_0.conversation.flows = {}
end

-- Dissector for Odx OdxEquities Pts Itch 1.0
function omi_odx_odxequities_pts_itch_v1_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_odx_odxequities_pts_itch_v1_0.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_odx_odxequities_pts_itch_v1_0, buffer(), omi_odx_odxequities_pts_itch_v1_0.description, "("..buffer:len().." Bytes)")
  return odx_odxequities_pts_itch_v1_0.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Odx OdxEquities Pts Itch 1.0 (Udp)
local function omi_odx_odxequities_pts_itch_v1_0_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not odx_odxequities_pts_itch_v1_0.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_odx_odxequities_pts_itch_v1_0
  omi_odx_odxequities_pts_itch_v1_0.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Odx OdxEquities Pts Itch 1.0
omi_odx_odxequities_pts_itch_v1_0:register_heuristic("udp", omi_odx_odxequities_pts_itch_v1_0_udp_heuristic)

-- Register Odx OdxEquities Pts Itch 1.0 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_odx_odxequities_pts_itch_v1_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Osaka Digital Exchange
--   Version: 1.0
--   Date: Monday, May 2, 2022
--   Specification: ODX PTS ITCH Equities.pdf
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
