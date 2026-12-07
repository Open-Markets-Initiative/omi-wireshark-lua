-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nyse ArcaEquities ArcaBook Pillar 2.2 Protocol
local omi_nyse_arcaequities_arcabook_pillar_v2_2 = Proto("Omi.Nyse.ArcaEquities.ArcaBook.Pillar.v2.2", "Nyse ArcaEquities ArcaBook Pillar 2.2")

-- Protocol table
local nyse_arcaequities_arcabook_pillar_v2_2 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nyse ArcaEquities ArcaBook Pillar 2.2 Fields
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.auction_time = ProtoField.new("Auction Time", "nyse.arcaequities.arcabook.pillar.v2.2.auctiontime", ftypes.UINT16, nil, nil, nil, "Projected Auction Time (hhmm)")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.auction_type = ProtoField.new("Auction Type", "nyse.arcaequities.arcabook.pillar.v2.2.auctiontype", ftypes.STRING, nil, nil, nil, "Auction type indicator")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.closing_only_clearing_price = ProtoField.new("Closing Only Clearing Price", "nyse.arcaequities.arcabook.pillar.v2.2.closingonlyclearingprice", ftypes.UINT32, nil, nil, nil, "Not supported, defaulted to 0.")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.continuous_book_clearing_price = ProtoField.new("Continuous Book Clearing Price", "nyse.arcaequities.arcabook.pillar.v2.2.continuousbookclearingprice", ftypes.UINT32, nil, nil, nil, "Not supported, defaulted to 0.")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.delete_reason_code = ProtoField.new("Delete Reason Code", "nyse.arcaequities.arcabook.pillar.v2.2.deletereasoncode", ftypes.UINT8, nil, nil, nil, "Delete Reason")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.delivery_flag = ProtoField.new("Delivery Flag", "nyse.arcaequities.arcabook.pillar.v2.2.deliveryflag", ftypes.UINT8, nil, nil, nil, "A flag that indicates whether this is an original, retransmitted, or 'replayed' message")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.execution_reason_code = ProtoField.new("Execution Reason Code", "nyse.arcaequities.arcabook.pillar.v2.2.executionreasoncode", ftypes.UINT8, nil, nil, nil, "Execution Reason")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.firm_id = ProtoField.new("Firm Id", "nyse.arcaequities.arcabook.pillar.v2.2.firmid", ftypes.BYTES, nil, nil, nil, "This field provides market participant's firm ID")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.imbalance_side = ProtoField.new("Imbalance Side", "nyse.arcaequities.arcabook.pillar.v2.2.imbalanceside", ftypes.STRING, nil, nil, nil, "Not supported, defaulted to 0.")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.indicative_match_price = ProtoField.new("Indicative Match Price", "nyse.arcaequities.arcabook.pillar.v2.2.indicativematchprice", ftypes.UINT32, nil, nil, nil, "The best price at which the maximum volume of shares is executable in the applicable auction, subject to Auction Collars.")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.market_imbalance_qty = ProtoField.new("Market Imbalance Qty", "nyse.arcaequities.arcabook.pillar.v2.2.marketimbalanceqty", ftypes.INT32, nil, nil, nil, "The total market order imbalance at the Indicative Match Price. If the value is negative, the imbalance is on the Sell side, otherwise, the Buy side.")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.message_size = ProtoField.new("Message Size", "nyse.arcaequities.arcabook.pillar.v2.2.messagesize", ftypes.UINT16, nil, nil, nil, "The size of this message in bytes")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.message_type = ProtoField.new("Message Type", "nyse.arcaequities.arcabook.pillar.v2.2.messagetype", ftypes.UINT16, nil, nil, nil, "The type of this message")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.modify_reason_code = ProtoField.new("Modify Reason Code", "nyse.arcaequities.arcabook.pillar.v2.2.modifyreasoncode", ftypes.UINT8, nil, nil, nil, "Modify Reason")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.nanoseconds = ProtoField.new("Nanoseconds", "nyse.arcaequities.arcabook.pillar.v2.2.nanoseconds", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the Send Time")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.number_msgs = ProtoField.new("Number Msgs", "nyse.arcaequities.arcabook.pillar.v2.2.numbermsgs", ftypes.UINT8, nil, nil, nil, "The number of messages in this packet")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.order_id = ProtoField.new("Order Id", "nyse.arcaequities.arcabook.pillar.v2.2.orderid", ftypes.UINT32, nil, nil, nil, "The Order ID identifies a unique order.")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.order_idgtc_indicator = ProtoField.new("Order Idgtc Indicator", "nyse.arcaequities.arcabook.pillar.v2.2.orderidgtcindicator", ftypes.UINT8, nil, nil, nil, "This field specifies if Trade Order ID is a GTC order")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.paired_qty = ProtoField.new("Paired Qty", "nyse.arcaequities.arcabook.pillar.v2.2.pairedqty", ftypes.UINT32, nil, nil, nil, "The number of shares paired off at the Indicative Match Price.")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.pkt_size = ProtoField.new("Pkt Size", "nyse.arcaequities.arcabook.pillar.v2.2.pktsize", ftypes.UINT16, nil, nil, nil, "The size of the packet in bytes, including this 16 byte packet header")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.price = ProtoField.new("Price", "nyse.arcaequities.arcabook.pillar.v2.2.price", ftypes.UINT32, nil, nil, nil, "This field contains the price point. Use the Price scale from the symbol-mapping index.")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.seconds_utc = ProtoField.new("Seconds", "nyse.arcaequities.arcabook.pillar.v2.2.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds since Jan 1, 1970 00:00:00 UTC")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.seconds = ProtoField.new("Seconds", "nyse.arcaequities.arcabook.pillar.v2.2.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds since Jan 1, 1970 00:00:00 UTC")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.send_time_utc = ProtoField.new("Send Time", "nyse.arcaequities.arcabook.pillar.v2.2.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this packet was published to the multicast channel")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.send_time = ProtoField.new("Send Time", "nyse.arcaequities.arcabook.pillar.v2.2.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this packet was published to the multicast channel")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.seq_num = ProtoField.new("Seq Num", "nyse.arcaequities.arcabook.pillar.v2.2.seqnum", ftypes.UINT32, nil, nil, nil, "The message sequence number of the first message in this packet")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.side = ProtoField.new("Side", "nyse.arcaequities.arcabook.pillar.v2.2.side", ftypes.STRING, nil, nil, nil, "This field indicates the side of the order.")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.source_time_utc = ProtoField.new("Source Time", "nyse.arcaequities.arcabook.pillar.v2.2.sourcetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this msg was generated in the order book, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.source_time = ProtoField.new("Source Time", "nyse.arcaequities.arcabook.pillar.v2.2.sourcetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this msg was generated in the order book, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.source_time_ns = ProtoField.new("Source Time Ns", "nyse.arcaequities.arcabook.pillar.v2.2.sourcetimens", ftypes.UINT32, nil, nil, nil, "This field represents the nanosecond offset from the time reference second in UTC time (EPOCH)")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.ssr_filing_price = ProtoField.new("Ssr Filing Price", "nyse.arcaequities.arcabook.pillar.v2.2.ssrfilingprice", ftypes.UINT32, nil, nil, nil, "Not supported, defaulted to 0.")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.symbol_index = ProtoField.new("Symbol Index", "nyse.arcaequities.arcabook.pillar.v2.2.symbolindex", ftypes.UINT32, nil, nil, nil, "This field identifies the numerical representation of the symbol.")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.symbol_seq_num = ProtoField.new("Symbol Seq Num", "nyse.arcaequities.arcabook.pillar.v2.2.symbolseqnum", ftypes.UINT32, nil, nil, nil, "This field contains the symbol sequence number")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.total_imbalance_qty = ProtoField.new("Total Imbalance Qty", "nyse.arcaequities.arcabook.pillar.v2.2.totalimbalanceqty", ftypes.INT32, nil, nil, nil, "The total imbalance quantity at the Indicative Match Price. If the value is negative, the imbalance is on the Sell side, otherwise, the Buy side.")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.trade_id = ProtoField.new("Trade Id", "nyse.arcaequities.arcabook.pillar.v2.2.tradeid", ftypes.UINT32, nil, nil, nil, "The TradeID identifies a unique transaction in the matching engine and allows clients to correlate execution reports to the last sale.")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.trade_session = ProtoField.new("Trade Session", "nyse.arcaequities.arcabook.pillar.v2.2.tradesession", ftypes.UINT8, nil, nil, nil, "Trade session indicator")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.volume = ProtoField.new("Volume", "nyse.arcaequities.arcabook.pillar.v2.2.volume", ftypes.UINT32, nil, nil, nil, "This field contains the order quantity in shares.")

-- Nyse ArcaEquities ArcaBook Pillar 2.2 Framing
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.message = ProtoField.new("Message", "nyse.arcaequities.arcabook.pillar.v2.2.message", ftypes.STRING, nil, nil, nil, "ArcaBook message")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.message_header = ProtoField.new("Message Header", "nyse.arcaequities.arcabook.pillar.v2.2.messageheader", ftypes.STRING, nil, nil, nil, "ArcaBook message header")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.packet = ProtoField.new("Packet", "nyse.arcaequities.arcabook.pillar.v2.2.packet", ftypes.STRING, nil, nil, nil, "ArcaBook common client udp packet")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.packet_header = ProtoField.new("Packet Header", "nyse.arcaequities.arcabook.pillar.v2.2.packetheader", ftypes.STRING, nil, nil, nil, "ArcaBook common client udp packet header")

-- Nyse ArcaEquities ArcaBook 2.2 Application Messages
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.add_order_message = ProtoField.new("Add Order Message", "nyse.arcaequities.arcabook.pillar.v2.2.addordermessage", ftypes.STRING, nil, nil, nil, "ArcaBook Add Order Message")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.add_order_refresh_message = ProtoField.new("Add Order Refresh Message", "nyse.arcaequities.arcabook.pillar.v2.2.addorderrefreshmessage", ftypes.STRING, nil, nil, nil, "ArcaBook Add Order Refresh Message")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.attributed_add_order_message = ProtoField.new("Attributed Add Order Message", "nyse.arcaequities.arcabook.pillar.v2.2.attributedaddordermessage", ftypes.STRING, nil, nil, nil, "ArcaBook Attributed Add Order Message")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.attributed_add_order_refresh_message = ProtoField.new("Attributed Add Order Refresh Message", "nyse.arcaequities.arcabook.pillar.v2.2.attributedaddorderrefreshmessage", ftypes.STRING, nil, nil, nil, "ArcaBook Attributed Add Order Refresh Message")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.delete_order_message = ProtoField.new("Delete Order Message", "nyse.arcaequities.arcabook.pillar.v2.2.deleteordermessage", ftypes.STRING, nil, nil, nil, "ArcaBook Delete Order Message")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.execution_message = ProtoField.new("Execution Message", "nyse.arcaequities.arcabook.pillar.v2.2.executionmessage", ftypes.STRING, nil, nil, nil, "ArcaBook Execution Message")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.imbalance_message = ProtoField.new("Imbalance Message", "nyse.arcaequities.arcabook.pillar.v2.2.imbalancemessage", ftypes.STRING, nil, nil, nil, "ArcaBook Imbalance Message")
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.modify_order_message = ProtoField.new("Modify Order Message", "nyse.arcaequities.arcabook.pillar.v2.2.modifyordermessage", ftypes.STRING, nil, nil, nil, "ArcaBook Modify Order Message")

-- Nyse ArcaEquities ArcaBook 2.2 Session Messages
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.heartbeat = ProtoField.new("Heartbeat", "nyse.arcaequities.arcabook.pillar.v2.2.heartbeat", ftypes.BYTES, nil, nil, nil, "ArcaBook heartbeat, a packet header with no messages behind it")

-- Nyse ArcaEquities ArcaBook Pillar 2.2 Generated Fields
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.message_index = ProtoField.new("Message Index", "nyse.arcaequities.arcabook.pillar.v2.2.messageindex", ftypes.UINT16)
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nyse.arcaequities.arcabook.pillar.v2.2.messagesequencenumber", ftypes.UINT64)
omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.timestamp = ProtoField.new("Timestamp", "nyse.arcaequities.arcabook.pillar.v2.2.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Nyse ArcaEquities ArcaBook Pillar 2.2 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nyse_arcaequities_arcabook_pillar_v2_2.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nyse ArcaEquities ArcaBook Pillar 2.2 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Nyse ArcaEquities ArcaBook Pillar 2.2 Show Options
omi_nyse_arcaequities_arcabook_pillar_v2_2.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nyse_arcaequities_arcabook_pillar_v2_2.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nyse_arcaequities_arcabook_pillar_v2_2.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nyse_arcaequities_arcabook_pillar_v2_2.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nyse_arcaequities_arcabook_pillar_v2_2.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nyse_arcaequities_arcabook_pillar_v2_2.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nyse_arcaequities_arcabook_pillar_v2_2.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nyse_arcaequities_arcabook_pillar_v2_2.prefs.show_application_messages then
    show.application_messages = omi_nyse_arcaequities_arcabook_pillar_v2_2.prefs.show_application_messages
  end
  if show.headers ~= omi_nyse_arcaequities_arcabook_pillar_v2_2.prefs.show_headers then
    show.headers = omi_nyse_arcaequities_arcabook_pillar_v2_2.prefs.show_headers
  end
  if show.structs ~= omi_nyse_arcaequities_arcabook_pillar_v2_2.prefs.show_structs then
    show.structs = omi_nyse_arcaequities_arcabook_pillar_v2_2.prefs.show_structs
  end
  if show.indexes ~= omi_nyse_arcaequities_arcabook_pillar_v2_2.prefs.show_indexes then
    show.indexes = omi_nyse_arcaequities_arcabook_pillar_v2_2.prefs.show_indexes
  end
  if show.sequences ~= omi_nyse_arcaequities_arcabook_pillar_v2_2.prefs.show_sequences then
    show.sequences = omi_nyse_arcaequities_arcabook_pillar_v2_2.prefs.show_sequences
  end
  if nyse_arcaequities_arcabook_pillar_v2_2.timestamp_format ~= omi_nyse_arcaequities_arcabook_pillar_v2_2.prefs.timestamp_format then
    nyse_arcaequities_arcabook_pillar_v2_2.timestamp_format = omi_nyse_arcaequities_arcabook_pillar_v2_2.prefs.timestamp_format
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
nyse_arcaequities_arcabook_pillar_v2_2.conversation = {}
nyse_arcaequities_arcabook_pillar_v2_2.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
nyse_arcaequities_arcabook_pillar_v2_2.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nyse_arcaequities_arcabook_pillar_v2_2.conversation.data = function(packet)
  local key = nyse_arcaequities_arcabook_pillar_v2_2.conversation.key(packet)
  local data = nyse_arcaequities_arcabook_pillar_v2_2.conversation.flows[key]
  if data == nil then
    data = { source_time = { last = nil, frames = {} } }
    nyse_arcaequities_arcabook_pillar_v2_2.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nyse_arcaequities_arcabook_pillar_v2_2.conversation.current = nil


-----------------------------------------------------------------------
-- Nyse ArcaEquities ArcaBook Pillar 2.2 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction Time: Projected Auction Time (hhmm)

nyse_arcaequities_arcabook_pillar_v2_2.auction_time = {}

-- Size: Auction Time
nyse_arcaequities_arcabook_pillar_v2_2.auction_time.size = 2

-- Parse: Auction Time
nyse_arcaequities_arcabook_pillar_v2_2.auction_time.parse = TvbRange.le_uint

-- Display: Auction Time
nyse_arcaequities_arcabook_pillar_v2_2.auction_time.display = function(value)
  local hour = math.floor(value / 100)
  local minute = value % 100

  return string.format("Auction Time: %02d:%02d", hour, minute)
end

-- Dissect: Auction Time
nyse_arcaequities_arcabook_pillar_v2_2.auction_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.auction_time.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.auction_time.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.auction_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.auction_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: Auction type indicator

nyse_arcaequities_arcabook_pillar_v2_2.auction_type = {}

-- Size: Auction Type
nyse_arcaequities_arcabook_pillar_v2_2.auction_type.size = 1

-- Display: Auction Type
nyse_arcaequities_arcabook_pillar_v2_2.auction_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Auction Type: No Value"
  end

  if value == "O" then
    return "Auction Type: Early Opening Auction (O)"
  end
  if value == "M" then
    return "Auction Type: Core Opening Auction (M)"
  end
  if value == "H" then
    return "Auction Type: Trading Halt Auction (H)"
  end
  if value == "C" then
    return "Auction Type: Closing Auction (C)"
  end

  return "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
nyse_arcaequities_arcabook_pillar_v2_2.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.auction_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaequities_arcabook_pillar_v2_2.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Only Clearing Price: Not supported, defaulted to 0.

nyse_arcaequities_arcabook_pillar_v2_2.closing_only_clearing_price = {}

-- Size: Closing Only Clearing Price
nyse_arcaequities_arcabook_pillar_v2_2.closing_only_clearing_price.size = 4

-- Parse: Closing Only Clearing Price
nyse_arcaequities_arcabook_pillar_v2_2.closing_only_clearing_price.parse = TvbRange.le_uint

-- Display: Closing Only Clearing Price
nyse_arcaequities_arcabook_pillar_v2_2.closing_only_clearing_price.display = function(value)
  return "Closing Only Clearing Price: "..value
end

-- Dissect: Closing Only Clearing Price
nyse_arcaequities_arcabook_pillar_v2_2.closing_only_clearing_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.closing_only_clearing_price.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.closing_only_clearing_price.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.closing_only_clearing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.closing_only_clearing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Continuous Book Clearing Price: Not supported, defaulted to 0.

nyse_arcaequities_arcabook_pillar_v2_2.continuous_book_clearing_price = {}

-- Size: Continuous Book Clearing Price
nyse_arcaequities_arcabook_pillar_v2_2.continuous_book_clearing_price.size = 4

-- Parse: Continuous Book Clearing Price
nyse_arcaequities_arcabook_pillar_v2_2.continuous_book_clearing_price.parse = TvbRange.le_uint

-- Display: Continuous Book Clearing Price
nyse_arcaequities_arcabook_pillar_v2_2.continuous_book_clearing_price.display = function(value)
  return "Continuous Book Clearing Price: "..value
end

-- Dissect: Continuous Book Clearing Price
nyse_arcaequities_arcabook_pillar_v2_2.continuous_book_clearing_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.continuous_book_clearing_price.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.continuous_book_clearing_price.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.continuous_book_clearing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.continuous_book_clearing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Delete Reason Code: Delete Reason

nyse_arcaequities_arcabook_pillar_v2_2.delete_reason_code = {}

-- Size: Delete Reason Code
nyse_arcaequities_arcabook_pillar_v2_2.delete_reason_code.size = 1

-- Parse: Delete Reason Code
nyse_arcaequities_arcabook_pillar_v2_2.delete_reason_code.parse = TvbRange.uint

-- Display: Delete Reason Code
nyse_arcaequities_arcabook_pillar_v2_2.delete_reason_code.labels = {
  [1] = "Delete Reason Code: User Cancel (1)",
  [2] = "Delete Reason Code: Modify Taken Off Book Order Id May Add Again (2)",
  [3] = "Delete Reason Code: Delete Filled (3)",
  [0] = "Delete Reason Code: Default (0)",
}

nyse_arcaequities_arcabook_pillar_v2_2.delete_reason_code.display = function(value)
  return nyse_arcaequities_arcabook_pillar_v2_2.delete_reason_code.labels[value] or "Delete Reason Code: Unknown("..value..")"
end

-- Dissect: Delete Reason Code
nyse_arcaequities_arcabook_pillar_v2_2.delete_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.delete_reason_code.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.delete_reason_code.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.delete_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.delete_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Delivery Flag: A flag that indicates whether this is an original, retransmitted, or 'replayed'
-- message

nyse_arcaequities_arcabook_pillar_v2_2.delivery_flag = {}

-- Size: Delivery Flag
nyse_arcaequities_arcabook_pillar_v2_2.delivery_flag.size = 1

-- Parse: Delivery Flag
nyse_arcaequities_arcabook_pillar_v2_2.delivery_flag.parse = TvbRange.uint

-- Display: Delivery Flag
nyse_arcaequities_arcabook_pillar_v2_2.delivery_flag.labels = {
  [1] = "Delivery Flag: Heartbeat (1)",
  [10] = "Delivery Flag: XDP Failover (10)",
  [11] = "Delivery Flag: Original Message (11)",
  [12] = "Delivery Flag: Sequence Number Reset Message (12)",
  [13] = "Delivery Flag: One Retransmission Packet (13)",
  [15] = "Delivery Flag: Retransmission Sequence Message (15)",
  [17] = "Delivery Flag: One Refresh Packet (17)",
  [18] = "Delivery Flag: Refresh Sequence Start (18)",
  [19] = "Delivery Flag: Refresh Sequence Message (19)",
  [20] = "Delivery Flag: Refresh Sequence End (20)",
  [21] = "Delivery Flag: Message Unavailable (21)",
}

nyse_arcaequities_arcabook_pillar_v2_2.delivery_flag.display = function(value)
  return nyse_arcaequities_arcabook_pillar_v2_2.delivery_flag.labels[value] or "Delivery Flag: Unknown("..value..")"
end

-- Dissect: Delivery Flag
nyse_arcaequities_arcabook_pillar_v2_2.delivery_flag.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.delivery_flag.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.delivery_flag.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.delivery_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.delivery_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Reason Code: Execution Reason

nyse_arcaequities_arcabook_pillar_v2_2.execution_reason_code = {}

-- Size: Execution Reason Code
nyse_arcaequities_arcabook_pillar_v2_2.execution_reason_code.size = 1

-- Parse: Execution Reason Code
nyse_arcaequities_arcabook_pillar_v2_2.execution_reason_code.parse = TvbRange.uint

-- Display: Execution Reason Code
nyse_arcaequities_arcabook_pillar_v2_2.execution_reason_code.labels = {
  [0] = "Execution Reason Code: Default (0)",
  [3] = "Execution Reason Code: Filled (3)",
  [7] = "Execution Reason Code: Partial Fill Did Not Lose Position (7)",
}

nyse_arcaequities_arcabook_pillar_v2_2.execution_reason_code.display = function(value)
  return nyse_arcaequities_arcabook_pillar_v2_2.execution_reason_code.labels[value] or "Execution Reason Code: Unknown("..value..")"
end

-- Dissect: Execution Reason Code
nyse_arcaequities_arcabook_pillar_v2_2.execution_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.execution_reason_code.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.execution_reason_code.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.execution_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.execution_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Firm Id: This field provides market participant's firm ID

nyse_arcaequities_arcabook_pillar_v2_2.firm_id = {}

-- Size: Firm Id
nyse_arcaequities_arcabook_pillar_v2_2.firm_id.size = 5

-- Parse: Firm Id
nyse_arcaequities_arcabook_pillar_v2_2.firm_id.parse = TvbRange.bytes

-- Display: Firm Id
nyse_arcaequities_arcabook_pillar_v2_2.firm_id.display = function(value)
  return "Firm Id: "..value
end

-- Dissect: Firm Id
nyse_arcaequities_arcabook_pillar_v2_2.firm_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.firm_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.firm_id.parse(range):tohex(false, " ")
  local display = nyse_arcaequities_arcabook_pillar_v2_2.firm_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.firm_id, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Side: Not supported, defaulted to 0.

nyse_arcaequities_arcabook_pillar_v2_2.imbalance_side = {}

-- Size: Imbalance Side
nyse_arcaequities_arcabook_pillar_v2_2.imbalance_side.size = 1

-- Display: Imbalance Side
nyse_arcaequities_arcabook_pillar_v2_2.imbalance_side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Imbalance Side: No Value"
  end

  return "Imbalance Side: "..value
end

-- Dissect: Imbalance Side
nyse_arcaequities_arcabook_pillar_v2_2.imbalance_side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.imbalance_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaequities_arcabook_pillar_v2_2.imbalance_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.imbalance_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Match Price: The best price at which the maximum volume of shares is executable in the
-- applicable auction, subject to Auction Collars.

nyse_arcaequities_arcabook_pillar_v2_2.indicative_match_price = {}

-- Size: Indicative Match Price
nyse_arcaequities_arcabook_pillar_v2_2.indicative_match_price.size = 4

-- Parse: Indicative Match Price
nyse_arcaequities_arcabook_pillar_v2_2.indicative_match_price.parse = TvbRange.le_uint

-- Display: Indicative Match Price
nyse_arcaequities_arcabook_pillar_v2_2.indicative_match_price.display = function(value)
  return "Indicative Match Price: "..value
end

-- Dissect: Indicative Match Price
nyse_arcaequities_arcabook_pillar_v2_2.indicative_match_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.indicative_match_price.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.indicative_match_price.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.indicative_match_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.indicative_match_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Imbalance Qty: The total market order imbalance at the Indicative Match Price. If the
-- value is negative, the imbalance is on the Sell side, otherwise, the Buy side.

nyse_arcaequities_arcabook_pillar_v2_2.market_imbalance_qty = {}

-- Size: Market Imbalance Qty
nyse_arcaequities_arcabook_pillar_v2_2.market_imbalance_qty.size = 4

-- Parse: Market Imbalance Qty
nyse_arcaequities_arcabook_pillar_v2_2.market_imbalance_qty.parse = TvbRange.le_int

-- Display: Market Imbalance Qty
nyse_arcaequities_arcabook_pillar_v2_2.market_imbalance_qty.display = function(value)
  return "Market Imbalance Qty: "..value
end

-- Dissect: Market Imbalance Qty
nyse_arcaequities_arcabook_pillar_v2_2.market_imbalance_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.market_imbalance_qty.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.market_imbalance_qty.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.market_imbalance_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.market_imbalance_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Size: The size of this message in bytes

nyse_arcaequities_arcabook_pillar_v2_2.message_size = {}

-- Size: Message Size
nyse_arcaequities_arcabook_pillar_v2_2.message_size.size = 2

-- Parse: Message Size
nyse_arcaequities_arcabook_pillar_v2_2.message_size.parse = TvbRange.le_uint

-- Display: Message Size
nyse_arcaequities_arcabook_pillar_v2_2.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
nyse_arcaequities_arcabook_pillar_v2_2.message_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.message_size.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.message_size.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.message_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: The type of this message

nyse_arcaequities_arcabook_pillar_v2_2.message_type = {}

-- Size: Message Type
nyse_arcaequities_arcabook_pillar_v2_2.message_type.size = 2

-- Parse: Message Type
nyse_arcaequities_arcabook_pillar_v2_2.message_type.parse = TvbRange.le_uint

-- Display: Message Type
nyse_arcaequities_arcabook_pillar_v2_2.message_type.labels = {
  [100] = "Message Type: Add Order Message (100)",
  [101] = "Message Type: Modify Order Message (101)",
  [102] = "Message Type: Delete Order Message (102)",
  [103] = "Message Type: Execution Message (103)",
  [105] = "Message Type: Imbalance Message (105)",
  [106] = "Message Type: Add Order Refresh Message (106)",
  [107] = "Message Type: Attributed Add Order Message (107)",
  [108] = "Message Type: Attributed Add Order Refresh Message (108)",
}

nyse_arcaequities_arcabook_pillar_v2_2.message_type.display = function(value)
  return nyse_arcaequities_arcabook_pillar_v2_2.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nyse_arcaequities_arcabook_pillar_v2_2.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.message_type.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.message_type.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Modify Reason Code: Modify Reason

nyse_arcaequities_arcabook_pillar_v2_2.modify_reason_code = {}

-- Size: Modify Reason Code
nyse_arcaequities_arcabook_pillar_v2_2.modify_reason_code.size = 1

-- Parse: Modify Reason Code
nyse_arcaequities_arcabook_pillar_v2_2.modify_reason_code.parse = TvbRange.uint

-- Display: Modify Reason Code
nyse_arcaequities_arcabook_pillar_v2_2.modify_reason_code.labels = {
  [5] = "Modify Reason Code: Change Lost Position In Book (5)",
  [6] = "Modify Reason Code: Routed Keep Position In Book (6)",
  [7] = "Modify Reason Code: Modify Fill Keep Position (7)",
  [0] = "Modify Reason Code: Default (0)",
}

nyse_arcaequities_arcabook_pillar_v2_2.modify_reason_code.display = function(value)
  return nyse_arcaequities_arcabook_pillar_v2_2.modify_reason_code.labels[value] or "Modify Reason Code: Unknown("..value..")"
end

-- Dissect: Modify Reason Code
nyse_arcaequities_arcabook_pillar_v2_2.modify_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.modify_reason_code.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.modify_reason_code.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.modify_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.modify_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: The nanosecond offset from the Send Time

nyse_arcaequities_arcabook_pillar_v2_2.nanoseconds = {}

-- Size: Nanoseconds
nyse_arcaequities_arcabook_pillar_v2_2.nanoseconds.size = 4

-- Parse: Nanoseconds
nyse_arcaequities_arcabook_pillar_v2_2.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
nyse_arcaequities_arcabook_pillar_v2_2.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
nyse_arcaequities_arcabook_pillar_v2_2.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.nanoseconds.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.nanoseconds.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Msgs: The number of messages in this packet

nyse_arcaequities_arcabook_pillar_v2_2.number_msgs = {}

-- Size: Number Msgs
nyse_arcaequities_arcabook_pillar_v2_2.number_msgs.size = 1

-- Parse: Number Msgs
nyse_arcaequities_arcabook_pillar_v2_2.number_msgs.parse = TvbRange.uint

-- Display: Number Msgs
nyse_arcaequities_arcabook_pillar_v2_2.number_msgs.display = function(value)
  return "Number Msgs: "..value
end

-- Dissect: Number Msgs
nyse_arcaequities_arcabook_pillar_v2_2.number_msgs.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.number_msgs.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.number_msgs.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.number_msgs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.number_msgs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: The Order ID identifies a unique order.

nyse_arcaequities_arcabook_pillar_v2_2.order_id = {}

-- Size: Order Id
nyse_arcaequities_arcabook_pillar_v2_2.order_id.size = 4

-- Parse: Order Id
nyse_arcaequities_arcabook_pillar_v2_2.order_id.parse = TvbRange.le_uint

-- Display: Order Id
nyse_arcaequities_arcabook_pillar_v2_2.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
nyse_arcaequities_arcabook_pillar_v2_2.order_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.order_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.order_id.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Idgtc Indicator: This field specifies if Trade Order ID is a GTC order

nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator = {}

-- Size: Order Idgtc Indicator
nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.size = 1

-- Parse: Order Idgtc Indicator
nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.parse = TvbRange.uint

-- Display: Order Idgtc Indicator
nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.labels = {
  [0] = "Order Idgtc Indicator: Day Order (0)",
  [1] = "Order Idgtc Indicator: Gtc Order (1)",
}

nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.display = function(value)
  return nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.labels[value] or "Order Idgtc Indicator: Unknown("..value..")"
end

-- Dissect: Order Idgtc Indicator
nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.order_idgtc_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Paired Qty: The number of shares paired off at the Indicative Match Price.

nyse_arcaequities_arcabook_pillar_v2_2.paired_qty = {}

-- Size: Paired Qty
nyse_arcaequities_arcabook_pillar_v2_2.paired_qty.size = 4

-- Parse: Paired Qty
nyse_arcaequities_arcabook_pillar_v2_2.paired_qty.parse = TvbRange.le_uint

-- Display: Paired Qty
nyse_arcaequities_arcabook_pillar_v2_2.paired_qty.display = function(value)
  return "Paired Qty: "..value
end

-- Dissect: Paired Qty
nyse_arcaequities_arcabook_pillar_v2_2.paired_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.paired_qty.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.paired_qty.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.paired_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.paired_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pkt Size: The size of the packet in bytes, including this 16 byte packet header

nyse_arcaequities_arcabook_pillar_v2_2.pkt_size = {}

-- Size: Pkt Size
nyse_arcaequities_arcabook_pillar_v2_2.pkt_size.size = 2

-- Parse: Pkt Size
nyse_arcaequities_arcabook_pillar_v2_2.pkt_size.parse = TvbRange.le_uint

-- Display: Pkt Size
nyse_arcaequities_arcabook_pillar_v2_2.pkt_size.display = function(value)
  return "Pkt Size: "..value
end

-- Dissect: Pkt Size
nyse_arcaequities_arcabook_pillar_v2_2.pkt_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.pkt_size.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.pkt_size.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.pkt_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.pkt_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: This field contains the price point. Use the Price scale from the symbol-mapping index.

nyse_arcaequities_arcabook_pillar_v2_2.price = {}

-- Size: Price
nyse_arcaequities_arcabook_pillar_v2_2.price.size = 4

-- Parse: Price
nyse_arcaequities_arcabook_pillar_v2_2.price.parse = TvbRange.le_uint

-- Display: Price
nyse_arcaequities_arcabook_pillar_v2_2.price.display = function(value)
  return "Price: "..value
end

-- Dissect: Price
nyse_arcaequities_arcabook_pillar_v2_2.price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.price.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.price.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Seconds since Jan 1, 1970 00:00:00 UTC

nyse_arcaequities_arcabook_pillar_v2_2.seconds = {}

-- Size: Seconds
nyse_arcaequities_arcabook_pillar_v2_2.seconds.size = 4

-- Parse: Seconds
nyse_arcaequities_arcabook_pillar_v2_2.seconds.parse = TvbRange.le_uint

-- Dissect: Seconds
nyse_arcaequities_arcabook_pillar_v2_2.seconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.seconds.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.seconds
  if nyse_arcaequities_arcabook_pillar_v2_2.timestamp_format == 3 then field = omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Seq Num: The message sequence number of the first message in this packet

nyse_arcaequities_arcabook_pillar_v2_2.seq_num = {}

-- Size: Seq Num
nyse_arcaequities_arcabook_pillar_v2_2.seq_num.size = 4

-- Parse: Seq Num
nyse_arcaequities_arcabook_pillar_v2_2.seq_num.parse = TvbRange.le_uint

-- Display: Seq Num
nyse_arcaequities_arcabook_pillar_v2_2.seq_num.display = function(value)
  return "Seq Num: "..value
end

-- Dissect: Seq Num
nyse_arcaequities_arcabook_pillar_v2_2.seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.seq_num.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.seq_num.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: This field indicates the side of the order.

nyse_arcaequities_arcabook_pillar_v2_2.side = {}

-- Size: Side
nyse_arcaequities_arcabook_pillar_v2_2.side.size = 1

-- Display: Side
nyse_arcaequities_arcabook_pillar_v2_2.side.display = function(value)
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
nyse_arcaequities_arcabook_pillar_v2_2.side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaequities_arcabook_pillar_v2_2.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source Time: The time when this msg was generated in the order book, in seconds since Jan 1, 1970
-- 00:00:00 UTC.

nyse_arcaequities_arcabook_pillar_v2_2.source_time = {}

-- Size: Source Time
nyse_arcaequities_arcabook_pillar_v2_2.source_time.size = 4

-- Parse: Source Time
nyse_arcaequities_arcabook_pillar_v2_2.source_time.parse = TvbRange.le_uint

-- Store: Source Time
nyse_arcaequities_arcabook_pillar_v2_2.source_time.current = nil

-- Generated: Source Time
nyse_arcaequities_arcabook_pillar_v2_2.source_time.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.source_time
  if nyse_arcaequities_arcabook_pillar_v2_2.timestamp_format == 3 then field = omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.source_time_utc end
  local source_time = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(source_time)
end

-- Dissect: Source Time
nyse_arcaequities_arcabook_pillar_v2_2.source_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.source_time.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.source_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.source_time
  if nyse_arcaequities_arcabook_pillar_v2_2.timestamp_format == 3 then field = omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.source_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Source Time Ns: This field represents the nanosecond offset from the time reference second in UTC
-- time (EPOCH)

nyse_arcaequities_arcabook_pillar_v2_2.source_time_ns = {}

-- Size: Source Time Ns
nyse_arcaequities_arcabook_pillar_v2_2.source_time_ns.size = 4

-- Parse: Source Time Ns
nyse_arcaequities_arcabook_pillar_v2_2.source_time_ns.parse = TvbRange.le_uint

-- Display: Source Time Ns
nyse_arcaequities_arcabook_pillar_v2_2.source_time_ns.display = function(value)
  return "Source Time Ns: "..value
end

-- Dissect: Source Time Ns
nyse_arcaequities_arcabook_pillar_v2_2.source_time_ns.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.source_time_ns.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.source_time_ns.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.source_time_ns.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.source_time_ns, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ssr Filing Price: Not supported, defaulted to 0.

nyse_arcaequities_arcabook_pillar_v2_2.ssr_filing_price = {}

-- Size: Ssr Filing Price
nyse_arcaequities_arcabook_pillar_v2_2.ssr_filing_price.size = 4

-- Parse: Ssr Filing Price
nyse_arcaequities_arcabook_pillar_v2_2.ssr_filing_price.parse = TvbRange.le_uint

-- Display: Ssr Filing Price
nyse_arcaequities_arcabook_pillar_v2_2.ssr_filing_price.display = function(value)
  return "Ssr Filing Price: "..value
end

-- Dissect: Ssr Filing Price
nyse_arcaequities_arcabook_pillar_v2_2.ssr_filing_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.ssr_filing_price.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.ssr_filing_price.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.ssr_filing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.ssr_filing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Index: This field identifies the numerical representation of the symbol.

nyse_arcaequities_arcabook_pillar_v2_2.symbol_index = {}

-- Size: Symbol Index
nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.size = 4

-- Parse: Symbol Index
nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.parse = TvbRange.le_uint

-- Display: Symbol Index
nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.display = function(value)
  return "Symbol Index: "..value
end

-- Dissect: Symbol Index
nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.symbol_index, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Seq Num: This field contains the symbol sequence number

nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num = {}

-- Size: Symbol Seq Num
nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.size = 4

-- Parse: Symbol Seq Num
nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.parse = TvbRange.le_uint

-- Display: Symbol Seq Num
nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.display = function(value)
  return "Symbol Seq Num: "..value
end

-- Dissect: Symbol Seq Num
nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.symbol_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Imbalance Qty: The total imbalance quantity at the Indicative Match Price. If the value is
-- negative, the imbalance is on the Sell side, otherwise, the Buy side.

nyse_arcaequities_arcabook_pillar_v2_2.total_imbalance_qty = {}

-- Size: Total Imbalance Qty
nyse_arcaequities_arcabook_pillar_v2_2.total_imbalance_qty.size = 4

-- Parse: Total Imbalance Qty
nyse_arcaequities_arcabook_pillar_v2_2.total_imbalance_qty.parse = TvbRange.le_int

-- Display: Total Imbalance Qty
nyse_arcaequities_arcabook_pillar_v2_2.total_imbalance_qty.display = function(value)
  return "Total Imbalance Qty: "..value
end

-- Dissect: Total Imbalance Qty
nyse_arcaequities_arcabook_pillar_v2_2.total_imbalance_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.total_imbalance_qty.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.total_imbalance_qty.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.total_imbalance_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.total_imbalance_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: The TradeID identifies a unique transaction in the matching engine and allows clients
-- to correlate execution reports to the last sale.

nyse_arcaequities_arcabook_pillar_v2_2.trade_id = {}

-- Size: Trade Id
nyse_arcaequities_arcabook_pillar_v2_2.trade_id.size = 4

-- Parse: Trade Id
nyse_arcaequities_arcabook_pillar_v2_2.trade_id.parse = TvbRange.le_uint

-- Display: Trade Id
nyse_arcaequities_arcabook_pillar_v2_2.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
nyse_arcaequities_arcabook_pillar_v2_2.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.trade_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.trade_id.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Session: Trade session indicator

nyse_arcaequities_arcabook_pillar_v2_2.trade_session = {}

-- Size: Trade Session
nyse_arcaequities_arcabook_pillar_v2_2.trade_session.size = 1

-- Parse: Trade Session
nyse_arcaequities_arcabook_pillar_v2_2.trade_session.parse = TvbRange.uint

-- Display: Trade Session
nyse_arcaequities_arcabook_pillar_v2_2.trade_session.labels = {
  [1] = "Trade Session: Ok For Morning Hours (1)",
  [2] = "Trade Session: Ok For National Hours Core (2)",
  [3] = "Trade Session: Ok For Morning And Core (3)",
  [4] = "Trade Session: Ok For Late Hours (4)",
  [6] = "Trade Session: Ok For Core And Late (6)",
  [7] = "Trade Session: Ok For Morning Core And Late (7)",
  [8] = "Trade Session: Ok For Overnight Hours (8)",
  [15] = "Trade Session: Ok For Overnight Morning Core And Late (15)",
}

nyse_arcaequities_arcabook_pillar_v2_2.trade_session.display = function(value)
  return nyse_arcaequities_arcabook_pillar_v2_2.trade_session.labels[value] or "Trade Session: Unknown("..value..")"
end

-- Dissect: Trade Session
nyse_arcaequities_arcabook_pillar_v2_2.trade_session.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.trade_session.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.trade_session.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.trade_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.trade_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume: This field contains the order quantity in shares.

nyse_arcaequities_arcabook_pillar_v2_2.volume = {}

-- Size: Volume
nyse_arcaequities_arcabook_pillar_v2_2.volume.size = 4

-- Parse: Volume
nyse_arcaequities_arcabook_pillar_v2_2.volume.parse = TvbRange.le_uint

-- Display: Volume
nyse_arcaequities_arcabook_pillar_v2_2.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nyse_arcaequities_arcabook_pillar_v2_2.volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.volume.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_pillar_v2_2.volume.parse(range)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

nyse_arcaequities_arcabook_pillar_v2_2.timestamp = {}

-- Translate: Timestamp
nyse_arcaequities_arcabook_pillar_v2_2.timestamp.translate = function(source_time_ns, stored_source_time)
  return UInt64.new(stored_source_time) * 1000000000 + source_time_ns
end

-- Display: Timestamp
nyse_arcaequities_arcabook_pillar_v2_2.timestamp.display = function(source_time_ns, stored_source_time)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_source_time + math.floor(source_time_ns / 1000000000)
  local fraction = source_time_ns % 1000000000

  local format = nyse_arcaequities_arcabook_pillar_v2_2.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
nyse_arcaequities_arcabook_pillar_v2_2.timestamp.composite = function(buffer, offset, stored_source_time, packet, parent)
  local length = nyse_arcaequities_arcabook_pillar_v2_2.source_time_ns.size
  local range = buffer(offset, length)
  local source_time_ns = range:le_uint()
  local value = nyse_arcaequities_arcabook_pillar_v2_2.timestamp.translate(source_time_ns, stored_source_time)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.timestamp.display(source_time_ns, stored_source_time, packet)
  parent = tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.timestamp, range, value, display)

  nyse_arcaequities_arcabook_pillar_v2_2.source_time.generated(stored_source_time, range, packet, parent)

  display = nyse_arcaequities_arcabook_pillar_v2_2.source_time_ns.display(source_time_ns)
  tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.source_time_ns, range, source_time_ns, display)

  return offset + length, value
end

-- Dissect: Timestamp
nyse_arcaequities_arcabook_pillar_v2_2.timestamp.dissect = function(buffer, offset, packet, parent)
  if nyse_arcaequities_arcabook_pillar_v2_2.timestamp_format ~= 0 then
    local stored_source_time = nyse_arcaequities_arcabook_pillar_v2_2.source_time.current

    if stored_source_time ~= nil then
      return nyse_arcaequities_arcabook_pillar_v2_2.timestamp.composite(buffer, offset, stored_source_time, packet, parent)
    end
  end

  return nyse_arcaequities_arcabook_pillar_v2_2.source_time_ns.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Nyse ArcaEquities ArcaBook Pillar 2.2
-----------------------------------------------------------------------

-- ***********************************************************************
-- Attributed Add Order Refresh Message: ArcaBook Attributed Add Order Refresh Message

nyse_arcaequities_arcabook_pillar_v2_2.attributed_add_order_refresh_message = {}

-- Size: Attributed Add Order Refresh Message
nyse_arcaequities_arcabook_pillar_v2_2.attributed_add_order_refresh_message.size =
  nyse_arcaequities_arcabook_pillar_v2_2.source_time.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.source_time_ns.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.order_id.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.price.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.volume.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.side.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.trade_session.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.firm_id.size

-- Display: Attributed Add Order Refresh Message
nyse_arcaequities_arcabook_pillar_v2_2.attributed_add_order_refresh_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Attributed Add Order Refresh Message
nyse_arcaequities_arcabook_pillar_v2_2.attributed_add_order_refresh_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_arcaequities_arcabook_pillar_v2_2.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaequities_arcabook_pillar_v2_2.source_time.current = source_time

  if not packet.visited then
    nyse_arcaequities_arcabook_pillar_v2_2.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaequities_arcabook_pillar_v2_2.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary
  index, symbol_index = nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.dissect(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = nyse_arcaequities_arcabook_pillar_v2_2.order_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_arcaequities_arcabook_pillar_v2_2.price.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_arcaequities_arcabook_pillar_v2_2.volume.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_arcaequities_arcabook_pillar_v2_2.side.dissect(buffer, index, packet, parent)

  -- Order Idgtc Indicator: Binary
  index, order_idgtc_indicator = nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.dissect(buffer, index, packet, parent)

  -- Trade Session: Binary
  index, trade_session = nyse_arcaequities_arcabook_pillar_v2_2.trade_session.dissect(buffer, index, packet, parent)

  -- Firm Id: Binary
  index, firm_id = nyse_arcaequities_arcabook_pillar_v2_2.firm_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Attributed Add Order Refresh Message
nyse_arcaequities_arcabook_pillar_v2_2.attributed_add_order_refresh_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.attributed_add_order_refresh_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_pillar_v2_2.attributed_add_order_refresh_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_pillar_v2_2.attributed_add_order_refresh_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_pillar_v2_2.attributed_add_order_refresh_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Attributed Add Order Message: ArcaBook Attributed Add Order Message

nyse_arcaequities_arcabook_pillar_v2_2.attributed_add_order_message = {}

-- Size: Attributed Add Order Message
nyse_arcaequities_arcabook_pillar_v2_2.attributed_add_order_message.size =
  nyse_arcaequities_arcabook_pillar_v2_2.source_time_ns.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.order_id.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.price.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.volume.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.side.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.trade_session.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.firm_id.size

-- Display: Attributed Add Order Message
nyse_arcaequities_arcabook_pillar_v2_2.attributed_add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Attributed Add Order Message
nyse_arcaequities_arcabook_pillar_v2_2.attributed_add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaequities_arcabook_pillar_v2_2.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary
  index, symbol_index = nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.dissect(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = nyse_arcaequities_arcabook_pillar_v2_2.order_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_arcaequities_arcabook_pillar_v2_2.price.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_arcaequities_arcabook_pillar_v2_2.volume.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_arcaequities_arcabook_pillar_v2_2.side.dissect(buffer, index, packet, parent)

  -- Order Idgtc Indicator: Binary
  index, order_idgtc_indicator = nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.dissect(buffer, index, packet, parent)

  -- Trade Session: Binary
  index, trade_session = nyse_arcaequities_arcabook_pillar_v2_2.trade_session.dissect(buffer, index, packet, parent)

  -- Firm Id: Binary
  index, firm_id = nyse_arcaequities_arcabook_pillar_v2_2.firm_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Attributed Add Order Message
nyse_arcaequities_arcabook_pillar_v2_2.attributed_add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.attributed_add_order_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_pillar_v2_2.attributed_add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_pillar_v2_2.attributed_add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_pillar_v2_2.attributed_add_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Refresh Message: ArcaBook Add Order Refresh Message

nyse_arcaequities_arcabook_pillar_v2_2.add_order_refresh_message = {}

-- Size: Add Order Refresh Message
nyse_arcaequities_arcabook_pillar_v2_2.add_order_refresh_message.size =
  nyse_arcaequities_arcabook_pillar_v2_2.source_time.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.source_time_ns.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.order_id.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.price.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.volume.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.side.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.trade_session.size

-- Display: Add Order Refresh Message
nyse_arcaequities_arcabook_pillar_v2_2.add_order_refresh_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Refresh Message
nyse_arcaequities_arcabook_pillar_v2_2.add_order_refresh_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_arcaequities_arcabook_pillar_v2_2.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaequities_arcabook_pillar_v2_2.source_time.current = source_time

  if not packet.visited then
    nyse_arcaequities_arcabook_pillar_v2_2.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaequities_arcabook_pillar_v2_2.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary
  index, symbol_index = nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.dissect(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = nyse_arcaequities_arcabook_pillar_v2_2.order_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_arcaequities_arcabook_pillar_v2_2.price.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_arcaequities_arcabook_pillar_v2_2.volume.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_arcaequities_arcabook_pillar_v2_2.side.dissect(buffer, index, packet, parent)

  -- Order Idgtc Indicator: Binary
  index, order_idgtc_indicator = nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.dissect(buffer, index, packet, parent)

  -- Trade Session: Binary
  index, trade_session = nyse_arcaequities_arcabook_pillar_v2_2.trade_session.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Refresh Message
nyse_arcaequities_arcabook_pillar_v2_2.add_order_refresh_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.add_order_refresh_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_pillar_v2_2.add_order_refresh_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_pillar_v2_2.add_order_refresh_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_pillar_v2_2.add_order_refresh_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Imbalance Message: ArcaBook Imbalance Message

nyse_arcaequities_arcabook_pillar_v2_2.imbalance_message = {}

-- Size: Imbalance Message
nyse_arcaequities_arcabook_pillar_v2_2.imbalance_message.size =
  nyse_arcaequities_arcabook_pillar_v2_2.source_time.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.source_time_ns.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.indicative_match_price.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.paired_qty.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.total_imbalance_qty.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.market_imbalance_qty.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.auction_time.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.auction_type.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.imbalance_side.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.continuous_book_clearing_price.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.closing_only_clearing_price.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.ssr_filing_price.size

-- Display: Imbalance Message
nyse_arcaequities_arcabook_pillar_v2_2.imbalance_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Imbalance Message
nyse_arcaequities_arcabook_pillar_v2_2.imbalance_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_arcaequities_arcabook_pillar_v2_2.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaequities_arcabook_pillar_v2_2.source_time.current = source_time

  if not packet.visited then
    nyse_arcaequities_arcabook_pillar_v2_2.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaequities_arcabook_pillar_v2_2.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary
  index, symbol_index = nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.dissect(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Indicative Match Price: Binary
  index, indicative_match_price = nyse_arcaequities_arcabook_pillar_v2_2.indicative_match_price.dissect(buffer, index, packet, parent)

  -- Paired Qty: Binary
  index, paired_qty = nyse_arcaequities_arcabook_pillar_v2_2.paired_qty.dissect(buffer, index, packet, parent)

  -- Total Imbalance Qty: Binary
  index, total_imbalance_qty = nyse_arcaequities_arcabook_pillar_v2_2.total_imbalance_qty.dissect(buffer, index, packet, parent)

  -- Market Imbalance Qty: Binary
  index, market_imbalance_qty = nyse_arcaequities_arcabook_pillar_v2_2.market_imbalance_qty.dissect(buffer, index, packet, parent)

  -- Auction Time: Binary
  index, auction_time = nyse_arcaequities_arcabook_pillar_v2_2.auction_time.dissect(buffer, index, packet, parent)

  -- Auction Type: ASCII
  index, auction_type = nyse_arcaequities_arcabook_pillar_v2_2.auction_type.dissect(buffer, index, packet, parent)

  -- Imbalance Side: ASCII
  index, imbalance_side = nyse_arcaequities_arcabook_pillar_v2_2.imbalance_side.dissect(buffer, index, packet, parent)

  -- Continuous Book Clearing Price: Binary
  index, continuous_book_clearing_price = nyse_arcaequities_arcabook_pillar_v2_2.continuous_book_clearing_price.dissect(buffer, index, packet, parent)

  -- Closing Only Clearing Price: Binary
  index, closing_only_clearing_price = nyse_arcaequities_arcabook_pillar_v2_2.closing_only_clearing_price.dissect(buffer, index, packet, parent)

  -- Ssr Filing Price: Binary
  index, ssr_filing_price = nyse_arcaequities_arcabook_pillar_v2_2.ssr_filing_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Imbalance Message
nyse_arcaequities_arcabook_pillar_v2_2.imbalance_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.imbalance_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_pillar_v2_2.imbalance_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_pillar_v2_2.imbalance_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_pillar_v2_2.imbalance_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Message: ArcaBook Execution Message

nyse_arcaequities_arcabook_pillar_v2_2.execution_message = {}

-- Size: Execution Message
nyse_arcaequities_arcabook_pillar_v2_2.execution_message.size =
  nyse_arcaequities_arcabook_pillar_v2_2.source_time_ns.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.order_id.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.price.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.volume.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.execution_reason_code.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.trade_id.size

-- Display: Execution Message
nyse_arcaequities_arcabook_pillar_v2_2.execution_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Message
nyse_arcaequities_arcabook_pillar_v2_2.execution_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaequities_arcabook_pillar_v2_2.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary
  index, symbol_index = nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.dissect(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = nyse_arcaequities_arcabook_pillar_v2_2.order_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_arcaequities_arcabook_pillar_v2_2.price.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_arcaequities_arcabook_pillar_v2_2.volume.dissect(buffer, index, packet, parent)

  -- Order Idgtc Indicator: Binary
  index, order_idgtc_indicator = nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.dissect(buffer, index, packet, parent)

  -- Execution Reason Code: Binary
  index, execution_reason_code = nyse_arcaequities_arcabook_pillar_v2_2.execution_reason_code.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_arcaequities_arcabook_pillar_v2_2.trade_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Message
nyse_arcaequities_arcabook_pillar_v2_2.execution_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.execution_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_pillar_v2_2.execution_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_pillar_v2_2.execution_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_pillar_v2_2.execution_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Delete Order Message: ArcaBook Delete Order Message

nyse_arcaequities_arcabook_pillar_v2_2.delete_order_message = {}

-- Size: Delete Order Message
nyse_arcaequities_arcabook_pillar_v2_2.delete_order_message.size =
  nyse_arcaequities_arcabook_pillar_v2_2.source_time_ns.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.order_id.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.side.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.delete_reason_code.size

-- Display: Delete Order Message
nyse_arcaequities_arcabook_pillar_v2_2.delete_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Message
nyse_arcaequities_arcabook_pillar_v2_2.delete_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaequities_arcabook_pillar_v2_2.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary
  index, symbol_index = nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.dissect(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = nyse_arcaequities_arcabook_pillar_v2_2.order_id.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_arcaequities_arcabook_pillar_v2_2.side.dissect(buffer, index, packet, parent)

  -- Order Idgtc Indicator: Binary
  index, order_idgtc_indicator = nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.dissect(buffer, index, packet, parent)

  -- Delete Reason Code: Binary
  index, delete_reason_code = nyse_arcaequities_arcabook_pillar_v2_2.delete_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Order Message
nyse_arcaequities_arcabook_pillar_v2_2.delete_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.delete_order_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_pillar_v2_2.delete_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_pillar_v2_2.delete_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_pillar_v2_2.delete_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Order Message: ArcaBook Modify Order Message

nyse_arcaequities_arcabook_pillar_v2_2.modify_order_message = {}

-- Size: Modify Order Message
nyse_arcaequities_arcabook_pillar_v2_2.modify_order_message.size =
  nyse_arcaequities_arcabook_pillar_v2_2.source_time_ns.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.order_id.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.price.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.volume.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.side.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.modify_reason_code.size

-- Display: Modify Order Message
nyse_arcaequities_arcabook_pillar_v2_2.modify_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Message
nyse_arcaequities_arcabook_pillar_v2_2.modify_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaequities_arcabook_pillar_v2_2.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary
  index, symbol_index = nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.dissect(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = nyse_arcaequities_arcabook_pillar_v2_2.order_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_arcaequities_arcabook_pillar_v2_2.price.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_arcaequities_arcabook_pillar_v2_2.volume.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_arcaequities_arcabook_pillar_v2_2.side.dissect(buffer, index, packet, parent)

  -- Order Idgtc Indicator: Binary
  index, order_idgtc_indicator = nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.dissect(buffer, index, packet, parent)

  -- Modify Reason Code: Binary
  index, modify_reason_code = nyse_arcaequities_arcabook_pillar_v2_2.modify_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Message
nyse_arcaequities_arcabook_pillar_v2_2.modify_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.modify_order_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_pillar_v2_2.modify_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_pillar_v2_2.modify_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_pillar_v2_2.modify_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Message: ArcaBook Add Order Message

nyse_arcaequities_arcabook_pillar_v2_2.add_order_message = {}

-- Size: Add Order Message
nyse_arcaequities_arcabook_pillar_v2_2.add_order_message.size =
  nyse_arcaequities_arcabook_pillar_v2_2.source_time_ns.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.order_id.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.price.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.volume.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.side.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.trade_session.size

-- Display: Add Order Message
nyse_arcaequities_arcabook_pillar_v2_2.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
nyse_arcaequities_arcabook_pillar_v2_2.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaequities_arcabook_pillar_v2_2.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary
  index, symbol_index = nyse_arcaequities_arcabook_pillar_v2_2.symbol_index.dissect(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_arcaequities_arcabook_pillar_v2_2.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = nyse_arcaequities_arcabook_pillar_v2_2.order_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_arcaequities_arcabook_pillar_v2_2.price.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_arcaequities_arcabook_pillar_v2_2.volume.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_arcaequities_arcabook_pillar_v2_2.side.dissect(buffer, index, packet, parent)

  -- Order Idgtc Indicator: Binary
  index, order_idgtc_indicator = nyse_arcaequities_arcabook_pillar_v2_2.order_idgtc_indicator.dissect(buffer, index, packet, parent)

  -- Trade Session: Binary
  index, trade_session = nyse_arcaequities_arcabook_pillar_v2_2.trade_session.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
nyse_arcaequities_arcabook_pillar_v2_2.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.add_order_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_pillar_v2_2.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_pillar_v2_2.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_pillar_v2_2.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nyse_arcaequities_arcabook_pillar_v2_2.payload = {}

-- Dispatch: Payload
nyse_arcaequities_arcabook_pillar_v2_2.payload.dispatch = {
  [100] = nyse_arcaequities_arcabook_pillar_v2_2.add_order_message.dissect,
  [101] = nyse_arcaequities_arcabook_pillar_v2_2.modify_order_message.dissect,
  [102] = nyse_arcaequities_arcabook_pillar_v2_2.delete_order_message.dissect,
  [103] = nyse_arcaequities_arcabook_pillar_v2_2.execution_message.dissect,
  [105] = nyse_arcaequities_arcabook_pillar_v2_2.imbalance_message.dissect,
  [106] = nyse_arcaequities_arcabook_pillar_v2_2.add_order_refresh_message.dissect,
  [107] = nyse_arcaequities_arcabook_pillar_v2_2.attributed_add_order_message.dissect,
  [108] = nyse_arcaequities_arcabook_pillar_v2_2.attributed_add_order_refresh_message.dissect,
}

-- Dissect: Payload
nyse_arcaequities_arcabook_pillar_v2_2.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nyse_arcaequities_arcabook_pillar_v2_2.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: ArcaBook message header

nyse_arcaequities_arcabook_pillar_v2_2.message_header = {}

-- Size: Message Header
nyse_arcaequities_arcabook_pillar_v2_2.message_header.size =
  nyse_arcaequities_arcabook_pillar_v2_2.message_size.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.message_type.size

-- Display: Message Header
nyse_arcaequities_arcabook_pillar_v2_2.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nyse_arcaequities_arcabook_pillar_v2_2.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: 2 Byte Unsigned Fixed Width Integer
  index, message_size = nyse_arcaequities_arcabook_pillar_v2_2.message_size.dissect(buffer, index, packet, parent)

  -- Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 8 values
  index, message_type = nyse_arcaequities_arcabook_pillar_v2_2.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nyse_arcaequities_arcabook_pillar_v2_2.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.message_header, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_pillar_v2_2.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_pillar_v2_2.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_pillar_v2_2.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: ArcaBook message

nyse_arcaequities_arcabook_pillar_v2_2.message = {}

-- Read runtime size of: Message
nyse_arcaequities_arcabook_pillar_v2_2.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Size
  local message_size = buffer(offset, 2):le_uint()

  return message_size
end

-- Display: Message
nyse_arcaequities_arcabook_pillar_v2_2.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nyse_arcaequities_arcabook_pillar_v2_2.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nyse_arcaequities_arcabook_pillar_v2_2.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.message_sequence_number, UInt64.new(nyse_arcaequities_arcabook_pillar_v2_2.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nyse_arcaequities_arcabook_pillar_v2_2.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 2, 2):le_uint()

  -- Payload: Runtime Type with 8 branches
  index = nyse_arcaequities_arcabook_pillar_v2_2.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nyse_arcaequities_arcabook_pillar_v2_2.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nyse_arcaequities_arcabook_pillar_v2_2.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.message, buffer(offset, 0))
    local current = nyse_arcaequities_arcabook_pillar_v2_2.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nyse_arcaequities_arcabook_pillar_v2_2.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_arcaequities_arcabook_pillar_v2_2.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: ArcaBook heartbeat, a packet header with no messages behind it

nyse_arcaequities_arcabook_pillar_v2_2.heartbeat = {}

-- Display: Heartbeat
nyse_arcaequities_arcabook_pillar_v2_2.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nyse_arcaequities_arcabook_pillar_v2_2.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nyse_arcaequities_arcabook_pillar_v2_2.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nyse_arcaequities_arcabook_pillar_v2_2.messages = {}

-- Dispatch: Messages
nyse_arcaequities_arcabook_pillar_v2_2.messages.dispatch = {
  [1] = nyse_arcaequities_arcabook_pillar_v2_2.heartbeat.dissect,
}

-- Dissect: Messages
nyse_arcaequities_arcabook_pillar_v2_2.messages.dissect = function(buffer, offset, packet, parent, delivery_flag)
  local dissect = nyse_arcaequities_arcabook_pillar_v2_2.messages.dispatch[delivery_flag]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, number_msgs do

    -- Dependency element: Message Size
    local message_size = buffer(offset, 2):le_uint()

    -- Message: Struct of 2 fields
    offset = nyse_arcaequities_arcabook_pillar_v2_2.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Send Time: The time when this packet was published to the multicast channel

nyse_arcaequities_arcabook_pillar_v2_2.send_time = {}

-- Size: Send Time
nyse_arcaequities_arcabook_pillar_v2_2.send_time.size =
  nyse_arcaequities_arcabook_pillar_v2_2.seconds.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.nanoseconds.size

-- Display: Send Time
nyse_arcaequities_arcabook_pillar_v2_2.send_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = nyse_arcaequities_arcabook_pillar_v2_2.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Send Time
nyse_arcaequities_arcabook_pillar_v2_2.send_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: 4 Byte Unsigned Fixed Width Integer
  index, seconds = nyse_arcaequities_arcabook_pillar_v2_2.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Binary
  index, nanoseconds = nyse_arcaequities_arcabook_pillar_v2_2.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local send_time = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, send_time
end

-- Dissect: Send Time
nyse_arcaequities_arcabook_pillar_v2_2.send_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):le_uint()
    local nanoseconds = buffer(offset + 4, 4):le_uint()
    local length = nyse_arcaequities_arcabook_pillar_v2_2.send_time.size
    -- The preference picks the field declared in its time base
    local field = omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.send_time_utc
    if nyse_arcaequities_arcabook_pillar_v2_2.timestamp_format == 2 then field = omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.send_time end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = nyse_arcaequities_arcabook_pillar_v2_2.send_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_pillar_v2_2.send_time.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet Header: ArcaBook common client udp packet header

nyse_arcaequities_arcabook_pillar_v2_2.packet_header = {}

-- Size: Packet Header
nyse_arcaequities_arcabook_pillar_v2_2.packet_header.size =
  nyse_arcaequities_arcabook_pillar_v2_2.pkt_size.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.delivery_flag.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.number_msgs.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.seq_num.size + 
  nyse_arcaequities_arcabook_pillar_v2_2.send_time.size

-- Display: Packet Header
nyse_arcaequities_arcabook_pillar_v2_2.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nyse_arcaequities_arcabook_pillar_v2_2.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Pkt Size: 2 Byte Unsigned Fixed Width Integer
  index, pkt_size = nyse_arcaequities_arcabook_pillar_v2_2.pkt_size.dissect(buffer, index, packet, parent)

  -- Delivery Flag: 1 Byte Unsigned Fixed Width Integer Enum with 11 values
  index, delivery_flag = nyse_arcaequities_arcabook_pillar_v2_2.delivery_flag.dissect(buffer, index, packet, parent)

  -- Number Msgs: 1 Byte Unsigned Fixed Width Integer
  index, number_msgs = nyse_arcaequities_arcabook_pillar_v2_2.number_msgs.dissect(buffer, index, packet, parent)

  -- Seq Num: 4 Byte Unsigned Fixed Width Integer
  index, seq_num = nyse_arcaequities_arcabook_pillar_v2_2.seq_num.dissect(buffer, index, packet, parent)

  -- Send Time: Struct of 2 fields
  index, send_time = nyse_arcaequities_arcabook_pillar_v2_2.send_time.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nyse_arcaequities_arcabook_pillar_v2_2.packet_sequence = seq_num

  return index
end

-- Dissect: Packet Header
nyse_arcaequities_arcabook_pillar_v2_2.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2.fields.packet_header, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_pillar_v2_2.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_pillar_v2_2.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_pillar_v2_2.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: ArcaBook common client udp packet

nyse_arcaequities_arcabook_pillar_v2_2.packet = {}

-- Verify required size of Udp packet
nyse_arcaequities_arcabook_pillar_v2_2.packet.requiredsize = function(buffer)
  return buffer:len() >= nyse_arcaequities_arcabook_pillar_v2_2.packet_header.size
end

-- Dissect Packet
nyse_arcaequities_arcabook_pillar_v2_2.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nyse_arcaequities_arcabook_pillar_v2_2.conversation.data(packet)
  if not packet.visited then
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
  end
  nyse_arcaequities_arcabook_pillar_v2_2.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaequities_arcabook_pillar_v2_2.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaequities_arcabook_pillar_v2_2.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaequities_arcabook_pillar_v2_2.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = nyse_arcaequities_arcabook_pillar_v2_2.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Delivery Flag
  local delivery_flag = buffer(index - 14, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = nyse_arcaequities_arcabook_pillar_v2_2.messages.dissect(buffer, index, packet, parent, delivery_flag)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nyse_arcaequities_arcabook_pillar_v2_2.init()
  nyse_arcaequities_arcabook_pillar_v2_2.source_time.current = nil
  nyse_arcaequities_arcabook_pillar_v2_2.conversation.current = nil
  nyse_arcaequities_arcabook_pillar_v2_2.conversation.flows = {}
end

-- Dissector for Nyse ArcaEquities ArcaBook Pillar 2.2
function omi_nyse_arcaequities_arcabook_pillar_v2_2.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nyse_arcaequities_arcabook_pillar_v2_2.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nyse_arcaequities_arcabook_pillar_v2_2, buffer(), omi_nyse_arcaequities_arcabook_pillar_v2_2.description, "("..buffer:len().." Bytes)")
  return nyse_arcaequities_arcabook_pillar_v2_2.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nyse ArcaEquities ArcaBook Pillar 2.2 (Udp)
local function omi_nyse_arcaequities_arcabook_pillar_v2_2_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nyse_arcaequities_arcabook_pillar_v2_2.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nyse_arcaequities_arcabook_pillar_v2_2
  omi_nyse_arcaequities_arcabook_pillar_v2_2.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nyse ArcaEquities ArcaBook Pillar 2.2
omi_nyse_arcaequities_arcabook_pillar_v2_2:register_heuristic("udp", omi_nyse_arcaequities_arcabook_pillar_v2_2_udp_heuristic)

-- Register Nyse ArcaEquities ArcaBook Pillar 2.2 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nyse_arcaequities_arcabook_pillar_v2_2)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: New York Stock Exchange
--   Version: 2.2
--   Since: 1.10
--   Date: Thursday, July 30, 2026
--   Specification: ArcaBook_Client_Specification.pdf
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
