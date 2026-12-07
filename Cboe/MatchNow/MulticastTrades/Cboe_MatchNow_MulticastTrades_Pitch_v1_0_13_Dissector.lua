-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe MatchNow MulticastTrades Pitch 1.0.13 Protocol
local omi_cboe_matchnow_multicasttrades_pitch_v1_0_13 = Proto("Omi.Cboe.MatchNow.MulticastTrades.Pitch.v1.0.13", "Cboe MatchNow MulticastTrades Pitch 1.0.13")

-- Protocol table
local cboe_matchnow_multicasttrades_pitch_v1_0_13 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe MatchNow MulticastTrades Pitch 1.0.13 Fields
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.buy_broker_number = ProtoField.new("Buy Broker Number", "cboe.matchnow.multicasttrades.pitch.v1.0.13.buybrokernumber", ftypes.UINT16, nil, nil, nil, "Broker number of the buyer of the trade (or 1 for anonymous).")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.conditional = ProtoField.new("Conditional", "cboe.matchnow.multicasttrades.pitch.v1.0.13.conditional", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "0 = Regular Trade, 1 = Conditional Trade.")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.execution_id = ProtoField.new("Execution Id", "cboe.matchnow.multicasttrades.pitch.v1.0.13.executionid", ftypes.UINT64, nil, nil, nil, "MATCHNow generated day-unique execution identifier of this execution. Execution Id is also referenced in the Trade Break message (Trade Condition 'X').")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.length = ProtoField.new("Length", "cboe.matchnow.multicasttrades.pitch.v1.0.13.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.listing_exchange = ProtoField.new("Listing Exchange", "cboe.matchnow.multicasttrades.pitch.v1.0.13.listingexchange", ftypes.STRING, nil, nil, nil, "Exchange codes of the listing exchange.")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.message_count = ProtoField.new("Message Count", "cboe.matchnow.multicasttrades.pitch.v1.0.13.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.message_length = ProtoField.new("Message Length", "cboe.matchnow.multicasttrades.pitch.v1.0.13.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.message_type = ProtoField.new("Message Type", "cboe.matchnow.multicasttrades.pitch.v1.0.13.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.odd_lot = ProtoField.new("Odd Lot", "cboe.matchnow.multicasttrades.pitch.v1.0.13.oddlot", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "0 = Regular Trade, 1 = Odd Lot Trade.")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.price = ProtoField.new("Price", "cboe.matchnow.multicasttrades.pitch.v1.0.13.price", ftypes.DOUBLE, nil, nil, nil, "The price of the trade.")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.quantity = ProtoField.new("Quantity", "cboe.matchnow.multicasttrades.pitch.v1.0.13.quantity", ftypes.UINT32, nil, nil, nil, "Incremental number of shares executed or reported (see Trade Condition).")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.reserved_2 = ProtoField.new("Reserved 2", "cboe.matchnow.multicasttrades.pitch.v1.0.13.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved (undefined).")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.reserved_3 = ProtoField.new("Reserved 3", "cboe.matchnow.multicasttrades.pitch.v1.0.13.reserved3", ftypes.BYTES, nil, nil, nil, "Reserved (undefined).")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.reserved_4 = ProtoField.new("Reserved 4", "cboe.matchnow.multicasttrades.pitch.v1.0.13.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved (undefined).")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.sell_broker_number = ProtoField.new("Sell Broker Number", "cboe.matchnow.multicasttrades.pitch.v1.0.13.sellbrokernumber", ftypes.UINT16, nil, nil, nil, "Broker number of the seller of the trade (or 1 for anonymous).")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.sequence = ProtoField.new("Sequence", "cboe.matchnow.multicasttrades.pitch.v1.0.13.sequence", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.symbol = ProtoField.new("Symbol", "cboe.matchnow.multicasttrades.pitch.v1.0.13.symbol", ftypes.STRING, nil, nil, nil, "Symbol (right padded with spaces).")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.timestamp_utc = ProtoField.new("Timestamp", "cboe.matchnow.multicasttrades.pitch.v1.0.13.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message was generated.")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.timestamp = ProtoField.new("Timestamp", "cboe.matchnow.multicasttrades.pitch.v1.0.13.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message was generated.")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.total_volume = ProtoField.new("Total Volume", "cboe.matchnow.multicasttrades.pitch.v1.0.13.totalvolume", ftypes.UINT32, nil, nil, nil, "Total number of shares traded in this symbol during the current trading session (may decrease if the Trade Condition field indicates a trade break).")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.trade_condition = ProtoField.new("Trade Condition", "cboe.matchnow.multicasttrades.pitch.v1.0.13.tradecondition", ftypes.STRING, nil, nil, nil, "Trade condition code.")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.trade_flags = ProtoField.new("Trade Flags", "cboe.matchnow.multicasttrades.pitch.v1.0.13.tradeflags", ftypes.STRING, nil, nil, nil, "Trade flags.")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.trading_status = ProtoField.new("Trading Status", "cboe.matchnow.multicasttrades.pitch.v1.0.13.tradingstatus", ftypes.STRING, nil, nil, nil, "Current trading status code.")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.unit = ProtoField.new("Unit", "cboe.matchnow.multicasttrades.pitch.v1.0.13.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.unused_6 = ProtoField.new("Unused 6", "cboe.matchnow.multicasttrades.pitch.v1.0.13.unused6", ftypes.UINT8, nil, base.DEC, 0xFC, "Reserved.")

-- Cboe MatchNow MulticastTrades Pitch 1.0.13 Framing
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.message = ProtoField.new("Message", "cboe.matchnow.multicasttrades.pitch.v1.0.13.message", ftypes.STRING)
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.message_header = ProtoField.new("Message Header", "cboe.matchnow.multicasttrades.pitch.v1.0.13.messageheader", ftypes.STRING)
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.packet = ProtoField.new("Packet", "cboe.matchnow.multicasttrades.pitch.v1.0.13.packet", ftypes.STRING, nil, nil, nil, "Pitch Udp Packet")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.packet_header = ProtoField.new("Packet Header", "cboe.matchnow.multicasttrades.pitch.v1.0.13.packetheader", ftypes.STRING)

-- Cboe MatchNow MulticastTrades 1.0.13 Application Messages
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.end_of_session_message = ProtoField.new("End Of Session Message", "cboe.matchnow.multicasttrades.pitch.v1.0.13.endofsessionmessage", ftypes.STRING, nil, nil, nil, "Sent for each unit when the unit shuts down. No additional sequenced messages will be delivered for this unit, but heartbeats from the unit may be received.")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.trade_message = ProtoField.new("Trade Message", "cboe.matchnow.multicasttrades.pitch.v1.0.13.trademessage", ftypes.STRING, nil, nil, nil, "Sends the trade price, trade quantity, execution id, and trade condition of a trade as well as the cumulative volume for the trading session. A Trade message will be sent for each execution, but not every Trade message indicates a trade. Trade Condition = X (Trade Break) is sent whenever an execution is broken.")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.trading_status_message = ProtoField.new("Trading Status Message", "cboe.matchnow.multicasttrades.pitch.v1.0.13.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "Indicates the current trading status of a security in the MATCHNow system (9:30 a.m. - 4:00 p.m. ET). Sequenced Trading Status messages are sent upon system startup for all active securities with Trading Status = S (suspended).")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.unit_clear_message = ProtoField.new("Unit Clear Message", "cboe.matchnow.multicasttrades.pitch.v1.0.13.unitclearmessage", ftypes.STRING, nil, nil, nil, "Instructs feed recipients to clear all orders for the Cboe Canada order book in the unit specified in the Sequenced Unit Header. Distributed in rare recovery events such as a data center fail-over.")

-- Cboe MatchNow MulticastTrades Pitch 1.0.13 Generated Fields
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.message_index = ProtoField.new("Message Index", "cboe.matchnow.multicasttrades.pitch.v1.0.13.messageindex", ftypes.UINT16)
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cboe.matchnow.multicasttrades.pitch.v1.0.13.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Cboe MatchNow MulticastTrades Pitch 1.0.13 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_matchnow_multicasttrades_pitch_v1_0_13.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe MatchNow MulticastTrades Pitch 1.0.13 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Cboe MatchNow MulticastTrades Pitch 1.0.13 Show Options
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.show_application_messages then
    show.application_messages = omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.show_headers then
    show.headers = omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.show_headers
  end
  if show.padding ~= omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.show_padding then
    show.padding = omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.show_padding
  end
  if show.structs ~= omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.show_structs then
    show.structs = omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.show_indexes then
    show.indexes = omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.show_indexes
  end
  if show.sequences ~= omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.show_sequences then
    show.sequences = omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.show_sequences
  end
  if cboe_matchnow_multicasttrades_pitch_v1_0_13.timestamp_format ~= omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.timestamp_format then
    cboe_matchnow_multicasttrades_pitch_v1_0_13.timestamp_format = omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.prefs.timestamp_format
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
-- Cboe MatchNow MulticastTrades Pitch 1.0.13 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Buy Broker Number: Broker number of the buyer of the trade (or 1 for anonymous).

cboe_matchnow_multicasttrades_pitch_v1_0_13.buy_broker_number = {}

-- Size: Buy Broker Number
cboe_matchnow_multicasttrades_pitch_v1_0_13.buy_broker_number.size = 2

-- Parse: Buy Broker Number
cboe_matchnow_multicasttrades_pitch_v1_0_13.buy_broker_number.parse = TvbRange.le_uint

-- Display: Buy Broker Number
cboe_matchnow_multicasttrades_pitch_v1_0_13.buy_broker_number.display = function(value)
  return "Buy Broker Number: "..value
end

-- Dissect: Buy Broker Number
cboe_matchnow_multicasttrades_pitch_v1_0_13.buy_broker_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_matchnow_multicasttrades_pitch_v1_0_13.buy_broker_number.size
  local range = buffer(offset, length)
  local value = cboe_matchnow_multicasttrades_pitch_v1_0_13.buy_broker_number.parse(range)
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.buy_broker_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.buy_broker_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Id: MATCHNow generated day-unique execution identifier of this execution. Execution Id
-- is also referenced in the Trade Break message (Trade Condition 'X').

cboe_matchnow_multicasttrades_pitch_v1_0_13.execution_id = {}

-- Size: Execution Id
cboe_matchnow_multicasttrades_pitch_v1_0_13.execution_id.size = 8

-- Parse: Execution Id
cboe_matchnow_multicasttrades_pitch_v1_0_13.execution_id.parse = TvbRange.le_uint64

-- Display: Execution Id
cboe_matchnow_multicasttrades_pitch_v1_0_13.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
cboe_matchnow_multicasttrades_pitch_v1_0_13.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_matchnow_multicasttrades_pitch_v1_0_13.execution_id.size
  local range = buffer(offset, length)
  local value = cboe_matchnow_multicasttrades_pitch_v1_0_13.execution_id.parse(range)
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_matchnow_multicasttrades_pitch_v1_0_13.length = {}

-- Size: Length
cboe_matchnow_multicasttrades_pitch_v1_0_13.length.size = 2

-- Parse: Length
cboe_matchnow_multicasttrades_pitch_v1_0_13.length.parse = TvbRange.le_uint

-- Display: Length
cboe_matchnow_multicasttrades_pitch_v1_0_13.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_matchnow_multicasttrades_pitch_v1_0_13.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_matchnow_multicasttrades_pitch_v1_0_13.length.size
  local range = buffer(offset, length)
  local value = cboe_matchnow_multicasttrades_pitch_v1_0_13.length.parse(range)
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Listing Exchange: Exchange codes of the listing exchange.

cboe_matchnow_multicasttrades_pitch_v1_0_13.listing_exchange = {}

-- Size: Listing Exchange
cboe_matchnow_multicasttrades_pitch_v1_0_13.listing_exchange.size = 4

-- Display: Listing Exchange
cboe_matchnow_multicasttrades_pitch_v1_0_13.listing_exchange.labels = {
  ["TSX"] = "Listing Exchange: Toronto Stock Exchange (TSX)",
  ["TSXV"] = "Listing Exchange: Tsx Venture Exchange (TSXV)",
  ["CSE"] = "Listing Exchange: Canadian Securities Exchange (CSE)",
  ["NEOL"] = "Listing Exchange: Cboe Canada Neo L (NEOL)",
}

cboe_matchnow_multicasttrades_pitch_v1_0_13.listing_exchange.display = function(value)
  return cboe_matchnow_multicasttrades_pitch_v1_0_13.listing_exchange.labels[value] or "Listing Exchange: Unknown("..value..")"
end

-- Dissect: Listing Exchange
cboe_matchnow_multicasttrades_pitch_v1_0_13.listing_exchange.dissect = function(buffer, offset, packet, parent)
  local length = cboe_matchnow_multicasttrades_pitch_v1_0_13.listing_exchange.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.listing_exchange.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.listing_exchange, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_matchnow_multicasttrades_pitch_v1_0_13.message_count = {}

-- Size: Message Count
cboe_matchnow_multicasttrades_pitch_v1_0_13.message_count.size = 1

-- Parse: Message Count
cboe_matchnow_multicasttrades_pitch_v1_0_13.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_matchnow_multicasttrades_pitch_v1_0_13.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_matchnow_multicasttrades_pitch_v1_0_13.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_matchnow_multicasttrades_pitch_v1_0_13.message_count.size
  local range = buffer(offset, length)
  local value = cboe_matchnow_multicasttrades_pitch_v1_0_13.message_count.parse(range)
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_matchnow_multicasttrades_pitch_v1_0_13.message_length = {}

-- Size: Message Length
cboe_matchnow_multicasttrades_pitch_v1_0_13.message_length.size = 1

-- Parse: Message Length
cboe_matchnow_multicasttrades_pitch_v1_0_13.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_matchnow_multicasttrades_pitch_v1_0_13.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_matchnow_multicasttrades_pitch_v1_0_13.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_matchnow_multicasttrades_pitch_v1_0_13.message_length.size
  local range = buffer(offset, length)
  local value = cboe_matchnow_multicasttrades_pitch_v1_0_13.message_length.parse(range)
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_matchnow_multicasttrades_pitch_v1_0_13.message_type = {}

-- Size: Message Type
cboe_matchnow_multicasttrades_pitch_v1_0_13.message_type.size = 1

-- Parse: Message Type
cboe_matchnow_multicasttrades_pitch_v1_0_13.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_matchnow_multicasttrades_pitch_v1_0_13.message_type.display = function(value)
  if value == 0x97 then
    return "Message Type: Unit Clear Message (0x97)"
  end
  if value == 0x43 then
    return "Message Type: Trading Status Message (0x43)"
  end
  if value == 0x42 then
    return "Message Type: Trade Message (0x42)"
  end
  if value == 0x2D then
    return "Message Type: End Of Session Message (0x2D)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_matchnow_multicasttrades_pitch_v1_0_13.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_matchnow_multicasttrades_pitch_v1_0_13.message_type.size
  local range = buffer(offset, length)
  local value = cboe_matchnow_multicasttrades_pitch_v1_0_13.message_type.parse(range)
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: The price of the trade.

cboe_matchnow_multicasttrades_pitch_v1_0_13.price = {}

-- Size: Price
cboe_matchnow_multicasttrades_pitch_v1_0_13.price.size = 8

-- Parse: Price
cboe_matchnow_multicasttrades_pitch_v1_0_13.price.parse = TvbRange.le_uint64

-- Display: Price
cboe_matchnow_multicasttrades_pitch_v1_0_13.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
cboe_matchnow_multicasttrades_pitch_v1_0_13.price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price
cboe_matchnow_multicasttrades_pitch_v1_0_13.price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_matchnow_multicasttrades_pitch_v1_0_13.price.size
  local range = buffer(offset, length)
  local raw = cboe_matchnow_multicasttrades_pitch_v1_0_13.price.parse(range)
  local value = cboe_matchnow_multicasttrades_pitch_v1_0_13.price.translate(raw)
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Incremental number of shares executed or reported (see Trade Condition).

cboe_matchnow_multicasttrades_pitch_v1_0_13.quantity = {}

-- Size: Quantity
cboe_matchnow_multicasttrades_pitch_v1_0_13.quantity.size = 4

-- Parse: Quantity
cboe_matchnow_multicasttrades_pitch_v1_0_13.quantity.parse = TvbRange.le_uint

-- Display: Quantity
cboe_matchnow_multicasttrades_pitch_v1_0_13.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
cboe_matchnow_multicasttrades_pitch_v1_0_13.quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_matchnow_multicasttrades_pitch_v1_0_13.quantity.size
  local range = buffer(offset, length)
  local value = cboe_matchnow_multicasttrades_pitch_v1_0_13.quantity.parse(range)
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 2: Reserved (undefined).

cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_2 = {}

-- Size: Reserved 2
cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_2.size = 2

-- Parse: Reserved 2
cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_2.size
  local range = buffer(offset, length)
  local value = cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_2.parse(range):tohex(false, " ")
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 3: Reserved (undefined).

cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_3 = {}

-- Size: Reserved 3
cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_3.size = 3

-- Parse: Reserved 3
cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_3.parse = TvbRange.bytes

-- Display: Reserved 3
cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_3.size
  local range = buffer(offset, length)
  local value = cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_3.parse(range):tohex(false, " ")
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.reserved_3, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Reserved (undefined).

cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_4 = {}

-- Size: Reserved 4
cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_4.size = 4

-- Parse: Reserved 4
cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_4.size
  local range = buffer(offset, length)
  local value = cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_4.parse(range):tohex(false, " ")
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Broker Number: Broker number of the seller of the trade (or 1 for anonymous).

cboe_matchnow_multicasttrades_pitch_v1_0_13.sell_broker_number = {}

-- Size: Sell Broker Number
cboe_matchnow_multicasttrades_pitch_v1_0_13.sell_broker_number.size = 2

-- Parse: Sell Broker Number
cboe_matchnow_multicasttrades_pitch_v1_0_13.sell_broker_number.parse = TvbRange.le_uint

-- Display: Sell Broker Number
cboe_matchnow_multicasttrades_pitch_v1_0_13.sell_broker_number.display = function(value)
  return "Sell Broker Number: "..value
end

-- Dissect: Sell Broker Number
cboe_matchnow_multicasttrades_pitch_v1_0_13.sell_broker_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_matchnow_multicasttrades_pitch_v1_0_13.sell_broker_number.size
  local range = buffer(offset, length)
  local value = cboe_matchnow_multicasttrades_pitch_v1_0_13.sell_broker_number.parse(range)
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.sell_broker_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.sell_broker_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Sequence Number of the first message to follow this header

cboe_matchnow_multicasttrades_pitch_v1_0_13.sequence = {}

-- Size: Sequence
cboe_matchnow_multicasttrades_pitch_v1_0_13.sequence.size = 4

-- Parse: Sequence
cboe_matchnow_multicasttrades_pitch_v1_0_13.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_matchnow_multicasttrades_pitch_v1_0_13.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_matchnow_multicasttrades_pitch_v1_0_13.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_matchnow_multicasttrades_pitch_v1_0_13.sequence.size
  local range = buffer(offset, length)
  local value = cboe_matchnow_multicasttrades_pitch_v1_0_13.sequence.parse(range)
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Symbol (right padded with spaces).

cboe_matchnow_multicasttrades_pitch_v1_0_13.symbol = {}

-- Size: Symbol
cboe_matchnow_multicasttrades_pitch_v1_0_13.symbol.size = 14

-- Display: Symbol
cboe_matchnow_multicasttrades_pitch_v1_0_13.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
cboe_matchnow_multicasttrades_pitch_v1_0_13.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_matchnow_multicasttrades_pitch_v1_0_13.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Time the message was generated.

cboe_matchnow_multicasttrades_pitch_v1_0_13.timestamp = {}

-- Size: Timestamp
cboe_matchnow_multicasttrades_pitch_v1_0_13.timestamp.size = 8

-- Parse: Timestamp
cboe_matchnow_multicasttrades_pitch_v1_0_13.timestamp.parse = TvbRange.le_uint64

-- Dissect: Timestamp
cboe_matchnow_multicasttrades_pitch_v1_0_13.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = cboe_matchnow_multicasttrades_pitch_v1_0_13.timestamp.size
  local range = buffer(offset, length)
  local value = cboe_matchnow_multicasttrades_pitch_v1_0_13.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.timestamp
  if cboe_matchnow_multicasttrades_pitch_v1_0_13.timestamp_format == 3 then field = omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Total Volume: Total number of shares traded in this symbol during the current trading session
-- (may decrease if the Trade Condition field indicates a trade break).

cboe_matchnow_multicasttrades_pitch_v1_0_13.total_volume = {}

-- Size: Total Volume
cboe_matchnow_multicasttrades_pitch_v1_0_13.total_volume.size = 4

-- Parse: Total Volume
cboe_matchnow_multicasttrades_pitch_v1_0_13.total_volume.parse = TvbRange.le_uint

-- Display: Total Volume
cboe_matchnow_multicasttrades_pitch_v1_0_13.total_volume.display = function(value)
  return "Total Volume: "..value
end

-- Dissect: Total Volume
cboe_matchnow_multicasttrades_pitch_v1_0_13.total_volume.dissect = function(buffer, offset, packet, parent)
  local length = cboe_matchnow_multicasttrades_pitch_v1_0_13.total_volume.size
  local range = buffer(offset, length)
  local value = cboe_matchnow_multicasttrades_pitch_v1_0_13.total_volume.parse(range)
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Condition: Trade condition code.

cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_condition = {}

-- Size: Trade Condition
cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_condition.size = 1

-- Parse: Trade Condition
cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_condition.parse = TvbRange.string

-- Display: Trade Condition
cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_condition.display = function(value)
  if value == " " then
    return "Trade Condition: Regular Trade (<whitespace>)"
  end
  if value == "X" then
    return "Trade Condition: Trade Break (X)"
  end

  return "Trade Condition: Unknown("..value..")"
end

-- Dissect: Trade Condition
cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_condition.size
  local range = buffer(offset, length)
  local value = cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_condition.parse(range)
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.trade_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: Current trading status code.

cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status = {}

-- Size: Trading Status
cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status.size = 1

-- Parse: Trading Status
cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status.parse = TvbRange.string

-- Display: Trading Status
cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status.labels = {
  ["A"] = "Trading Status: Accepting (A)",
  ["H"] = "Trading Status: Halted (H)",
  ["S"] = "Trading Status: Trading Suspended (S)",
  ["T"] = "Trading Status: Trading (T)",
}

cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status.display = function(value)
  return cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status.size
  local range = buffer(offset, length)
  local value = cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status.parse(range)
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_matchnow_multicasttrades_pitch_v1_0_13.unit = {}

-- Size: Unit
cboe_matchnow_multicasttrades_pitch_v1_0_13.unit.size = 1

-- Parse: Unit
cboe_matchnow_multicasttrades_pitch_v1_0_13.unit.parse = TvbRange.uint

-- Display: Unit
cboe_matchnow_multicasttrades_pitch_v1_0_13.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_matchnow_multicasttrades_pitch_v1_0_13.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_matchnow_multicasttrades_pitch_v1_0_13.unit.size
  local range = buffer(offset, length)
  local value = cboe_matchnow_multicasttrades_pitch_v1_0_13.unit.parse(range)
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.unit, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cboe MatchNow MulticastTrades Pitch 1.0.13
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session Message: Sent for each unit when the unit shuts down. No additional sequenced
-- messages will be delivered for this unit, but heartbeats from the unit may be received.

cboe_matchnow_multicasttrades_pitch_v1_0_13.end_of_session_message = {}

-- Size: End Of Session Message
cboe_matchnow_multicasttrades_pitch_v1_0_13.end_of_session_message.size =
  cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_4.size

-- Display: End Of Session Message
cboe_matchnow_multicasttrades_pitch_v1_0_13.end_of_session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Session Message
cboe_matchnow_multicasttrades_pitch_v1_0_13.end_of_session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 4: Binary
  if show.padding then
    index, reserved_4 = cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_4.size
  end

  return index
end

-- Dissect: End Of Session Message
cboe_matchnow_multicasttrades_pitch_v1_0_13.end_of_session_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.end_of_session_message, buffer(offset, 0))
    local index = cboe_matchnow_multicasttrades_pitch_v1_0_13.end_of_session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.end_of_session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_matchnow_multicasttrades_pitch_v1_0_13.end_of_session_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Flags: Trade flags.

cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_flags = {}

-- Size: Trade Flags
cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_flags.size = 1

-- Parse: Trade Flags
cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_flags.parse = TvbRange.le_uint

-- Display: Trade Flags
cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Conditional flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Conditional"
  end
  -- Is Odd Lot flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Odd Lot"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trade Flags
cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_flags.bits = function(range, value, packet, parent)

  -- Conditional: 1 Bit
  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.conditional, range, value)

  -- Odd Lot: 1 Bit
  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.odd_lot, range, value)

  -- Unused 6: 6 Bit
  tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.unused_6, range, value)
end

-- Dissect: Trade Flags
cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_flags.dissect = function(buffer, offset, packet, parent)
  local size = cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_flags.size
  local range = buffer(offset, size)
  local value = cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_flags.parse(range)
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.trade_flags, range, display)

  if show.structs then
    cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Trade Message: Sends the trade price, trade quantity, execution id, and trade condition of a
