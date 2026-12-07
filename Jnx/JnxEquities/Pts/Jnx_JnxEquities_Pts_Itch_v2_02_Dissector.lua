-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Jnx JnxEquities Pts Itch 2.02 Protocol
local omi_jnx_jnxequities_pts_itch_v2_02 = Proto("Omi.Jnx.JnxEquities.Pts.Itch.v2.02", "Jnx JnxEquities Pts Itch 2.02")

-- Protocol table
local jnx_jnxequities_pts_itch_v2_02 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Jnx JnxEquities Pts Itch 2.02 Fields
omi_jnx_jnxequities_pts_itch_v2_02.fields.attribution = ProtoField.new("Attribution", "jnx.jnxequities.pts.itch.v2.02.attribution", ftypes.STRING, nil, nil, nil, "Reserved. Always blank.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.buy_sell_indicator = ProtoField.new("Buy Sell Indicator", "jnx.jnxequities.pts.itch.v2.02.buysellindicator", ftypes.STRING, nil, nil, nil, "Side of order. Ignore if reference price message.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.executed_quantity = ProtoField.new("Executed Quantity", "jnx.jnxequities.pts.itch.v2.02.executedquantity", ftypes.UINT32, nil, nil, nil, "Number of shares executed.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.group = ProtoField.new("Group", "jnx.jnxequities.pts.itch.v2.02.group", ftypes.STRING, nil, nil, nil, "Order book group identifier. Blank if system-wide event.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.lower_price_limit = ProtoField.new("Lower Price Limit", "jnx.jnxequities.pts.itch.v2.02.lowerpricelimit", ftypes.DOUBLE, nil, nil, nil, "Minimum tradable price.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.match_number = ProtoField.new("Match Number", "jnx.jnxequities.pts.itch.v2.02.matchnumber", ftypes.UINT64, nil, nil, nil, "Reference number of match.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.message_count = ProtoField.new("Message Count", "jnx.jnxequities.pts.itch.v2.02.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_jnx_jnxequities_pts_itch_v2_02.fields.message_length = ProtoField.new("Message Length", "jnx.jnxequities.pts.itch.v2.02.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_jnx_jnxequities_pts_itch_v2_02.fields.message_type = ProtoField.new("Message Type", "jnx.jnxequities.pts.itch.v2.02.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_jnx_jnxequities_pts_itch_v2_02.fields.nanoseconds = ProtoField.new("Nanoseconds", "jnx.jnxequities.pts.itch.v2.02.nanoseconds", ftypes.UINT32, nil, nil, nil, "Number of nanoseconds since last Timestamp – Seconds Message.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.new_order_number = ProtoField.new("New Order Number", "jnx.jnxequities.pts.itch.v2.02.newordernumber", ftypes.UINT64, nil, nil, nil, "Reference number of replaced order.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.order_number = ProtoField.new("Order Number", "jnx.jnxequities.pts.itch.v2.02.ordernumber", ftypes.UINT64, nil, nil, nil, "Reference number of accepted order. Zero indicates a reference price message.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.order_type = ProtoField.new("Order Type", "jnx.jnxequities.pts.itch.v2.02.ordertype", ftypes.STRING, nil, nil, nil, "Type of order.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.orderbook_code = ProtoField.new("Orderbook Code", "jnx.jnxequities.pts.itch.v2.02.orderbookcode", ftypes.STRING, nil, nil, nil, "International Securities Identification Number (ISIN).")
omi_jnx_jnxequities_pts_itch_v2_02.fields.orderbook_id = ProtoField.new("Orderbook Id", "jnx.jnxequities.pts.itch.v2.02.orderbookid", ftypes.STRING, nil, nil, nil, "Securities Identification Code Committee (SICC) code.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.original_order_number = ProtoField.new("Original Order Number", "jnx.jnxequities.pts.itch.v2.02.originalordernumber", ftypes.UINT64, nil, nil, nil, "Reference number of original order.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.price = ProtoField.new("Price", "jnx.jnxequities.pts.itch.v2.02.price", ftypes.DOUBLE, nil, nil, nil, "Order price. For a reference price message, a value of 214,748,364.7 (7FFFFFFF hex) denotes no reference price available.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.price_decimals = ProtoField.new("Price Decimals", "jnx.jnxequities.pts.itch.v2.02.pricedecimals", ftypes.UINT32, nil, nil, nil, "Number of decimal places in price fields. Value is 1.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.price_start = ProtoField.new("Price Start", "jnx.jnxequities.pts.itch.v2.02.pricestart", ftypes.DOUBLE, nil, nil, nil, "Start of price range for this price tick size.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.price_tick_size = ProtoField.new("Price Tick Size", "jnx.jnxequities.pts.itch.v2.02.priceticksize", ftypes.DOUBLE, nil, nil, nil, "Price tick size.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.price_tick_size_table_id = ProtoField.new("Price Tick Size Table Id", "jnx.jnxequities.pts.itch.v2.02.priceticksizetableid", ftypes.UINT32, nil, nil, nil, "Price tick size table identifier.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.quantity = ProtoField.new("Quantity", "jnx.jnxequities.pts.itch.v2.02.quantity", ftypes.UINT32, nil, nil, nil, "Total number of shares added to order book. Ignore if reference price message.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.round_lot_size = ProtoField.new("Round Lot Size", "jnx.jnxequities.pts.itch.v2.02.roundlotsize", ftypes.UINT32, nil, nil, nil, "Number of shares that represent a round lot.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.seconds = ProtoField.new("Seconds", "jnx.jnxequities.pts.itch.v2.02.seconds", ftypes.UINT32, nil, nil, nil, "Number of seconds past midnight of the day that the trading session started.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.sequence_number = ProtoField.new("Sequence Number", "jnx.jnxequities.pts.itch.v2.02.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_jnx_jnxequities_pts_itch_v2_02.fields.session = ProtoField.new("Session", "jnx.jnxequities.pts.itch.v2.02.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_jnx_jnxequities_pts_itch_v2_02.fields.short_selling_state = ProtoField.new("Short Selling State", "jnx.jnxequities.pts.itch.v2.02.shortsellingstate", ftypes.STRING, nil, nil, nil, "Current short selling price restriction state.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.system_event = ProtoField.new("System Event", "jnx.jnxequities.pts.itch.v2.02.systemevent", ftypes.STRING, nil, nil, nil, "Refer to Table 1 below.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.trading_state = ProtoField.new("Trading State", "jnx.jnxequities.pts.itch.v2.02.tradingstate", ftypes.STRING, nil, nil, nil, "Current trading state.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.upper_price_limit = ProtoField.new("Upper Price Limit", "jnx.jnxequities.pts.itch.v2.02.upperpricelimit", ftypes.DOUBLE, nil, nil, nil, "Maximum tradable price.")

-- Jnx JnxEquities Pts Itch 2.02 Framing
omi_jnx_jnxequities_pts_itch_v2_02.fields.message = ProtoField.new("Message", "jnx.jnxequities.pts.itch.v2.02.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_jnx_jnxequities_pts_itch_v2_02.fields.message_header = ProtoField.new("Message Header", "jnx.jnxequities.pts.itch.v2.02.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_jnx_jnxequities_pts_itch_v2_02.fields.packet = ProtoField.new("Packet", "jnx.jnxequities.pts.itch.v2.02.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_jnx_jnxequities_pts_itch_v2_02.fields.packet_header = ProtoField.new("Packet Header", "jnx.jnxequities.pts.itch.v2.02.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- Jnx JnxEquities Pts 2.02 Session Messages
omi_jnx_jnxequities_pts_itch_v2_02.fields.end_of_session = ProtoField.new("End Of Session", "jnx.jnxequities.pts.itch.v2.02.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_jnx_jnxequities_pts_itch_v2_02.fields.heartbeat = ProtoField.new("Heartbeat", "jnx.jnxequities.pts.itch.v2.02.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- Jnx JnxEquities Pts 2.02 Application Messages
omi_jnx_jnxequities_pts_itch_v2_02.fields.order_added_message_no_attributes = ProtoField.new("Order Added Message No Attributes", "jnx.jnxequities.pts.itch.v2.02.orderaddedmessagenoattributes", ftypes.STRING, nil, nil, nil, "An Order Added Message is generated for normal orders accepted by the system.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.order_added_with_attributes_message = ProtoField.new("Order Added With Attributes Message", "jnx.jnxequities.pts.itch.v2.02.orderaddedwithattributesmessage", ftypes.STRING, nil, nil, nil, "An Order Added with Attributes Message is generated for orders with market-specific attributes accepted by the system.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.order_deleted_message = ProtoField.new("Order Deleted Message", "jnx.jnxequities.pts.itch.v2.02.orderdeletedmessage", ftypes.STRING, nil, nil, nil, "An Order Deleted Message is sent whenever an order in the order book has been canceled.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.order_executed_message = ProtoField.new("Order Executed Message", "jnx.jnxequities.pts.itch.v2.02.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "An Order Executed Message is sent whenever an order in the order book is fully or partially executed.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.order_replaced_message = ProtoField.new("Order Replaced Message", "jnx.jnxequities.pts.itch.v2.02.orderreplacedmessage", ftypes.STRING, nil, nil, nil, "An Order Replaced Message is sent whenever an order in the order book has been replaced.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.orderbook_directory_message = ProtoField.new("Orderbook Directory Message", "jnx.jnxequities.pts.itch.v2.02.orderbookdirectorymessage", ftypes.STRING, nil, nil, nil, "Orderbook Directory Messages provide information about order books available in the Japannext PTS execution system.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.price_tick_size_message = ProtoField.new("Price Tick Size Message", "jnx.jnxequities.pts.itch.v2.02.priceticksizemessage", ftypes.STRING, nil, nil, nil, "Price Tick Size Messages define a set of price tick size tables.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.seconds_message = ProtoField.new("Seconds Message", "jnx.jnxequities.pts.itch.v2.02.secondsmessage", ftypes.STRING, nil, nil, nil, "A Timestamp – Seconds Message is sent for every second in which at least one other message type is sent.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.short_selling_price_restriction_state_message = ProtoField.new("Short Selling Price Restriction State Message", "jnx.jnxequities.pts.itch.v2.02.shortsellingpricerestrictionstatemessage", ftypes.STRING, nil, nil, nil, "A Short Selling Price Restriction State Message indicates the current short selling price restriction state of an order book.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.system_event_message = ProtoField.new("System Event Message", "jnx.jnxequities.pts.itch.v2.02.systemeventmessage", ftypes.STRING, nil, nil, nil, "System Event Messages denote data feed, system, and market events.")
omi_jnx_jnxequities_pts_itch_v2_02.fields.trading_state_message = ProtoField.new("Trading State Message", "jnx.jnxequities.pts.itch.v2.02.tradingstatemessage", ftypes.STRING, nil, nil, nil, "A Trading State Message indicates the current trading state of an order book.")

-- Jnx JnxEquities Pts Itch 2.02 Generated Fields
omi_jnx_jnxequities_pts_itch_v2_02.fields.message_index = ProtoField.new("Message Index", "jnx.jnxequities.pts.itch.v2.02.messageindex", ftypes.UINT16)
omi_jnx_jnxequities_pts_itch_v2_02.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "jnx.jnxequities.pts.itch.v2.02.messagesequencenumber", ftypes.UINT64)
omi_jnx_jnxequities_pts_itch_v2_02.fields.timestamp = ProtoField.new("Timestamp", "jnx.jnxequities.pts.itch.v2.02.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Jnx JnxEquities Pts Itch 2.02 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
jnx_jnxequities_pts_itch_v2_02.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Jnx JnxEquities Pts Itch 2.02 Element Dissection Options
show.structs = true
show.headers = true
show.application_messages = true
show.indexes = true
show.sequences = true

-- Register Jnx JnxEquities Pts Itch 2.02 Show Options
omi_jnx_jnxequities_pts_itch_v2_02.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_jnx_jnxequities_pts_itch_v2_02.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_jnx_jnxequities_pts_itch_v2_02.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_jnx_jnxequities_pts_itch_v2_02.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_jnx_jnxequities_pts_itch_v2_02.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_jnx_jnxequities_pts_itch_v2_02.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_jnx_jnxequities_pts_itch_v2_02.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_jnx_jnxequities_pts_itch_v2_02.prefs.show_application_messages then
    show.application_messages = omi_jnx_jnxequities_pts_itch_v2_02.prefs.show_application_messages
  end
  if show.headers ~= omi_jnx_jnxequities_pts_itch_v2_02.prefs.show_headers then
    show.headers = omi_jnx_jnxequities_pts_itch_v2_02.prefs.show_headers
  end
  if show.structs ~= omi_jnx_jnxequities_pts_itch_v2_02.prefs.show_structs then
    show.structs = omi_jnx_jnxequities_pts_itch_v2_02.prefs.show_structs
  end
  if show.indexes ~= omi_jnx_jnxequities_pts_itch_v2_02.prefs.show_indexes then
    show.indexes = omi_jnx_jnxequities_pts_itch_v2_02.prefs.show_indexes
  end
  if show.sequences ~= omi_jnx_jnxequities_pts_itch_v2_02.prefs.show_sequences then
    show.sequences = omi_jnx_jnxequities_pts_itch_v2_02.prefs.show_sequences
  end
  if jnx_jnxequities_pts_itch_v2_02.timestamp_format ~= omi_jnx_jnxequities_pts_itch_v2_02.prefs.timestamp_format then
    jnx_jnxequities_pts_itch_v2_02.timestamp_format = omi_jnx_jnxequities_pts_itch_v2_02.prefs.timestamp_format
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
jnx_jnxequities_pts_itch_v2_02.conversation = {}
jnx_jnxequities_pts_itch_v2_02.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
jnx_jnxequities_pts_itch_v2_02.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
jnx_jnxequities_pts_itch_v2_02.conversation.data = function(packet)
  local key = jnx_jnxequities_pts_itch_v2_02.conversation.key(packet)
  local data = jnx_jnxequities_pts_itch_v2_02.conversation.flows[key]
  if data == nil then
    data = { seconds = { last = nil, frames = {} } }
    jnx_jnxequities_pts_itch_v2_02.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
jnx_jnxequities_pts_itch_v2_02.conversation.current = nil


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
-- Jnx JnxEquities Pts Itch 2.02 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Attribution: Reserved. Always blank.

jnx_jnxequities_pts_itch_v2_02.attribution = {}

-- Size: Attribution
jnx_jnxequities_pts_itch_v2_02.attribution.size = 4

-- Display: Attribution
jnx_jnxequities_pts_itch_v2_02.attribution.display = function(value)
  return "Attribution: "..value
end

-- Dissect: Attribution
jnx_jnxequities_pts_itch_v2_02.attribution.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.attribution.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jnx_jnxequities_pts_itch_v2_02.attribution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.attribution, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Sell Indicator: Side of order. Ignore if reference price message.

jnx_jnxequities_pts_itch_v2_02.buy_sell_indicator = {}

-- Size: Buy Sell Indicator
jnx_jnxequities_pts_itch_v2_02.buy_sell_indicator.size = 1

-- Parse: Buy Sell Indicator
jnx_jnxequities_pts_itch_v2_02.buy_sell_indicator.parse = TvbRange.string

-- Display: Buy Sell Indicator
jnx_jnxequities_pts_itch_v2_02.buy_sell_indicator.labels = {
  ["B"] = "Buy Sell Indicator: Buy (B)",
  ["S"] = "Buy Sell Indicator: Sell (S)",
}

jnx_jnxequities_pts_itch_v2_02.buy_sell_indicator.display = function(value)
  return jnx_jnxequities_pts_itch_v2_02.buy_sell_indicator.labels[value] or "Buy Sell Indicator: Unknown("..value..")"
end

-- Dissect: Buy Sell Indicator
jnx_jnxequities_pts_itch_v2_02.buy_sell_indicator.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.buy_sell_indicator.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v2_02.buy_sell_indicator.parse(range)
  local display = jnx_jnxequities_pts_itch_v2_02.buy_sell_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.buy_sell_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Quantity: Number of shares executed.

jnx_jnxequities_pts_itch_v2_02.executed_quantity = {}

-- Size: Executed Quantity
jnx_jnxequities_pts_itch_v2_02.executed_quantity.size = 4

-- Parse: Executed Quantity
jnx_jnxequities_pts_itch_v2_02.executed_quantity.parse = TvbRange.uint

-- Display: Executed Quantity
jnx_jnxequities_pts_itch_v2_02.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
jnx_jnxequities_pts_itch_v2_02.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.executed_quantity.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v2_02.executed_quantity.parse(range)
  local display = jnx_jnxequities_pts_itch_v2_02.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Group: Order book group identifier. Blank if system-wide event.

jnx_jnxequities_pts_itch_v2_02.group = {}

-- Size: Group
jnx_jnxequities_pts_itch_v2_02.group.size = 4

-- Display: Group
jnx_jnxequities_pts_itch_v2_02.group.labels = {
  ["DAY"] = "Group: J Market Daytime Session (DAY)",
  ["NGHT"] = "Group: J Market Nighttime Session (NGHT)",
  ["DAYX"] = "Group: X Market (DAYX)",
  ["DAYU"] = "Group: U Market (DAYU)",
}

jnx_jnxequities_pts_itch_v2_02.group.display = function(value)
  return jnx_jnxequities_pts_itch_v2_02.group.labels[value] or "Group: Unknown("..value..")"
end

-- Dissect: Group
jnx_jnxequities_pts_itch_v2_02.group.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.group.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jnx_jnxequities_pts_itch_v2_02.group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Price Limit: Minimum tradable price.

jnx_jnxequities_pts_itch_v2_02.lower_price_limit = {}

-- Size: Lower Price Limit
jnx_jnxequities_pts_itch_v2_02.lower_price_limit.size = 4

-- Parse: Lower Price Limit
jnx_jnxequities_pts_itch_v2_02.lower_price_limit.parse = TvbRange.uint

-- Display: Lower Price Limit
jnx_jnxequities_pts_itch_v2_02.lower_price_limit.display = function(value)
  return "Lower Price Limit: "..value
end

-- Translate: Lower Price Limit
jnx_jnxequities_pts_itch_v2_02.lower_price_limit.translate = function(raw)
  return raw/10
end

-- Dissect: Lower Price Limit
jnx_jnxequities_pts_itch_v2_02.lower_price_limit.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.lower_price_limit.size
  local range = buffer(offset, length)
  local raw = jnx_jnxequities_pts_itch_v2_02.lower_price_limit.parse(range)
  local value = jnx_jnxequities_pts_itch_v2_02.lower_price_limit.translate(raw)
  local display = jnx_jnxequities_pts_itch_v2_02.lower_price_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.lower_price_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: Reference number of match.

jnx_jnxequities_pts_itch_v2_02.match_number = {}

-- Size: Match Number
jnx_jnxequities_pts_itch_v2_02.match_number.size = 8

-- Parse: Match Number
jnx_jnxequities_pts_itch_v2_02.match_number.parse = TvbRange.uint64

-- Display: Match Number
jnx_jnxequities_pts_itch_v2_02.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
jnx_jnxequities_pts_itch_v2_02.match_number.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.match_number.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v2_02.match_number.parse(range)
  local display = jnx_jnxequities_pts_itch_v2_02.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

jnx_jnxequities_pts_itch_v2_02.message_count = {}

-- Size: Message Count
jnx_jnxequities_pts_itch_v2_02.message_count.size = 2

-- Parse: Message Count
jnx_jnxequities_pts_itch_v2_02.message_count.parse = TvbRange.uint

-- Display: Message Count
jnx_jnxequities_pts_itch_v2_02.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
jnx_jnxequities_pts_itch_v2_02.message_count.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.message_count.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v2_02.message_count.parse(range)
  local display = jnx_jnxequities_pts_itch_v2_02.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

jnx_jnxequities_pts_itch_v2_02.message_length = {}

-- Size: Message Length
jnx_jnxequities_pts_itch_v2_02.message_length.size = 2

-- Parse: Message Length
jnx_jnxequities_pts_itch_v2_02.message_length.parse = TvbRange.uint

-- Display: Message Length
jnx_jnxequities_pts_itch_v2_02.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
jnx_jnxequities_pts_itch_v2_02.message_length.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.message_length.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v2_02.message_length.parse(range)
  local display = jnx_jnxequities_pts_itch_v2_02.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

jnx_jnxequities_pts_itch_v2_02.message_type = {}

-- Size: Message Type
jnx_jnxequities_pts_itch_v2_02.message_type.size = 1

-- Parse: Message Type
jnx_jnxequities_pts_itch_v2_02.message_type.parse = TvbRange.string

-- Display: Message Type
jnx_jnxequities_pts_itch_v2_02.message_type.labels = {
  ["T"] = "Message Type: Seconds Message (T)",
  ["S"] = "Message Type: System Event Message (S)",
  ["L"] = "Message Type: Price Tick Size Message (L)",
  ["R"] = "Message Type: Orderbook Directory Message (R)",
  ["H"] = "Message Type: Trading State Message (H)",
  ["Y"] = "Message Type: Short Selling Price Restriction State Message (Y)",
  ["A"] = "Message Type: Order Added Message No Attributes (A)",
  ["F"] = "Message Type: Order Added With Attributes Message (F)",
  ["E"] = "Message Type: Order Executed Message (E)",
  ["D"] = "Message Type: Order Deleted Message (D)",
  ["U"] = "Message Type: Order Replaced Message (U)",
}

jnx_jnxequities_pts_itch_v2_02.message_type.display = function(value)
  return jnx_jnxequities_pts_itch_v2_02.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
jnx_jnxequities_pts_itch_v2_02.message_type.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.message_type.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v2_02.message_type.parse(range)
  local display = jnx_jnxequities_pts_itch_v2_02.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Number of nanoseconds since last Timestamp – Seconds Message.

jnx_jnxequities_pts_itch_v2_02.nanoseconds = {}

-- Size: Nanoseconds
jnx_jnxequities_pts_itch_v2_02.nanoseconds.size = 4

-- Parse: Nanoseconds
jnx_jnxequities_pts_itch_v2_02.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
jnx_jnxequities_pts_itch_v2_02.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
jnx_jnxequities_pts_itch_v2_02.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.nanoseconds.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v2_02.nanoseconds.parse(range)
  local display = jnx_jnxequities_pts_itch_v2_02.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Order Number: Reference number of replaced order.

jnx_jnxequities_pts_itch_v2_02.new_order_number = {}

-- Size: New Order Number
jnx_jnxequities_pts_itch_v2_02.new_order_number.size = 8

-- Parse: New Order Number
jnx_jnxequities_pts_itch_v2_02.new_order_number.parse = TvbRange.uint64

-- Display: New Order Number
jnx_jnxequities_pts_itch_v2_02.new_order_number.display = function(value)
  return "New Order Number: "..value
end

-- Dissect: New Order Number
jnx_jnxequities_pts_itch_v2_02.new_order_number.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.new_order_number.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v2_02.new_order_number.parse(range)
  local display = jnx_jnxequities_pts_itch_v2_02.new_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.new_order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Number: Reference number of accepted order. Zero indicates a reference price message.

jnx_jnxequities_pts_itch_v2_02.order_number = {}

-- Size: Order Number
jnx_jnxequities_pts_itch_v2_02.order_number.size = 8

-- Parse: Order Number
jnx_jnxequities_pts_itch_v2_02.order_number.parse = TvbRange.uint64

-- Display: Order Number
jnx_jnxequities_pts_itch_v2_02.order_number.display = function(value)
  return "Order Number: "..value
end

-- Dissect: Order Number
jnx_jnxequities_pts_itch_v2_02.order_number.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.order_number.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v2_02.order_number.parse(range)
  local display = jnx_jnxequities_pts_itch_v2_02.order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Type: Type of order.

jnx_jnxequities_pts_itch_v2_02.order_type = {}

-- Size: Order Type
jnx_jnxequities_pts_itch_v2_02.order_type.size = 1

-- Parse: Order Type
jnx_jnxequities_pts_itch_v2_02.order_type.parse = TvbRange.string

-- Display: Order Type
jnx_jnxequities_pts_itch_v2_02.order_type.labels = {
  ["Q"] = "Order Type: Dlp Order (Q)",
}

jnx_jnxequities_pts_itch_v2_02.order_type.display = function(value)
  return jnx_jnxequities_pts_itch_v2_02.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
jnx_jnxequities_pts_itch_v2_02.order_type.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.order_type.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v2_02.order_type.parse(range)
  local display = jnx_jnxequities_pts_itch_v2_02.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.order_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orderbook Code: International Securities Identification Number (ISIN).

jnx_jnxequities_pts_itch_v2_02.orderbook_code = {}

-- Size: Orderbook Code
jnx_jnxequities_pts_itch_v2_02.orderbook_code.size = 12

-- Display: Orderbook Code
jnx_jnxequities_pts_itch_v2_02.orderbook_code.display = function(value)
  return "Orderbook Code: "..value
end

-- Dissect: Orderbook Code
jnx_jnxequities_pts_itch_v2_02.orderbook_code.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.orderbook_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jnx_jnxequities_pts_itch_v2_02.orderbook_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.orderbook_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orderbook Id: Securities Identification Code Committee (SICC) code.

jnx_jnxequities_pts_itch_v2_02.orderbook_id = {}

-- Size: Orderbook Id
jnx_jnxequities_pts_itch_v2_02.orderbook_id.size = 4

-- Display: Orderbook Id
jnx_jnxequities_pts_itch_v2_02.orderbook_id.display = function(value)
  return "Orderbook Id: "..value
end

-- Dissect: Orderbook Id
jnx_jnxequities_pts_itch_v2_02.orderbook_id.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.orderbook_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jnx_jnxequities_pts_itch_v2_02.orderbook_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.orderbook_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Order Number: Reference number of original order.

jnx_jnxequities_pts_itch_v2_02.original_order_number = {}

-- Size: Original Order Number
jnx_jnxequities_pts_itch_v2_02.original_order_number.size = 8

-- Parse: Original Order Number
jnx_jnxequities_pts_itch_v2_02.original_order_number.parse = TvbRange.uint64

-- Display: Original Order Number
jnx_jnxequities_pts_itch_v2_02.original_order_number.display = function(value)
  return "Original Order Number: "..value
end

-- Dissect: Original Order Number
jnx_jnxequities_pts_itch_v2_02.original_order_number.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.original_order_number.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v2_02.original_order_number.parse(range)
  local display = jnx_jnxequities_pts_itch_v2_02.original_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.original_order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Order price. For a reference price message, a value of 214,748,364.7 (7FFFFFFF hex)
-- denotes no reference price available.

jnx_jnxequities_pts_itch_v2_02.price = {}

-- Size: Price
jnx_jnxequities_pts_itch_v2_02.price.size = 4

-- Parse: Price
jnx_jnxequities_pts_itch_v2_02.price.parse = TvbRange.uint

-- Display: Price
jnx_jnxequities_pts_itch_v2_02.price.display = function(raw, value)
  -- Check null sentinel value
  if raw == 2147483647 then
    return "Price: No Reference Price Available"
  end

  return "Price: "..value
end

-- Translate: Price
jnx_jnxequities_pts_itch_v2_02.price.translate = function(raw)
  -- Check null sentinel value
  if raw == 2147483647 then
    return 0/0
  end

  return raw/10
end

-- Dissect: Price
jnx_jnxequities_pts_itch_v2_02.price.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.price.size
  local range = buffer(offset, length)
  local raw = jnx_jnxequities_pts_itch_v2_02.price.parse(range)
  local value = jnx_jnxequities_pts_itch_v2_02.price.translate(raw)
  local display = jnx_jnxequities_pts_itch_v2_02.price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Decimals: Number of decimal places in price fields. Value is 1.

jnx_jnxequities_pts_itch_v2_02.price_decimals = {}

-- Size: Price Decimals
jnx_jnxequities_pts_itch_v2_02.price_decimals.size = 4

-- Parse: Price Decimals
jnx_jnxequities_pts_itch_v2_02.price_decimals.parse = TvbRange.uint

-- Display: Price Decimals
jnx_jnxequities_pts_itch_v2_02.price_decimals.display = function(value)
  return "Price Decimals: "..value
end

-- Dissect: Price Decimals
jnx_jnxequities_pts_itch_v2_02.price_decimals.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.price_decimals.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v2_02.price_decimals.parse(range)
  local display = jnx_jnxequities_pts_itch_v2_02.price_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.price_decimals, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Start: Start of price range for this price tick size.

jnx_jnxequities_pts_itch_v2_02.price_start = {}

-- Size: Price Start
jnx_jnxequities_pts_itch_v2_02.price_start.size = 4

-- Parse: Price Start
jnx_jnxequities_pts_itch_v2_02.price_start.parse = TvbRange.uint

-- Display: Price Start
jnx_jnxequities_pts_itch_v2_02.price_start.display = function(value)
  return "Price Start: "..value
end

-- Translate: Price Start
jnx_jnxequities_pts_itch_v2_02.price_start.translate = function(raw)
  return raw/10
end

-- Dissect: Price Start
jnx_jnxequities_pts_itch_v2_02.price_start.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.price_start.size
  local range = buffer(offset, length)
  local raw = jnx_jnxequities_pts_itch_v2_02.price_start.parse(range)
  local value = jnx_jnxequities_pts_itch_v2_02.price_start.translate(raw)
  local display = jnx_jnxequities_pts_itch_v2_02.price_start.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.price_start, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Tick Size: Price tick size.

jnx_jnxequities_pts_itch_v2_02.price_tick_size = {}

-- Size: Price Tick Size
jnx_jnxequities_pts_itch_v2_02.price_tick_size.size = 4

-- Parse: Price Tick Size
jnx_jnxequities_pts_itch_v2_02.price_tick_size.parse = TvbRange.uint

-- Display: Price Tick Size
jnx_jnxequities_pts_itch_v2_02.price_tick_size.display = function(value)
  return "Price Tick Size: "..value
end

-- Translate: Price Tick Size
jnx_jnxequities_pts_itch_v2_02.price_tick_size.translate = function(raw)
  return raw/10
end

-- Dissect: Price Tick Size
jnx_jnxequities_pts_itch_v2_02.price_tick_size.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.price_tick_size.size
  local range = buffer(offset, length)
  local raw = jnx_jnxequities_pts_itch_v2_02.price_tick_size.parse(range)
  local value = jnx_jnxequities_pts_itch_v2_02.price_tick_size.translate(raw)
  local display = jnx_jnxequities_pts_itch_v2_02.price_tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.price_tick_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Tick Size Table Id: Price tick size table identifier.

jnx_jnxequities_pts_itch_v2_02.price_tick_size_table_id = {}

-- Size: Price Tick Size Table Id
jnx_jnxequities_pts_itch_v2_02.price_tick_size_table_id.size = 4

-- Parse: Price Tick Size Table Id
jnx_jnxequities_pts_itch_v2_02.price_tick_size_table_id.parse = TvbRange.uint

-- Display: Price Tick Size Table Id
jnx_jnxequities_pts_itch_v2_02.price_tick_size_table_id.display = function(value)
  return "Price Tick Size Table Id: "..value
end

-- Dissect: Price Tick Size Table Id
jnx_jnxequities_pts_itch_v2_02.price_tick_size_table_id.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.price_tick_size_table_id.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v2_02.price_tick_size_table_id.parse(range)
  local display = jnx_jnxequities_pts_itch_v2_02.price_tick_size_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.price_tick_size_table_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Total number of shares added to order book. Ignore if reference price message.

jnx_jnxequities_pts_itch_v2_02.quantity = {}

-- Size: Quantity
jnx_jnxequities_pts_itch_v2_02.quantity.size = 4

-- Parse: Quantity
jnx_jnxequities_pts_itch_v2_02.quantity.parse = TvbRange.uint

-- Display: Quantity
jnx_jnxequities_pts_itch_v2_02.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
jnx_jnxequities_pts_itch_v2_02.quantity.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.quantity.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v2_02.quantity.parse(range)
  local display = jnx_jnxequities_pts_itch_v2_02.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Number of shares that represent a round lot.

jnx_jnxequities_pts_itch_v2_02.round_lot_size = {}

-- Size: Round Lot Size
jnx_jnxequities_pts_itch_v2_02.round_lot_size.size = 4

-- Parse: Round Lot Size
jnx_jnxequities_pts_itch_v2_02.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
jnx_jnxequities_pts_itch_v2_02.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
jnx_jnxequities_pts_itch_v2_02.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.round_lot_size.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v2_02.round_lot_size.parse(range)
  local display = jnx_jnxequities_pts_itch_v2_02.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Number of seconds past midnight of the day that the trading session started.

jnx_jnxequities_pts_itch_v2_02.seconds = {}

-- Size: Seconds
jnx_jnxequities_pts_itch_v2_02.seconds.size = 4

-- Parse: Seconds
jnx_jnxequities_pts_itch_v2_02.seconds.parse = TvbRange.uint

-- Store: Seconds
jnx_jnxequities_pts_itch_v2_02.seconds.current = nil

-- Generated: Seconds
jnx_jnxequities_pts_itch_v2_02.seconds.generated = function(value, range, packet, parent)
  local display = jnx_jnxequities_pts_itch_v2_02.seconds.display(value)
  local seconds = tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.seconds, range, value, display)
  tree.set_generated(seconds)
end

-- Display: Seconds
jnx_jnxequities_pts_itch_v2_02.seconds.display = function(value)
  return "Seconds: "..value
end

-- Dissect: Seconds
jnx_jnxequities_pts_itch_v2_02.seconds.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.seconds.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v2_02.seconds.parse(range)
  local display = jnx_jnxequities_pts_itch_v2_02.seconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.seconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

jnx_jnxequities_pts_itch_v2_02.sequence_number = {}

-- Size: Sequence Number
jnx_jnxequities_pts_itch_v2_02.sequence_number.size = 8

-- Parse: Sequence Number
jnx_jnxequities_pts_itch_v2_02.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
jnx_jnxequities_pts_itch_v2_02.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
jnx_jnxequities_pts_itch_v2_02.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.sequence_number.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v2_02.sequence_number.parse(range)
  local display = jnx_jnxequities_pts_itch_v2_02.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

jnx_jnxequities_pts_itch_v2_02.session = {}

-- Size: Session
jnx_jnxequities_pts_itch_v2_02.session.size = 10

-- Display: Session
jnx_jnxequities_pts_itch_v2_02.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
jnx_jnxequities_pts_itch_v2_02.session.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.session.size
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

  local display = jnx_jnxequities_pts_itch_v2_02.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Selling State: Current short selling price restriction state.

jnx_jnxequities_pts_itch_v2_02.short_selling_state = {}

-- Size: Short Selling State
jnx_jnxequities_pts_itch_v2_02.short_selling_state.size = 1

-- Parse: Short Selling State
jnx_jnxequities_pts_itch_v2_02.short_selling_state.parse = TvbRange.string

-- Display: Short Selling State
jnx_jnxequities_pts_itch_v2_02.short_selling_state.labels = {
  ["0"] = "Short Selling State: No Price Restriction (0)",
  ["1"] = "Short Selling State: Price Restriction In Effect (1)",
}

jnx_jnxequities_pts_itch_v2_02.short_selling_state.display = function(value)
  return jnx_jnxequities_pts_itch_v2_02.short_selling_state.labels[value] or "Short Selling State: Unknown("..value..")"
end

-- Dissect: Short Selling State
jnx_jnxequities_pts_itch_v2_02.short_selling_state.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.short_selling_state.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v2_02.short_selling_state.parse(range)
  local display = jnx_jnxequities_pts_itch_v2_02.short_selling_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.short_selling_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Event: Refer to Table 1 below.

jnx_jnxequities_pts_itch_v2_02.system_event = {}

-- Size: System Event
jnx_jnxequities_pts_itch_v2_02.system_event.size = 1

-- Parse: System Event
jnx_jnxequities_pts_itch_v2_02.system_event.parse = TvbRange.string

-- Display: System Event
jnx_jnxequities_pts_itch_v2_02.system_event.labels = {
  ["O"] = "System Event: Start Of Messages (O)",
  ["S"] = "System Event: Start Of System Hours (S)",
  ["Q"] = "System Event: Start Of Market Hours (Q)",
  ["M"] = "System Event: End Of Market Hours (M)",
  ["E"] = "System Event: End Of System Hours (E)",
  ["C"] = "System Event: End Of Messages (C)",
}

jnx_jnxequities_pts_itch_v2_02.system_event.display = function(value)
  return jnx_jnxequities_pts_itch_v2_02.system_event.labels[value] or "System Event: Unknown("..value..")"
end

-- Dissect: System Event
jnx_jnxequities_pts_itch_v2_02.system_event.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.system_event.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v2_02.system_event.parse(range)
  local display = jnx_jnxequities_pts_itch_v2_02.system_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.system_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading State: Current trading state.

jnx_jnxequities_pts_itch_v2_02.trading_state = {}

-- Size: Trading State
jnx_jnxequities_pts_itch_v2_02.trading_state.size = 1

-- Parse: Trading State
jnx_jnxequities_pts_itch_v2_02.trading_state.parse = TvbRange.string

-- Display: Trading State
jnx_jnxequities_pts_itch_v2_02.trading_state.labels = {
  ["T"] = "Trading State: Trading (T)",
  ["V"] = "Trading State: Suspended (V)",
}

jnx_jnxequities_pts_itch_v2_02.trading_state.display = function(value)
  return jnx_jnxequities_pts_itch_v2_02.trading_state.labels[value] or "Trading State: Unknown("..value..")"
end

-- Dissect: Trading State
jnx_jnxequities_pts_itch_v2_02.trading_state.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.trading_state.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v2_02.trading_state.parse(range)
  local display = jnx_jnxequities_pts_itch_v2_02.trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper Price Limit: Maximum tradable price.

jnx_jnxequities_pts_itch_v2_02.upper_price_limit = {}

-- Size: Upper Price Limit
jnx_jnxequities_pts_itch_v2_02.upper_price_limit.size = 4

-- Parse: Upper Price Limit
jnx_jnxequities_pts_itch_v2_02.upper_price_limit.parse = TvbRange.uint

-- Display: Upper Price Limit
jnx_jnxequities_pts_itch_v2_02.upper_price_limit.display = function(value)
  return "Upper Price Limit: "..value
end

-- Translate: Upper Price Limit
jnx_jnxequities_pts_itch_v2_02.upper_price_limit.translate = function(raw)
  return raw/10
end

-- Dissect: Upper Price Limit
jnx_jnxequities_pts_itch_v2_02.upper_price_limit.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.upper_price_limit.size
  local range = buffer(offset, length)
  local raw = jnx_jnxequities_pts_itch_v2_02.upper_price_limit.parse(range)
  local value = jnx_jnxequities_pts_itch_v2_02.upper_price_limit.translate(raw)
  local display = jnx_jnxequities_pts_itch_v2_02.upper_price_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.upper_price_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

jnx_jnxequities_pts_itch_v2_02.timestamp = {}

-- Translate: Timestamp
jnx_jnxequities_pts_itch_v2_02.timestamp.translate = function(nanoseconds, stored_seconds)
  return UInt64.new(stored_seconds) * 1000000000 + nanoseconds
end

-- Display: Timestamp
jnx_jnxequities_pts_itch_v2_02.timestamp.display = function(nanoseconds, stored_seconds, packet)
  -- Raw display mode
  if jnx_jnxequities_pts_itch_v2_02.timestamp_format == 0 then
    return "Timestamp: "..(stored_seconds * 1000000000 + nanoseconds)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_seconds + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if jnx_jnxequities_pts_itch_v2_02.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = jnx_jnxequities_pts_itch_v2_02.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
jnx_jnxequities_pts_itch_v2_02.timestamp.composite = function(buffer, offset, stored_seconds, packet, parent)
  local length = jnx_jnxequities_pts_itch_v2_02.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:uint()
  local value = jnx_jnxequities_pts_itch_v2_02.timestamp.translate(nanoseconds, stored_seconds)
  local display = jnx_jnxequities_pts_itch_v2_02.timestamp.display(nanoseconds, stored_seconds, packet)
  parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.timestamp, range, value, display)

  jnx_jnxequities_pts_itch_v2_02.seconds.generated(stored_seconds, range, packet, parent)

  display = jnx_jnxequities_pts_itch_v2_02.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
jnx_jnxequities_pts_itch_v2_02.timestamp.dissect = function(buffer, offset, packet, parent)
  if jnx_jnxequities_pts_itch_v2_02.timestamp_format ~= 0 then
    local stored_seconds = jnx_jnxequities_pts_itch_v2_02.seconds.current

    if stored_seconds ~= nil then
      return jnx_jnxequities_pts_itch_v2_02.timestamp.composite(buffer, offset, stored_seconds, packet, parent)
    end
  end

  return jnx_jnxequities_pts_itch_v2_02.nanoseconds.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Jnx JnxEquities Pts Itch 2.02
-----------------------------------------------------------------------

-- ***********************************************************************
-- Order Replaced Message: An Order Replaced Message is sent whenever an order in the order book has
-- been replaced.

jnx_jnxequities_pts_itch_v2_02.order_replaced_message = {}

-- Size: Order Replaced Message
jnx_jnxequities_pts_itch_v2_02.order_replaced_message.size =
  jnx_jnxequities_pts_itch_v2_02.nanoseconds.size + 
  jnx_jnxequities_pts_itch_v2_02.original_order_number.size + 
  jnx_jnxequities_pts_itch_v2_02.new_order_number.size + 
  jnx_jnxequities_pts_itch_v2_02.quantity.size + 
  jnx_jnxequities_pts_itch_v2_02.price.size

-- Display: Order Replaced Message
jnx_jnxequities_pts_itch_v2_02.order_replaced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replaced Message
jnx_jnxequities_pts_itch_v2_02.order_replaced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = jnx_jnxequities_pts_itch_v2_02.timestamp.dissect(buffer, index, packet, parent)

  -- Original Order Number: Integer
  index, original_order_number = jnx_jnxequities_pts_itch_v2_02.original_order_number.dissect(buffer, index, packet, parent)

  -- New Order Number: Integer
  index, new_order_number = jnx_jnxequities_pts_itch_v2_02.new_order_number.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = jnx_jnxequities_pts_itch_v2_02.quantity.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = jnx_jnxequities_pts_itch_v2_02.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replaced Message
jnx_jnxequities_pts_itch_v2_02.order_replaced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.order_replaced_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v2_02.order_replaced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v2_02.order_replaced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v2_02.order_replaced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Deleted Message: An Order Deleted Message is sent whenever an order in the order book has
-- been canceled.

jnx_jnxequities_pts_itch_v2_02.order_deleted_message = {}

-- Size: Order Deleted Message
jnx_jnxequities_pts_itch_v2_02.order_deleted_message.size =
  jnx_jnxequities_pts_itch_v2_02.nanoseconds.size + 
  jnx_jnxequities_pts_itch_v2_02.order_number.size

-- Display: Order Deleted Message
jnx_jnxequities_pts_itch_v2_02.order_deleted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Deleted Message
jnx_jnxequities_pts_itch_v2_02.order_deleted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = jnx_jnxequities_pts_itch_v2_02.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = jnx_jnxequities_pts_itch_v2_02.order_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Deleted Message
jnx_jnxequities_pts_itch_v2_02.order_deleted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.order_deleted_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v2_02.order_deleted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v2_02.order_deleted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v2_02.order_deleted_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: An Order Executed Message is sent whenever an order in the order book is
-- fully or partially executed.

jnx_jnxequities_pts_itch_v2_02.order_executed_message = {}

-- Size: Order Executed Message
jnx_jnxequities_pts_itch_v2_02.order_executed_message.size =
  jnx_jnxequities_pts_itch_v2_02.nanoseconds.size + 
  jnx_jnxequities_pts_itch_v2_02.order_number.size + 
  jnx_jnxequities_pts_itch_v2_02.executed_quantity.size + 
  jnx_jnxequities_pts_itch_v2_02.match_number.size

-- Display: Order Executed Message
jnx_jnxequities_pts_itch_v2_02.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
jnx_jnxequities_pts_itch_v2_02.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = jnx_jnxequities_pts_itch_v2_02.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = jnx_jnxequities_pts_itch_v2_02.order_number.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Integer
  index, executed_quantity = jnx_jnxequities_pts_itch_v2_02.executed_quantity.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = jnx_jnxequities_pts_itch_v2_02.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
jnx_jnxequities_pts_itch_v2_02.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.order_executed_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v2_02.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v2_02.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v2_02.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Added With Attributes Message: An Order Added with Attributes Message is generated for
-- orders with market-specific attributes accepted by the system.

jnx_jnxequities_pts_itch_v2_02.order_added_with_attributes_message = {}

-- Size: Order Added With Attributes Message
jnx_jnxequities_pts_itch_v2_02.order_added_with_attributes_message.size =
  jnx_jnxequities_pts_itch_v2_02.nanoseconds.size + 
  jnx_jnxequities_pts_itch_v2_02.order_number.size + 
  jnx_jnxequities_pts_itch_v2_02.buy_sell_indicator.size + 
  jnx_jnxequities_pts_itch_v2_02.quantity.size + 
  jnx_jnxequities_pts_itch_v2_02.orderbook_id.size + 
  jnx_jnxequities_pts_itch_v2_02.group.size + 
  jnx_jnxequities_pts_itch_v2_02.price.size + 
  jnx_jnxequities_pts_itch_v2_02.attribution.size + 
  jnx_jnxequities_pts_itch_v2_02.order_type.size

-- Display: Order Added With Attributes Message
jnx_jnxequities_pts_itch_v2_02.order_added_with_attributes_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Added With Attributes Message
jnx_jnxequities_pts_itch_v2_02.order_added_with_attributes_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = jnx_jnxequities_pts_itch_v2_02.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = jnx_jnxequities_pts_itch_v2_02.order_number.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alpha
  index, buy_sell_indicator = jnx_jnxequities_pts_itch_v2_02.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = jnx_jnxequities_pts_itch_v2_02.quantity.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Alpha
  index, orderbook_id = jnx_jnxequities_pts_itch_v2_02.orderbook_id.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = jnx_jnxequities_pts_itch_v2_02.group.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = jnx_jnxequities_pts_itch_v2_02.price.dissect(buffer, index, packet, parent)

  -- Attribution: Alpha
  index, attribution = jnx_jnxequities_pts_itch_v2_02.attribution.dissect(buffer, index, packet, parent)

  -- Order Type: Alpha
  index, order_type = jnx_jnxequities_pts_itch_v2_02.order_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Added With Attributes Message
jnx_jnxequities_pts_itch_v2_02.order_added_with_attributes_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.order_added_with_attributes_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v2_02.order_added_with_attributes_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v2_02.order_added_with_attributes_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v2_02.order_added_with_attributes_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Added Message No Attributes: An Order Added Message is generated for normal orders accepted
-- by the system.

jnx_jnxequities_pts_itch_v2_02.order_added_message_no_attributes = {}

-- Size: Order Added Message No Attributes
jnx_jnxequities_pts_itch_v2_02.order_added_message_no_attributes.size =
  jnx_jnxequities_pts_itch_v2_02.nanoseconds.size + 
  jnx_jnxequities_pts_itch_v2_02.order_number.size + 
  jnx_jnxequities_pts_itch_v2_02.buy_sell_indicator.size + 
  jnx_jnxequities_pts_itch_v2_02.quantity.size + 
  jnx_jnxequities_pts_itch_v2_02.orderbook_id.size + 
  jnx_jnxequities_pts_itch_v2_02.group.size + 
  jnx_jnxequities_pts_itch_v2_02.price.size

-- Display: Order Added Message No Attributes
jnx_jnxequities_pts_itch_v2_02.order_added_message_no_attributes.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Added Message No Attributes
jnx_jnxequities_pts_itch_v2_02.order_added_message_no_attributes.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = jnx_jnxequities_pts_itch_v2_02.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = jnx_jnxequities_pts_itch_v2_02.order_number.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alpha
  index, buy_sell_indicator = jnx_jnxequities_pts_itch_v2_02.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = jnx_jnxequities_pts_itch_v2_02.quantity.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Alpha
  index, orderbook_id = jnx_jnxequities_pts_itch_v2_02.orderbook_id.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = jnx_jnxequities_pts_itch_v2_02.group.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = jnx_jnxequities_pts_itch_v2_02.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Added Message No Attributes
jnx_jnxequities_pts_itch_v2_02.order_added_message_no_attributes.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.order_added_message_no_attributes, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v2_02.order_added_message_no_attributes.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v2_02.order_added_message_no_attributes.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v2_02.order_added_message_no_attributes.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Short Selling Price Restriction State Message: A Short Selling Price Restriction State Message
-- indicates the current short selling price restriction state of an order book.

jnx_jnxequities_pts_itch_v2_02.short_selling_price_restriction_state_message = {}

-- Size: Short Selling Price Restriction State Message
jnx_jnxequities_pts_itch_v2_02.short_selling_price_restriction_state_message.size =
  jnx_jnxequities_pts_itch_v2_02.nanoseconds.size + 
  jnx_jnxequities_pts_itch_v2_02.orderbook_id.size + 
  jnx_jnxequities_pts_itch_v2_02.group.size + 
  jnx_jnxequities_pts_itch_v2_02.short_selling_state.size

-- Display: Short Selling Price Restriction State Message
jnx_jnxequities_pts_itch_v2_02.short_selling_price_restriction_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Short Selling Price Restriction State Message
jnx_jnxequities_pts_itch_v2_02.short_selling_price_restriction_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = jnx_jnxequities_pts_itch_v2_02.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Alpha
  index, orderbook_id = jnx_jnxequities_pts_itch_v2_02.orderbook_id.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = jnx_jnxequities_pts_itch_v2_02.group.dissect(buffer, index, packet, parent)

  -- Short Selling State: Alpha
  index, short_selling_state = jnx_jnxequities_pts_itch_v2_02.short_selling_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Short Selling Price Restriction State Message
jnx_jnxequities_pts_itch_v2_02.short_selling_price_restriction_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.short_selling_price_restriction_state_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v2_02.short_selling_price_restriction_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v2_02.short_selling_price_restriction_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v2_02.short_selling_price_restriction_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading State Message: A Trading State Message indicates the current trading state of an order
-- book.

jnx_jnxequities_pts_itch_v2_02.trading_state_message = {}

-- Size: Trading State Message
jnx_jnxequities_pts_itch_v2_02.trading_state_message.size =
  jnx_jnxequities_pts_itch_v2_02.nanoseconds.size + 
  jnx_jnxequities_pts_itch_v2_02.orderbook_id.size + 
  jnx_jnxequities_pts_itch_v2_02.group.size + 
  jnx_jnxequities_pts_itch_v2_02.trading_state.size

-- Display: Trading State Message
jnx_jnxequities_pts_itch_v2_02.trading_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading State Message
jnx_jnxequities_pts_itch_v2_02.trading_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = jnx_jnxequities_pts_itch_v2_02.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Alpha
  index, orderbook_id = jnx_jnxequities_pts_itch_v2_02.orderbook_id.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = jnx_jnxequities_pts_itch_v2_02.group.dissect(buffer, index, packet, parent)

  -- Trading State: Alpha
  index, trading_state = jnx_jnxequities_pts_itch_v2_02.trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading State Message
jnx_jnxequities_pts_itch_v2_02.trading_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.trading_state_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v2_02.trading_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v2_02.trading_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v2_02.trading_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Orderbook Directory Message: Orderbook Directory Messages provide information about order books
-- available in the Japannext PTS execution system.

jnx_jnxequities_pts_itch_v2_02.orderbook_directory_message = {}

-- Size: Orderbook Directory Message
jnx_jnxequities_pts_itch_v2_02.orderbook_directory_message.size =
  jnx_jnxequities_pts_itch_v2_02.nanoseconds.size + 
  jnx_jnxequities_pts_itch_v2_02.orderbook_id.size + 
  jnx_jnxequities_pts_itch_v2_02.orderbook_code.size + 
  jnx_jnxequities_pts_itch_v2_02.group.size + 
  jnx_jnxequities_pts_itch_v2_02.round_lot_size.size + 
  jnx_jnxequities_pts_itch_v2_02.price_tick_size_table_id.size + 
  jnx_jnxequities_pts_itch_v2_02.price_decimals.size + 
  jnx_jnxequities_pts_itch_v2_02.upper_price_limit.size + 
  jnx_jnxequities_pts_itch_v2_02.lower_price_limit.size

-- Display: Orderbook Directory Message
jnx_jnxequities_pts_itch_v2_02.orderbook_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orderbook Directory Message
jnx_jnxequities_pts_itch_v2_02.orderbook_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = jnx_jnxequities_pts_itch_v2_02.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Alpha
  index, orderbook_id = jnx_jnxequities_pts_itch_v2_02.orderbook_id.dissect(buffer, index, packet, parent)

  -- Orderbook Code: Alpha
  index, orderbook_code = jnx_jnxequities_pts_itch_v2_02.orderbook_code.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = jnx_jnxequities_pts_itch_v2_02.group.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Integer
  index, round_lot_size = jnx_jnxequities_pts_itch_v2_02.round_lot_size.dissect(buffer, index, packet, parent)

  -- Price Tick Size Table Id: Integer
  index, price_tick_size_table_id = jnx_jnxequities_pts_itch_v2_02.price_tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Price Decimals: Integer
  index, price_decimals = jnx_jnxequities_pts_itch_v2_02.price_decimals.dissect(buffer, index, packet, parent)

  -- Upper Price Limit: Integer
  index, upper_price_limit = jnx_jnxequities_pts_itch_v2_02.upper_price_limit.dissect(buffer, index, packet, parent)

  -- Lower Price Limit: Integer
  index, lower_price_limit = jnx_jnxequities_pts_itch_v2_02.lower_price_limit.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Orderbook Directory Message
jnx_jnxequities_pts_itch_v2_02.orderbook_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.orderbook_directory_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v2_02.orderbook_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v2_02.orderbook_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v2_02.orderbook_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Tick Size Message: Price Tick Size Messages define a set of price tick size tables.

jnx_jnxequities_pts_itch_v2_02.price_tick_size_message = {}

-- Size: Price Tick Size Message
jnx_jnxequities_pts_itch_v2_02.price_tick_size_message.size =
  jnx_jnxequities_pts_itch_v2_02.nanoseconds.size + 
  jnx_jnxequities_pts_itch_v2_02.price_tick_size_table_id.size + 
  jnx_jnxequities_pts_itch_v2_02.price_tick_size.size + 
  jnx_jnxequities_pts_itch_v2_02.price_start.size

-- Display: Price Tick Size Message
jnx_jnxequities_pts_itch_v2_02.price_tick_size_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Tick Size Message
jnx_jnxequities_pts_itch_v2_02.price_tick_size_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = jnx_jnxequities_pts_itch_v2_02.timestamp.dissect(buffer, index, packet, parent)

  -- Price Tick Size Table Id: Integer
  index, price_tick_size_table_id = jnx_jnxequities_pts_itch_v2_02.price_tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Price Tick Size: Integer
  index, price_tick_size = jnx_jnxequities_pts_itch_v2_02.price_tick_size.dissect(buffer, index, packet, parent)

  -- Price Start: Integer
  index, price_start = jnx_jnxequities_pts_itch_v2_02.price_start.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Tick Size Message
jnx_jnxequities_pts_itch_v2_02.price_tick_size_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.price_tick_size_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v2_02.price_tick_size_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v2_02.price_tick_size_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v2_02.price_tick_size_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: System Event Messages denote data feed, system, and market events.

jnx_jnxequities_pts_itch_v2_02.system_event_message = {}

-- Size: System Event Message
jnx_jnxequities_pts_itch_v2_02.system_event_message.size =
  jnx_jnxequities_pts_itch_v2_02.nanoseconds.size + 
  jnx_jnxequities_pts_itch_v2_02.group.size + 
  jnx_jnxequities_pts_itch_v2_02.system_event.size

-- Display: System Event Message
jnx_jnxequities_pts_itch_v2_02.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
jnx_jnxequities_pts_itch_v2_02.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = jnx_jnxequities_pts_itch_v2_02.timestamp.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = jnx_jnxequities_pts_itch_v2_02.group.dissect(buffer, index, packet, parent)

  -- System Event: Alpha
  index, system_event = jnx_jnxequities_pts_itch_v2_02.system_event.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
jnx_jnxequities_pts_itch_v2_02.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.system_event_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v2_02.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v2_02.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v2_02.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Seconds Message: A Timestamp – Seconds Message is sent for every second in which at least one
-- other message type is sent.

jnx_jnxequities_pts_itch_v2_02.seconds_message = {}

-- Size: Seconds Message
jnx_jnxequities_pts_itch_v2_02.seconds_message.size =
  jnx_jnxequities_pts_itch_v2_02.seconds.size

-- Display: Seconds Message
jnx_jnxequities_pts_itch_v2_02.seconds_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Seconds Message
jnx_jnxequities_pts_itch_v2_02.seconds_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = jnx_jnxequities_pts_itch_v2_02.seconds.dissect(buffer, index, packet, parent)

  -- Store Seconds Value
  jnx_jnxequities_pts_itch_v2_02.seconds.current = seconds

  if not packet.visited then
    jnx_jnxequities_pts_itch_v2_02.conversation.current.seconds.last = seconds
  end

  return index
end

-- Dissect: Seconds Message
jnx_jnxequities_pts_itch_v2_02.seconds_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.seconds_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v2_02.seconds_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v2_02.seconds_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v2_02.seconds_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

jnx_jnxequities_pts_itch_v2_02.payload = {}

-- Dispatch: Payload
jnx_jnxequities_pts_itch_v2_02.payload.dispatch = {
  ["T"] = jnx_jnxequities_pts_itch_v2_02.seconds_message.dissect,
  ["S"] = jnx_jnxequities_pts_itch_v2_02.system_event_message.dissect,
  ["L"] = jnx_jnxequities_pts_itch_v2_02.price_tick_size_message.dissect,
  ["R"] = jnx_jnxequities_pts_itch_v2_02.orderbook_directory_message.dissect,
  ["H"] = jnx_jnxequities_pts_itch_v2_02.trading_state_message.dissect,
  ["Y"] = jnx_jnxequities_pts_itch_v2_02.short_selling_price_restriction_state_message.dissect,
  ["A"] = jnx_jnxequities_pts_itch_v2_02.order_added_message_no_attributes.dissect,
  ["F"] = jnx_jnxequities_pts_itch_v2_02.order_added_with_attributes_message.dissect,
  ["E"] = jnx_jnxequities_pts_itch_v2_02.order_executed_message.dissect,
  ["D"] = jnx_jnxequities_pts_itch_v2_02.order_deleted_message.dissect,
  ["U"] = jnx_jnxequities_pts_itch_v2_02.order_replaced_message.dissect,
}

-- Dissect: Payload
jnx_jnxequities_pts_itch_v2_02.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = jnx_jnxequities_pts_itch_v2_02.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

jnx_jnxequities_pts_itch_v2_02.message_header = {}

-- Size: Message Header
jnx_jnxequities_pts_itch_v2_02.message_header.size =
  jnx_jnxequities_pts_itch_v2_02.message_length.size + 
  jnx_jnxequities_pts_itch_v2_02.message_type.size

-- Display: Message Header
jnx_jnxequities_pts_itch_v2_02.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
jnx_jnxequities_pts_itch_v2_02.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = jnx_jnxequities_pts_itch_v2_02.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 11 values
  index, message_type = jnx_jnxequities_pts_itch_v2_02.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
jnx_jnxequities_pts_itch_v2_02.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.message_header, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v2_02.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v2_02.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v2_02.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

jnx_jnxequities_pts_itch_v2_02.message = {}

-- Read runtime size of: Message
jnx_jnxequities_pts_itch_v2_02.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
jnx_jnxequities_pts_itch_v2_02.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
jnx_jnxequities_pts_itch_v2_02.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and jnx_jnxequities_pts_itch_v2_02.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.message_sequence_number, UInt64.new(jnx_jnxequities_pts_itch_v2_02.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = jnx_jnxequities_pts_itch_v2_02.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 11 branches
  index = jnx_jnxequities_pts_itch_v2_02.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
jnx_jnxequities_pts_itch_v2_02.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = jnx_jnxequities_pts_itch_v2_02.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.message, buffer(offset, 0))
    local current = jnx_jnxequities_pts_itch_v2_02.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = jnx_jnxequities_pts_itch_v2_02.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    jnx_jnxequities_pts_itch_v2_02.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

jnx_jnxequities_pts_itch_v2_02.end_of_session = {}

-- Display: End Of Session
jnx_jnxequities_pts_itch_v2_02.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
jnx_jnxequities_pts_itch_v2_02.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = jnx_jnxequities_pts_itch_v2_02.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

jnx_jnxequities_pts_itch_v2_02.heartbeat = {}

-- Display: Heartbeat
jnx_jnxequities_pts_itch_v2_02.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
jnx_jnxequities_pts_itch_v2_02.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = jnx_jnxequities_pts_itch_v2_02.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

jnx_jnxequities_pts_itch_v2_02.messages = {}

-- Dispatch: Messages
jnx_jnxequities_pts_itch_v2_02.messages.dispatch = {
  [0] = jnx_jnxequities_pts_itch_v2_02.heartbeat.dissect,
  [65535] = jnx_jnxequities_pts_itch_v2_02.end_of_session.dissect,
}

-- Dissect: Messages
jnx_jnxequities_pts_itch_v2_02.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = jnx_jnxequities_pts_itch_v2_02.messages.dispatch[message_count]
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
    offset = jnx_jnxequities_pts_itch_v2_02.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

jnx_jnxequities_pts_itch_v2_02.packet_header = {}

-- Size: Packet Header
jnx_jnxequities_pts_itch_v2_02.packet_header.size =
  jnx_jnxequities_pts_itch_v2_02.session.size + 
  jnx_jnxequities_pts_itch_v2_02.sequence_number.size + 
  jnx_jnxequities_pts_itch_v2_02.message_count.size

-- Display: Packet Header
jnx_jnxequities_pts_itch_v2_02.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
jnx_jnxequities_pts_itch_v2_02.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = jnx_jnxequities_pts_itch_v2_02.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = jnx_jnxequities_pts_itch_v2_02.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = jnx_jnxequities_pts_itch_v2_02.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  jnx_jnxequities_pts_itch_v2_02.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
jnx_jnxequities_pts_itch_v2_02.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02.fields.packet_header, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v2_02.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v2_02.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v2_02.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

jnx_jnxequities_pts_itch_v2_02.packet = {}

-- Verify required size of Udp packet
jnx_jnxequities_pts_itch_v2_02.packet.requiredsize = function(buffer)
  return buffer:len() >= jnx_jnxequities_pts_itch_v2_02.packet_header.size
end

-- Dissect Packet
jnx_jnxequities_pts_itch_v2_02.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = jnx_jnxequities_pts_itch_v2_02.conversation.data(packet)
  if not packet.visited then
    data.seconds.frames[packet.number] = data.seconds.last
  end
  jnx_jnxequities_pts_itch_v2_02.seconds.current = data.seconds.frames[packet.number]
  jnx_jnxequities_pts_itch_v2_02.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = jnx_jnxequities_pts_itch_v2_02.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = jnx_jnxequities_pts_itch_v2_02.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_jnx_jnxequities_pts_itch_v2_02.init()
  jnx_jnxequities_pts_itch_v2_02.seconds.current = nil
  jnx_jnxequities_pts_itch_v2_02.conversation.current = nil
  jnx_jnxequities_pts_itch_v2_02.conversation.flows = {}
end

-- Dissector for Jnx JnxEquities Pts Itch 2.02
function omi_jnx_jnxequities_pts_itch_v2_02.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_jnx_jnxequities_pts_itch_v2_02.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_jnx_jnxequities_pts_itch_v2_02, buffer(), omi_jnx_jnxequities_pts_itch_v2_02.description, "("..buffer:len().." Bytes)")
  return jnx_jnxequities_pts_itch_v2_02.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Jnx JnxEquities Pts Itch 2.02 (Udp)
local function omi_jnx_jnxequities_pts_itch_v2_02_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not jnx_jnxequities_pts_itch_v2_02.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_jnx_jnxequities_pts_itch_v2_02
  omi_jnx_jnxequities_pts_itch_v2_02.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Jnx JnxEquities Pts Itch 2.02
omi_jnx_jnxequities_pts_itch_v2_02:register_heuristic("udp", omi_jnx_jnxequities_pts_itch_v2_02_udp_heuristic)

-- Register Jnx JnxEquities Pts Itch 2.02 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_jnx_jnxequities_pts_itch_v2_02)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Japannext Securities
--   Version: 2.02
--   Date: Thursday, July 2, 2026
--   Specification: JNX_ITCH_Market_Data_Specification_Equities_2.02.pdf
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