-- trade as well as the cumulative volume for the trading session. A Trade message will be sent for
-- each execution, but not every Trade message indicates a trade. Trade Condition = X (Trade Break)
-- is sent whenever an execution is broken.

cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_message = {}

-- Size: Trade Message
cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_message.size =
  cboe_matchnow_multicasttrades_pitch_v1_0_13.timestamp.size + 
  cboe_matchnow_multicasttrades_pitch_v1_0_13.symbol.size + 
  cboe_matchnow_multicasttrades_pitch_v1_0_13.quantity.size + 
  cboe_matchnow_multicasttrades_pitch_v1_0_13.price.size + 
  cboe_matchnow_multicasttrades_pitch_v1_0_13.execution_id.size + 
  cboe_matchnow_multicasttrades_pitch_v1_0_13.buy_broker_number.size + 
  cboe_matchnow_multicasttrades_pitch_v1_0_13.sell_broker_number.size + 
  cboe_matchnow_multicasttrades_pitch_v1_0_13.total_volume.size + 
  cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_condition.size + 
  cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_flags.size + 
  cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_2.size

-- Display: Trade Message
cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Binary Time
  index, timestamp = cboe_matchnow_multicasttrades_pitch_v1_0_13.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_matchnow_multicasttrades_pitch_v1_0_13.symbol.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_matchnow_multicasttrades_pitch_v1_0_13.quantity.dissect(buffer, index, packet, parent)

  -- Price: Binary Price
  index, price = cboe_matchnow_multicasttrades_pitch_v1_0_13.price.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_matchnow_multicasttrades_pitch_v1_0_13.execution_id.dissect(buffer, index, packet, parent)

  -- Buy Broker Number: Binary
  index, buy_broker_number = cboe_matchnow_multicasttrades_pitch_v1_0_13.buy_broker_number.dissect(buffer, index, packet, parent)

  -- Sell Broker Number: Binary
  index, sell_broker_number = cboe_matchnow_multicasttrades_pitch_v1_0_13.sell_broker_number.dissect(buffer, index, packet, parent)

  -- Total Volume: Binary
  index, total_volume = cboe_matchnow_multicasttrades_pitch_v1_0_13.total_volume.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_condition.dissect(buffer, index, packet, parent)

  -- Trade Flags: Struct of 3 fields
  index, trade_flags = cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_flags.dissect(buffer, index, packet, parent)

  -- Reserved 2: Binary
  if show.padding then
    index, reserved_2 = cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_2.size
  end

  return index
end

-- Dissect: Trade Message
cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.trade_message, buffer(offset, 0))
    local index = cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Message: Indicates the current trading status of a security in the MATCHNow system
-- (9:30 a.m. - 4:00 p.m. ET). Sequenced Trading Status messages are sent upon system startup for
-- all active securities with Trading Status = S (suspended).

cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status_message = {}

-- Size: Trading Status Message
cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status_message.size =
  cboe_matchnow_multicasttrades_pitch_v1_0_13.timestamp.size + 
  cboe_matchnow_multicasttrades_pitch_v1_0_13.symbol.size + 
  cboe_matchnow_multicasttrades_pitch_v1_0_13.listing_exchange.size + 
  cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status.size + 
  cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_3.size

-- Display: Trading Status Message
cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Binary Time
  index, timestamp = cboe_matchnow_multicasttrades_pitch_v1_0_13.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_matchnow_multicasttrades_pitch_v1_0_13.symbol.dissect(buffer, index, packet, parent)

  -- Listing Exchange: Alphanumeric
  index, listing_exchange = cboe_matchnow_multicasttrades_pitch_v1_0_13.listing_exchange.dissect(buffer, index, packet, parent)

  -- Trading Status: Alphanumeric
  index, trading_status = cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status.dissect(buffer, index, packet, parent)

  -- Reserved 3: Binary
  if show.padding then
    index, reserved_3 = cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_3.size
  end

  return index
end

-- Dissect: Trading Status Message
cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.trading_status_message, buffer(offset, 0))
    local index = cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unit Clear Message: Instructs feed recipients to clear all orders for the Cboe Canada order book
-- in the unit specified in the Sequenced Unit Header. Distributed in rare recovery events such as a
-- data center fail-over.

cboe_matchnow_multicasttrades_pitch_v1_0_13.unit_clear_message = {}

-- Size: Unit Clear Message
cboe_matchnow_multicasttrades_pitch_v1_0_13.unit_clear_message.size =
  cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_4.size

-- Display: Unit Clear Message
cboe_matchnow_multicasttrades_pitch_v1_0_13.unit_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Clear Message
cboe_matchnow_multicasttrades_pitch_v1_0_13.unit_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 4: Binary
  if show.padding then
    index, reserved_4 = cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_matchnow_multicasttrades_pitch_v1_0_13.reserved_4.size
  end

  return index
end

-- Dissect: Unit Clear Message
cboe_matchnow_multicasttrades_pitch_v1_0_13.unit_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.unit_clear_message, buffer(offset, 0))
    local index = cboe_matchnow_multicasttrades_pitch_v1_0_13.unit_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.unit_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_matchnow_multicasttrades_pitch_v1_0_13.unit_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_matchnow_multicasttrades_pitch_v1_0_13.payload = {}

-- Dissect: Payload
cboe_matchnow_multicasttrades_pitch_v1_0_13.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Unit Clear Message
  if message_type == 0x97 then
    return cboe_matchnow_multicasttrades_pitch_v1_0_13.unit_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trading Status Message
  if message_type == 0x43 then
    return cboe_matchnow_multicasttrades_pitch_v1_0_13.trading_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Message
  if message_type == 0x42 then
    return cboe_matchnow_multicasttrades_pitch_v1_0_13.trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect End Of Session Message
  if message_type == 0x2D then
    return cboe_matchnow_multicasttrades_pitch_v1_0_13.end_of_session_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_matchnow_multicasttrades_pitch_v1_0_13.message_header = {}

-- Size: Message Header
cboe_matchnow_multicasttrades_pitch_v1_0_13.message_header.size =
  cboe_matchnow_multicasttrades_pitch_v1_0_13.message_length.size + 
  cboe_matchnow_multicasttrades_pitch_v1_0_13.message_type.size

-- Display: Message Header
cboe_matchnow_multicasttrades_pitch_v1_0_13.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_matchnow_multicasttrades_pitch_v1_0_13.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_matchnow_multicasttrades_pitch_v1_0_13.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 4 values
  index, message_type = cboe_matchnow_multicasttrades_pitch_v1_0_13.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_matchnow_multicasttrades_pitch_v1_0_13.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.message_header, buffer(offset, 0))
    local index = cboe_matchnow_multicasttrades_pitch_v1_0_13.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_matchnow_multicasttrades_pitch_v1_0_13.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_matchnow_multicasttrades_pitch_v1_0_13.message = {}

-- Read runtime size of: Message
cboe_matchnow_multicasttrades_pitch_v1_0_13.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_matchnow_multicasttrades_pitch_v1_0_13.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_matchnow_multicasttrades_pitch_v1_0_13.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and cboe_matchnow_multicasttrades_pitch_v1_0_13.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.message_sequence_number, UInt64.new(cboe_matchnow_multicasttrades_pitch_v1_0_13.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_matchnow_multicasttrades_pitch_v1_0_13.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 4 branches
  index = cboe_matchnow_multicasttrades_pitch_v1_0_13.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_matchnow_multicasttrades_pitch_v1_0_13.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_matchnow_multicasttrades_pitch_v1_0_13.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.message, buffer(offset, 0))
    local current = cboe_matchnow_multicasttrades_pitch_v1_0_13.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_matchnow_multicasttrades_pitch_v1_0_13.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_matchnow_multicasttrades_pitch_v1_0_13.heartbeat = {}

-- Display: Heartbeat
cboe_matchnow_multicasttrades_pitch_v1_0_13.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_matchnow_multicasttrades_pitch_v1_0_13.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_matchnow_multicasttrades_pitch_v1_0_13.messages = {}

-- Dispatch: Messages
cboe_matchnow_multicasttrades_pitch_v1_0_13.messages.dispatch = {
  [0] = cboe_matchnow_multicasttrades_pitch_v1_0_13.heartbeat.dissect,
}

-- Dissect: Messages
cboe_matchnow_multicasttrades_pitch_v1_0_13.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_matchnow_multicasttrades_pitch_v1_0_13.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_matchnow_multicasttrades_pitch_v1_0_13.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_matchnow_multicasttrades_pitch_v1_0_13.packet_header = {}

-- Size: Packet Header
cboe_matchnow_multicasttrades_pitch_v1_0_13.packet_header.size =
  cboe_matchnow_multicasttrades_pitch_v1_0_13.length.size + 
  cboe_matchnow_multicasttrades_pitch_v1_0_13.message_count.size + 
  cboe_matchnow_multicasttrades_pitch_v1_0_13.unit.size + 
  cboe_matchnow_multicasttrades_pitch_v1_0_13.sequence.size

-- Display: Packet Header
cboe_matchnow_multicasttrades_pitch_v1_0_13.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_matchnow_multicasttrades_pitch_v1_0_13.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_matchnow_multicasttrades_pitch_v1_0_13.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_matchnow_multicasttrades_pitch_v1_0_13.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_matchnow_multicasttrades_pitch_v1_0_13.unit.dissect(buffer, index, packet, parent)

  -- Sequence: 4 Byte Unsigned Fixed Width Integer
  index, sequence = cboe_matchnow_multicasttrades_pitch_v1_0_13.sequence.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  cboe_matchnow_multicasttrades_pitch_v1_0_13.packet_sequence = sequence

  return index
end

-- Dissect: Packet Header
cboe_matchnow_multicasttrades_pitch_v1_0_13.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.fields.packet_header, buffer(offset, 0))
    local index = cboe_matchnow_multicasttrades_pitch_v1_0_13.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_matchnow_multicasttrades_pitch_v1_0_13.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_matchnow_multicasttrades_pitch_v1_0_13.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Udp Packet

cboe_matchnow_multicasttrades_pitch_v1_0_13.packet = {}

-- Verify required size of Udp packet
cboe_matchnow_multicasttrades_pitch_v1_0_13.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_matchnow_multicasttrades_pitch_v1_0_13.packet_header.size
end

-- Dissect Packet
cboe_matchnow_multicasttrades_pitch_v1_0_13.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_matchnow_multicasttrades_pitch_v1_0_13.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_matchnow_multicasttrades_pitch_v1_0_13.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.init()
end

-- Dissector for Cboe MatchNow MulticastTrades Pitch 1.0.13
function omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_matchnow_multicasttrades_pitch_v1_0_13, buffer(), omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.description, "("..buffer:len().." Bytes)")
  return cboe_matchnow_multicasttrades_pitch_v1_0_13.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe MatchNow MulticastTrades Pitch 1.0.13 (Udp)
local function omi_cboe_matchnow_multicasttrades_pitch_v1_0_13_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_matchnow_multicasttrades_pitch_v1_0_13.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_matchnow_multicasttrades_pitch_v1_0_13
  omi_cboe_matchnow_multicasttrades_pitch_v1_0_13.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe MatchNow MulticastTrades Pitch 1.0.13
omi_cboe_matchnow_multicasttrades_pitch_v1_0_13:register_heuristic("udp", omi_cboe_matchnow_multicasttrades_pitch_v1_0_13_udp_heuristic)

-- Register Cboe MatchNow MulticastTrades Pitch 1.0.13 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cboe_matchnow_multicasttrades_pitch_v1_0_13)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.0.13
--   Date: Monday, October 27, 2025
--   Specification: Cboe Canada Equities Multicast PITCH Specification.pdf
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
