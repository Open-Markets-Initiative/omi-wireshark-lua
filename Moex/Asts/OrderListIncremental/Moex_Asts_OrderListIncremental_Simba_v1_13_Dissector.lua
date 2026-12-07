-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Moex Asts OrderListIncremental Simba 1.13 Protocol
local omi_moex_asts_orderlistincremental_simba_v1_13 = Proto("Omi.Moex.Asts.OrderListIncremental.Simba.v1.13", "Moex Asts OrderListIncremental Simba 1.13")

-- Protocol table
local moex_asts_orderlistincremental_simba_v1_13 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Moex Asts OrderListIncremental Simba 1.13 Fields
omi_moex_asts_orderlistincremental_simba_v1_13.fields.auction_result = ProtoField.new("Auction Result", "moex.asts.orderlistincremental.simba.v1.13.auctionresult", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000080, "AuctionResult")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.best_prices_message_no_m_d_entries_group = ProtoField.new("Best Prices Message No M D Entries Group", "moex.asts.orderlistincremental.simba.v1.13.bestpricesmessagenomdentriesgroup", ftypes.STRING, nil, nil, nil, "NoMDEntries")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.best_prices_message_no_m_d_entries_groups = ProtoField.new("Best Prices Message No M D Entries Groups", "moex.asts.orderlistincremental.simba.v1.13.bestpricesmessagenomdentriesgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.block_length = ProtoField.new("Block Length", "moex.asts.orderlistincremental.simba.v1.13.blocklength", ftypes.UINT16, nil, nil, nil, "blockLength")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.board = ProtoField.new("Board", "moex.asts.orderlistincremental.simba.v1.13.board", ftypes.STRING)
omi_moex_asts_orderlistincremental_simba_v1_13.fields.confirmed = ProtoField.new("Confirmed", "moex.asts.orderlistincremental.simba.v1.13.confirmed", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000020)
omi_moex_asts_orderlistincremental_simba_v1_13.fields.dark_pool = ProtoField.new("Dark Pool", "moex.asts.orderlistincremental.simba.v1.13.darkpool", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000040, "DarkPool")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.end_of_snapshot = ProtoField.new("End Of Snapshot", "moex.asts.orderlistincremental.simba.v1.13.endofsnapshot", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "EndOfSnapshot")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.exchange_trading_session_id = ProtoField.new("Exchange Trading Session Id", "moex.asts.orderlistincremental.simba.v1.13.exchangetradingsessionid", ftypes.UINT32, nil, nil, nil, "ExchangeTradingSessionID")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.group_size = ProtoField.new("Group Size", "moex.asts.orderlistincremental.simba.v1.13.groupsize", ftypes.STRING, nil, nil, nil, "groupSize")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.incremental_packet = ProtoField.new("Incremental Packet", "moex.asts.orderlistincremental.simba.v1.13.incrementalpacket", ftypes.UINT16, {[0]="Snapshot Packet", [1]="Incremental Packet"}, base.DEC, 0x0008, "IncrementalPacket")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.incremental_packet_header = ProtoField.new("Incremental Packet Header", "moex.asts.orderlistincremental.simba.v1.13.incrementalpacketheader", ftypes.STRING, nil, nil, nil, "MarketDataDummyMessage")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.last_fragment = ProtoField.new("Last Fragment", "moex.asts.orderlistincremental.simba.v1.13.lastfragment", ftypes.UINT16, {[0]="Fragment", [1]="Last Fragment"}, base.DEC, 0x0001, "LastFragment")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.last_px = ProtoField.new("Last Px", "moex.asts.orderlistincremental.simba.v1.13.lastpx", ftypes.DOUBLE, nil, nil, nil, "LastPx")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.last_qty = ProtoField.new("Last Qty", "moex.asts.orderlistincremental.simba.v1.13.lastqty", ftypes.INT64, nil, nil, nil, "LastQty")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.market_data_packet_header = ProtoField.new("Market Data Packet Header", "moex.asts.orderlistincremental.simba.v1.13.marketdatapacketheader", ftypes.STRING, nil, nil, nil, "MarketDataDummyMessage")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.market_in_auction = ProtoField.new("Market In Auction", "moex.asts.orderlistincremental.simba.v1.13.marketinauction", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000004, "MarketInAuction")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.md_entry_id = ProtoField.new("Md Entry Id", "moex.asts.orderlistincremental.simba.v1.13.mdentryid", ftypes.INT64, nil, nil, nil, "MDEntryID")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.md_entry_px = ProtoField.new("Md Entry Px", "moex.asts.orderlistincremental.simba.v1.13.mdentrypx", ftypes.DOUBLE, nil, nil, nil, "MDEntryPx")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.md_entry_size = ProtoField.new("Md Entry Size", "moex.asts.orderlistincremental.simba.v1.13.mdentrysize", ftypes.INT64, nil, nil, nil, "MDEntrySize")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.md_entry_type = ProtoField.new("Md Entry Type", "moex.asts.orderlistincremental.simba.v1.13.mdentrytype", ftypes.STRING, nil, nil, nil, "MDEntryType")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.md_flags = ProtoField.new("Md Flags", "moex.asts.orderlistincremental.simba.v1.13.mdflags", ftypes.STRING, nil, nil, nil, "MDFlagSet bit set")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.md_last_fragment = ProtoField.new("Md Last Fragment", "moex.asts.orderlistincremental.simba.v1.13.mdlastfragment", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000008, "LastFragment")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.md_update_action = ProtoField.new("Md Update Action", "moex.asts.orderlistincremental.simba.v1.13.mdupdateaction", ftypes.UINT8, nil, nil, nil, "MDUpdateAction")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.mkt_bid_px = ProtoField.new("Mkt Bid Px", "moex.asts.orderlistincremental.simba.v1.13.mktbidpx", ftypes.DOUBLE, nil, nil, nil, "Best bid price")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.mkt_bid_size = ProtoField.new("Mkt Bid Size", "moex.asts.orderlistincremental.simba.v1.13.mktbidsize", ftypes.INT64, nil, nil, nil, "Total qty in best bid")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.mkt_offer_px = ProtoField.new("Mkt Offer Px", "moex.asts.orderlistincremental.simba.v1.13.mktofferpx", ftypes.DOUBLE, nil, nil, nil, "Best offer price")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.mkt_offer_size = ProtoField.new("Mkt Offer Size", "moex.asts.orderlistincremental.simba.v1.13.mktoffersize", ftypes.INT64, nil, nil, nil, "Total qty in best offer")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.msg_flags = ProtoField.new("Msg Flags", "moex.asts.orderlistincremental.simba.v1.13.msgflags", ftypes.STRING, nil, nil, nil, "MsgFlagsSet bit set")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.msg_seq_num = ProtoField.new("Msg Seq Num", "moex.asts.orderlistincremental.simba.v1.13.msgseqnum", ftypes.UINT32, nil, nil, nil, "MsgSeqNum")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.msg_size = ProtoField.new("Msg Size", "moex.asts.orderlistincremental.simba.v1.13.msgsize", ftypes.UINT16, nil, nil, nil, "MsgSize")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.negotiated = ProtoField.new("Negotiated", "moex.asts.orderlistincremental.simba.v1.13.negotiated", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000010)
omi_moex_asts_orderlistincremental_simba_v1_13.fields.num_in_group = ProtoField.new("Num In Group", "moex.asts.orderlistincremental.simba.v1.13.numingroup", ftypes.UINT8, nil, nil, nil, "numInGroup")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.order = ProtoField.new("Order", "moex.asts.orderlistincremental.simba.v1.13.order", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000001)
omi_moex_asts_orderlistincremental_simba_v1_13.fields.quote = ProtoField.new("Quote", "moex.asts.orderlistincremental.simba.v1.13.quote", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000002)
omi_moex_asts_orderlistincremental_simba_v1_13.fields.reserved_5_to_16 = ProtoField.new("Reserved 5 To 16", "moex.asts.orderlistincremental.simba.v1.13.reserved5to16", ftypes.UINT16, nil, base.DEC, 0xFFF0, "12 reserved bits")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.reserved_9_to_32 = ProtoField.new("Reserved 9 To 32", "moex.asts.orderlistincremental.simba.v1.13.reserved9to32", ftypes.UINT32, nil, base.DEC, 0xFFFFFF00, "24 reserved bits")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.rpt_seq_optional = ProtoField.new("Rpt Seq Optional", "moex.asts.orderlistincremental.simba.v1.13.rptseqoptional", ftypes.UINT32, nil, nil, nil, "RptSeq")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.schema_id = ProtoField.new("Schema Id", "moex.asts.orderlistincremental.simba.v1.13.schemaid", ftypes.UINT16, nil, nil, nil, "Message schema identifier")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.sending_time_utc = ProtoField.new("Sending Time", "moex.asts.orderlistincremental.simba.v1.13.sendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "SendingTime")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.sending_time = ProtoField.new("Sending Time", "moex.asts.orderlistincremental.simba.v1.13.sendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "SendingTime")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.start_of_snapshot = ProtoField.new("Start Of Snapshot", "moex.asts.orderlistincremental.simba.v1.13.startofsnapshot", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "StartOfSnapshot")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.symbol = ProtoField.new("Symbol", "moex.asts.orderlistincremental.simba.v1.13.symbol", ftypes.STRING)
omi_moex_asts_orderlistincremental_simba_v1_13.fields.template_id = ProtoField.new("Template Id", "moex.asts.orderlistincremental.simba.v1.13.templateid", ftypes.UINT16, nil, nil, nil, "Message template identifier")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.trade_id = ProtoField.new("Trade Id", "moex.asts.orderlistincremental.simba.v1.13.tradeid", ftypes.UINT64, nil, nil, nil, "TradeID")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.transact_time_utc = ProtoField.new("Transact Time", "moex.asts.orderlistincremental.simba.v1.13.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "TransactTime")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.transact_time = ProtoField.new("Transact Time", "moex.asts.orderlistincremental.simba.v1.13.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "TransactTime")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.version = ProtoField.new("Version", "moex.asts.orderlistincremental.simba.v1.13.version", ftypes.UINT16, nil, nil, nil, "Message schema version")

-- Moex Asts OrderListIncremental Simba 1.13 Framing
omi_moex_asts_orderlistincremental_simba_v1_13.fields.message = ProtoField.new("Message", "moex.asts.orderlistincremental.simba.v1.13.message", ftypes.STRING, nil, nil, nil, "Moex Asts Simba Market Data Message")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.sbe_header = ProtoField.new("Sbe Header", "moex.asts.orderlistincremental.simba.v1.13.sbeheader", ftypes.STRING, nil, nil, nil, "Root block length, message template id, message schema id and schema version")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.udp_packet = ProtoField.new("Udp Packet", "moex.asts.orderlistincremental.simba.v1.13.udppacket", ftypes.STRING, nil, nil, nil, "Moex Asts Simba Incremental Packet")

-- Moex Asts OrderListIncremental 1.13 Application Messages
omi_moex_asts_orderlistincremental_simba_v1_13.fields.best_prices_message = ProtoField.new("Best Prices Message", "moex.asts.orderlistincremental.simba.v1.13.bestpricesmessage", ftypes.STRING, nil, nil, nil, "BestPricesMessage")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.empty_book_message = ProtoField.new("Empty Book Message", "moex.asts.orderlistincremental.simba.v1.13.emptybookmessage", ftypes.BYTES, nil, nil, nil, "EmptyBookMessage")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "moex.asts.orderlistincremental.simba.v1.13.heartbeatmessage", ftypes.BYTES, nil, nil, nil, "HeartbeatMessage")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.order_execution_message = ProtoField.new("Order Execution Message", "moex.asts.orderlistincremental.simba.v1.13.orderexecutionmessage", ftypes.STRING, nil, nil, nil, "OrderExecutionMessage")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.order_update_message = ProtoField.new("Order Update Message", "moex.asts.orderlistincremental.simba.v1.13.orderupdatemessage", ftypes.STRING, nil, nil, nil, "OrderUpdateMessage")
omi_moex_asts_orderlistincremental_simba_v1_13.fields.trade_message = ProtoField.new("Trade Message", "moex.asts.orderlistincremental.simba.v1.13.trademessage", ftypes.STRING, nil, nil, nil, "TradeMessage")

-- Moex Asts OrderListIncremental Simba 1.13 Generated Fields
omi_moex_asts_orderlistincremental_simba_v1_13.fields.best_prices_message_no_m_d_entries_group_index = ProtoField.new("Best Prices Message No M D Entries Group Index", "moex.asts.orderlistincremental.simba.v1.13.bestpricesmessagenomdentriesgroupindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Moex Asts OrderListIncremental Simba 1.13 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
moex_asts_orderlistincremental_simba_v1_13.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Moex Asts OrderListIncremental Simba 1.13 Element Dissection Options
show.application_messages = true
show.repeating_groups = true
show.headers = true
show.structs = true
show.indexes = true

-- Register Moex Asts OrderListIncremental Simba 1.13 Show Options
omi_moex_asts_orderlistincremental_simba_v1_13.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_moex_asts_orderlistincremental_simba_v1_13.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_moex_asts_orderlistincremental_simba_v1_13.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_moex_asts_orderlistincremental_simba_v1_13.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_moex_asts_orderlistincremental_simba_v1_13.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_moex_asts_orderlistincremental_simba_v1_13.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_moex_asts_orderlistincremental_simba_v1_13.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_moex_asts_orderlistincremental_simba_v1_13.prefs.show_application_messages then
    show.application_messages = omi_moex_asts_orderlistincremental_simba_v1_13.prefs.show_application_messages
  end
  if show.headers ~= omi_moex_asts_orderlistincremental_simba_v1_13.prefs.show_headers then
    show.headers = omi_moex_asts_orderlistincremental_simba_v1_13.prefs.show_headers
  end
  if show.repeating_groups ~= omi_moex_asts_orderlistincremental_simba_v1_13.prefs.show_repeating_groups then
    show.repeating_groups = omi_moex_asts_orderlistincremental_simba_v1_13.prefs.show_repeating_groups
  end
  if show.structs ~= omi_moex_asts_orderlistincremental_simba_v1_13.prefs.show_structs then
    show.structs = omi_moex_asts_orderlistincremental_simba_v1_13.prefs.show_structs
  end
  if show.indexes ~= omi_moex_asts_orderlistincremental_simba_v1_13.prefs.show_indexes then
    show.indexes = omi_moex_asts_orderlistincremental_simba_v1_13.prefs.show_indexes
  end
  if moex_asts_orderlistincremental_simba_v1_13.timestamp_format ~= omi_moex_asts_orderlistincremental_simba_v1_13.prefs.timestamp_format then
    moex_asts_orderlistincremental_simba_v1_13.timestamp_format = omi_moex_asts_orderlistincremental_simba_v1_13.prefs.timestamp_format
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
-- Moex Asts OrderListIncremental Simba 1.13 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Block Length

moex_asts_orderlistincremental_simba_v1_13.block_length = {}

-- Size: Block Length
moex_asts_orderlistincremental_simba_v1_13.block_length.size = 2

-- Parse: Block Length
moex_asts_orderlistincremental_simba_v1_13.block_length.parse = TvbRange.le_uint

-- Display: Block Length
moex_asts_orderlistincremental_simba_v1_13.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
moex_asts_orderlistincremental_simba_v1_13.block_length.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.block_length.size
  local range = buffer(offset, length)
  local value = moex_asts_orderlistincremental_simba_v1_13.block_length.parse(range)
  local display = moex_asts_orderlistincremental_simba_v1_13.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Board

moex_asts_orderlistincremental_simba_v1_13.board = {}

-- Size: Board
moex_asts_orderlistincremental_simba_v1_13.board.size = 4

-- Display: Board
moex_asts_orderlistincremental_simba_v1_13.board.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Board: No Value"
  end

  return "Board: "..value
end

-- Dissect: Board
moex_asts_orderlistincremental_simba_v1_13.board.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.board.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = moex_asts_orderlistincremental_simba_v1_13.board.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Board: No Value"
  end

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.board, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exchange Trading Session Id

moex_asts_orderlistincremental_simba_v1_13.exchange_trading_session_id = {}

-- Size: Exchange Trading Session Id
moex_asts_orderlistincremental_simba_v1_13.exchange_trading_session_id.size = 4

-- Parse: Exchange Trading Session Id
moex_asts_orderlistincremental_simba_v1_13.exchange_trading_session_id.parse = TvbRange.le_uint

-- Display: Exchange Trading Session Id
moex_asts_orderlistincremental_simba_v1_13.exchange_trading_session_id.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Exchange Trading Session Id: No Value"
  end

  return "Exchange Trading Session Id: "..value
end

-- Dissect: Exchange Trading Session Id
moex_asts_orderlistincremental_simba_v1_13.exchange_trading_session_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.exchange_trading_session_id.size
  local range = buffer(offset, length)
  local value = moex_asts_orderlistincremental_simba_v1_13.exchange_trading_session_id.parse(range)
  local display = moex_asts_orderlistincremental_simba_v1_13.exchange_trading_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.exchange_trading_session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Px

moex_asts_orderlistincremental_simba_v1_13.last_px = {}

-- Size: Last Px
moex_asts_orderlistincremental_simba_v1_13.last_px.size = 8

-- Parse: Last Px
moex_asts_orderlistincremental_simba_v1_13.last_px.parse = TvbRange.le_int64

-- Display: Last Px
moex_asts_orderlistincremental_simba_v1_13.last_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Last Px: No Value"
  end

  return "Last Px: "..value
end

-- Translate: Last Px
moex_asts_orderlistincremental_simba_v1_13.last_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Last Px
moex_asts_orderlistincremental_simba_v1_13.last_px.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.last_px.size
  local range = buffer(offset, length)
  local raw = moex_asts_orderlistincremental_simba_v1_13.last_px.parse(range)
  local value = moex_asts_orderlistincremental_simba_v1_13.last_px.translate(raw)
  local display = moex_asts_orderlistincremental_simba_v1_13.last_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.last_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Qty

moex_asts_orderlistincremental_simba_v1_13.last_qty = {}

-- Size: Last Qty
moex_asts_orderlistincremental_simba_v1_13.last_qty.size = 8

-- Parse: Last Qty
moex_asts_orderlistincremental_simba_v1_13.last_qty.parse = TvbRange.le_int64

-- Display: Last Qty
moex_asts_orderlistincremental_simba_v1_13.last_qty.display = function(value)
  -- Check if field has value
  if value == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Last Qty: No Value"
  end

  return "Last Qty: "..value
end

-- Dissect: Last Qty
moex_asts_orderlistincremental_simba_v1_13.last_qty.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.last_qty.size
  local range = buffer(offset, length)
  local value = moex_asts_orderlistincremental_simba_v1_13.last_qty.parse(range)
  local display = moex_asts_orderlistincremental_simba_v1_13.last_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.last_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Id

moex_asts_orderlistincremental_simba_v1_13.md_entry_id = {}

-- Size: Md Entry Id
moex_asts_orderlistincremental_simba_v1_13.md_entry_id.size = 8

-- Parse: Md Entry Id
moex_asts_orderlistincremental_simba_v1_13.md_entry_id.parse = TvbRange.le_int64

-- Display: Md Entry Id
moex_asts_orderlistincremental_simba_v1_13.md_entry_id.display = function(value)
  -- Check if field has value
  if value == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Md Entry Id: No Value"
  end

  return "Md Entry Id: "..value
end

-- Dissect: Md Entry Id
moex_asts_orderlistincremental_simba_v1_13.md_entry_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.md_entry_id.size
  local range = buffer(offset, length)
  local value = moex_asts_orderlistincremental_simba_v1_13.md_entry_id.parse(range)
  local display = moex_asts_orderlistincremental_simba_v1_13.md_entry_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.md_entry_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Px

moex_asts_orderlistincremental_simba_v1_13.md_entry_px = {}

-- Size: Md Entry Px
moex_asts_orderlistincremental_simba_v1_13.md_entry_px.size = 8

-- Parse: Md Entry Px
moex_asts_orderlistincremental_simba_v1_13.md_entry_px.parse = TvbRange.le_int64

-- Display: Md Entry Px
moex_asts_orderlistincremental_simba_v1_13.md_entry_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Md Entry Px: No Value"
  end

  return "Md Entry Px: "..value
end

-- Translate: Md Entry Px
moex_asts_orderlistincremental_simba_v1_13.md_entry_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Md Entry Px
moex_asts_orderlistincremental_simba_v1_13.md_entry_px.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.md_entry_px.size
  local range = buffer(offset, length)
  local raw = moex_asts_orderlistincremental_simba_v1_13.md_entry_px.parse(range)
  local value = moex_asts_orderlistincremental_simba_v1_13.md_entry_px.translate(raw)
  local display = moex_asts_orderlistincremental_simba_v1_13.md_entry_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.md_entry_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Size

moex_asts_orderlistincremental_simba_v1_13.md_entry_size = {}

-- Size: Md Entry Size
moex_asts_orderlistincremental_simba_v1_13.md_entry_size.size = 8

-- Parse: Md Entry Size
moex_asts_orderlistincremental_simba_v1_13.md_entry_size.parse = TvbRange.le_int64

-- Display: Md Entry Size
moex_asts_orderlistincremental_simba_v1_13.md_entry_size.display = function(value)
  -- Check if field has value
  if value == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Md Entry Size: No Value"
  end

  return "Md Entry Size: "..value
end

-- Dissect: Md Entry Size
moex_asts_orderlistincremental_simba_v1_13.md_entry_size.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.md_entry_size.size
  local range = buffer(offset, length)
  local value = moex_asts_orderlistincremental_simba_v1_13.md_entry_size.parse(range)
  local display = moex_asts_orderlistincremental_simba_v1_13.md_entry_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.md_entry_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Type

moex_asts_orderlistincremental_simba_v1_13.md_entry_type = {}

-- Size: Md Entry Type
moex_asts_orderlistincremental_simba_v1_13.md_entry_type.size = 1

-- Display: Md Entry Type
moex_asts_orderlistincremental_simba_v1_13.md_entry_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Md Entry Type: No Value"
  end

  if value == "0" then
    return "Md Entry Type: Bid (0)"
  end
  if value == "1" then
    return "Md Entry Type: Offer (1)"
  end
  if value == "J" then
    return "Md Entry Type: Empty Book (J)"
  end

  return "Md Entry Type: Unknown("..value..")"
end

-- Dissect: Md Entry Type
moex_asts_orderlistincremental_simba_v1_13.md_entry_type.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.md_entry_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = moex_asts_orderlistincremental_simba_v1_13.md_entry_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.md_entry_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Update Action

moex_asts_orderlistincremental_simba_v1_13.md_update_action = {}

-- Size: Md Update Action
moex_asts_orderlistincremental_simba_v1_13.md_update_action.size = 1

-- Parse: Md Update Action
moex_asts_orderlistincremental_simba_v1_13.md_update_action.parse = TvbRange.uint

-- Display: Md Update Action
moex_asts_orderlistincremental_simba_v1_13.md_update_action.labels = {
  [0] = "Md Update Action: New (0)",
  [1] = "Md Update Action: Change (1)",
  [2] = "Md Update Action: Delete (2)",
}

moex_asts_orderlistincremental_simba_v1_13.md_update_action.display = function(value)
  return moex_asts_orderlistincremental_simba_v1_13.md_update_action.labels[value] or "Md Update Action: Unknown("..value..")"
end

-- Dissect: Md Update Action
moex_asts_orderlistincremental_simba_v1_13.md_update_action.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.md_update_action.size
  local range = buffer(offset, length)
  local value = moex_asts_orderlistincremental_simba_v1_13.md_update_action.parse(range)
  local display = moex_asts_orderlistincremental_simba_v1_13.md_update_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.md_update_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mkt Bid Px: Best bid price

moex_asts_orderlistincremental_simba_v1_13.mkt_bid_px = {}

-- Size: Mkt Bid Px
moex_asts_orderlistincremental_simba_v1_13.mkt_bid_px.size = 8

-- Parse: Mkt Bid Px
moex_asts_orderlistincremental_simba_v1_13.mkt_bid_px.parse = TvbRange.le_int64

-- Display: Mkt Bid Px
moex_asts_orderlistincremental_simba_v1_13.mkt_bid_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Mkt Bid Px: No Value"
  end

  return "Mkt Bid Px: "..value
end

-- Translate: Mkt Bid Px
moex_asts_orderlistincremental_simba_v1_13.mkt_bid_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Mkt Bid Px
moex_asts_orderlistincremental_simba_v1_13.mkt_bid_px.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.mkt_bid_px.size
  local range = buffer(offset, length)
  local raw = moex_asts_orderlistincremental_simba_v1_13.mkt_bid_px.parse(range)
  local value = moex_asts_orderlistincremental_simba_v1_13.mkt_bid_px.translate(raw)
  local display = moex_asts_orderlistincremental_simba_v1_13.mkt_bid_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.mkt_bid_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mkt Bid Size: Total qty in best bid

moex_asts_orderlistincremental_simba_v1_13.mkt_bid_size = {}

-- Size: Mkt Bid Size
moex_asts_orderlistincremental_simba_v1_13.mkt_bid_size.size = 8

-- Parse: Mkt Bid Size
moex_asts_orderlistincremental_simba_v1_13.mkt_bid_size.parse = TvbRange.le_int64

-- Display: Mkt Bid Size
moex_asts_orderlistincremental_simba_v1_13.mkt_bid_size.display = function(value)
  -- Check if field has value
  if value == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Mkt Bid Size: No Value"
  end

  return "Mkt Bid Size: "..value
end

-- Dissect: Mkt Bid Size
moex_asts_orderlistincremental_simba_v1_13.mkt_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.mkt_bid_size.size
  local range = buffer(offset, length)
  local value = moex_asts_orderlistincremental_simba_v1_13.mkt_bid_size.parse(range)
  local display = moex_asts_orderlistincremental_simba_v1_13.mkt_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.mkt_bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mkt Offer Px: Best offer price

moex_asts_orderlistincremental_simba_v1_13.mkt_offer_px = {}

-- Size: Mkt Offer Px
moex_asts_orderlistincremental_simba_v1_13.mkt_offer_px.size = 8

-- Parse: Mkt Offer Px
moex_asts_orderlistincremental_simba_v1_13.mkt_offer_px.parse = TvbRange.le_int64

-- Display: Mkt Offer Px
moex_asts_orderlistincremental_simba_v1_13.mkt_offer_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Mkt Offer Px: No Value"
  end

  return "Mkt Offer Px: "..value
end

-- Translate: Mkt Offer Px
moex_asts_orderlistincremental_simba_v1_13.mkt_offer_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Mkt Offer Px
moex_asts_orderlistincremental_simba_v1_13.mkt_offer_px.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.mkt_offer_px.size
  local range = buffer(offset, length)
  local raw = moex_asts_orderlistincremental_simba_v1_13.mkt_offer_px.parse(range)
  local value = moex_asts_orderlistincremental_simba_v1_13.mkt_offer_px.translate(raw)
  local display = moex_asts_orderlistincremental_simba_v1_13.mkt_offer_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.mkt_offer_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mkt Offer Size: Total qty in best offer

moex_asts_orderlistincremental_simba_v1_13.mkt_offer_size = {}

-- Size: Mkt Offer Size
moex_asts_orderlistincremental_simba_v1_13.mkt_offer_size.size = 8

-- Parse: Mkt Offer Size
moex_asts_orderlistincremental_simba_v1_13.mkt_offer_size.parse = TvbRange.le_int64

-- Display: Mkt Offer Size
moex_asts_orderlistincremental_simba_v1_13.mkt_offer_size.display = function(value)
  -- Check if field has value
  if value == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Mkt Offer Size: No Value"
  end

  return "Mkt Offer Size: "..value
end

-- Dissect: Mkt Offer Size
moex_asts_orderlistincremental_simba_v1_13.mkt_offer_size.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.mkt_offer_size.size
  local range = buffer(offset, length)
  local value = moex_asts_orderlistincremental_simba_v1_13.mkt_offer_size.parse(range)
  local display = moex_asts_orderlistincremental_simba_v1_13.mkt_offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.mkt_offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Seq Num

moex_asts_orderlistincremental_simba_v1_13.msg_seq_num = {}

-- Size: Msg Seq Num
moex_asts_orderlistincremental_simba_v1_13.msg_seq_num.size = 4

-- Parse: Msg Seq Num
moex_asts_orderlistincremental_simba_v1_13.msg_seq_num.parse = TvbRange.le_uint

-- Display: Msg Seq Num
moex_asts_orderlistincremental_simba_v1_13.msg_seq_num.display = function(value)
  return "Msg Seq Num: "..value
end

-- Dissect: Msg Seq Num
moex_asts_orderlistincremental_simba_v1_13.msg_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.msg_seq_num.size
  local range = buffer(offset, length)
  local value = moex_asts_orderlistincremental_simba_v1_13.msg_seq_num.parse(range)
  local display = moex_asts_orderlistincremental_simba_v1_13.msg_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.msg_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Size

moex_asts_orderlistincremental_simba_v1_13.msg_size = {}

-- Size: Msg Size
moex_asts_orderlistincremental_simba_v1_13.msg_size.size = 2

-- Parse: Msg Size
moex_asts_orderlistincremental_simba_v1_13.msg_size.parse = TvbRange.le_uint

-- Display: Msg Size
moex_asts_orderlistincremental_simba_v1_13.msg_size.display = function(value)
  return "Msg Size: "..value
end

-- Dissect: Msg Size
moex_asts_orderlistincremental_simba_v1_13.msg_size.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.msg_size.size
  local range = buffer(offset, length)
  local value = moex_asts_orderlistincremental_simba_v1_13.msg_size.parse(range)
  local display = moex_asts_orderlistincremental_simba_v1_13.msg_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.msg_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num In Group

moex_asts_orderlistincremental_simba_v1_13.num_in_group = {}

-- Size: Num In Group
moex_asts_orderlistincremental_simba_v1_13.num_in_group.size = 1

-- Parse: Num In Group
moex_asts_orderlistincremental_simba_v1_13.num_in_group.parse = TvbRange.uint

-- Display: Num In Group
moex_asts_orderlistincremental_simba_v1_13.num_in_group.display = function(value)
  return "Num In Group: "..value
end

-- Dissect: Num In Group
moex_asts_orderlistincremental_simba_v1_13.num_in_group.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.num_in_group.size
  local range = buffer(offset, length)
  local value = moex_asts_orderlistincremental_simba_v1_13.num_in_group.parse(range)
  local display = moex_asts_orderlistincremental_simba_v1_13.num_in_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.num_in_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rpt Seq Optional: RptSeq

moex_asts_orderlistincremental_simba_v1_13.rpt_seq_optional = {}

-- Size: Rpt Seq Optional
moex_asts_orderlistincremental_simba_v1_13.rpt_seq_optional.size = 4

-- Parse: Rpt Seq Optional
moex_asts_orderlistincremental_simba_v1_13.rpt_seq_optional.parse = TvbRange.le_uint

-- Display: Rpt Seq Optional
moex_asts_orderlistincremental_simba_v1_13.rpt_seq_optional.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Rpt Seq Optional: No Value"
  end

  return "Rpt Seq Optional: "..value
end

-- Dissect: Rpt Seq Optional
moex_asts_orderlistincremental_simba_v1_13.rpt_seq_optional.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.rpt_seq_optional.size
  local range = buffer(offset, length)
  local value = moex_asts_orderlistincremental_simba_v1_13.rpt_seq_optional.parse(range)
  local display = moex_asts_orderlistincremental_simba_v1_13.rpt_seq_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.rpt_seq_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id: Message schema identifier

moex_asts_orderlistincremental_simba_v1_13.schema_id = {}

-- Size: Schema Id
moex_asts_orderlistincremental_simba_v1_13.schema_id.size = 2

-- Parse: Schema Id
moex_asts_orderlistincremental_simba_v1_13.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
moex_asts_orderlistincremental_simba_v1_13.schema_id.display = function(value)
  if value == 19780 then
    return "Schema Id: Sbe Asts (19780)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
moex_asts_orderlistincremental_simba_v1_13.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.schema_id.size
  local range = buffer(offset, length)
  local value = moex_asts_orderlistincremental_simba_v1_13.schema_id.parse(range)
  local display = moex_asts_orderlistincremental_simba_v1_13.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sending Time

moex_asts_orderlistincremental_simba_v1_13.sending_time = {}

-- Size: Sending Time
moex_asts_orderlistincremental_simba_v1_13.sending_time.size = 8

-- Parse: Sending Time
moex_asts_orderlistincremental_simba_v1_13.sending_time.parse = TvbRange.le_uint64

-- Dissect: Sending Time
moex_asts_orderlistincremental_simba_v1_13.sending_time.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.sending_time.size
  local range = buffer(offset, length)
  local value = moex_asts_orderlistincremental_simba_v1_13.sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_moex_asts_orderlistincremental_simba_v1_13.fields.sending_time
  if moex_asts_orderlistincremental_simba_v1_13.timestamp_format == 3 then field = omi_moex_asts_orderlistincremental_simba_v1_13.fields.sending_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Sending Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Symbol

moex_asts_orderlistincremental_simba_v1_13.symbol = {}

-- Size: Symbol
moex_asts_orderlistincremental_simba_v1_13.symbol.size = 12

-- Display: Symbol
moex_asts_orderlistincremental_simba_v1_13.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
moex_asts_orderlistincremental_simba_v1_13.symbol.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = moex_asts_orderlistincremental_simba_v1_13.symbol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Symbol: No Value"
  end

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id: Message template identifier

moex_asts_orderlistincremental_simba_v1_13.template_id = {}

-- Size: Template Id
moex_asts_orderlistincremental_simba_v1_13.template_id.size = 2

-- Parse: Template Id
moex_asts_orderlistincremental_simba_v1_13.template_id.parse = TvbRange.le_uint

-- Display: Template Id
moex_asts_orderlistincremental_simba_v1_13.template_id.labels = {
  [1] = "Template Id: Heartbeat Message (1)",
  [2] = "Template Id: Sequence Reset Message (2)",
  [3] = "Template Id: Best Prices Message (3)",
  [4] = "Template Id: Empty Book Message (4)",
  [5] = "Template Id: Order Update Message (5)",
  [6] = "Template Id: Order Execution Message (6)",
  [7] = "Template Id: Order Book Snapshot Message (7)",
  [8] = "Template Id: Security Definition Message (8)",
  [9] = "Template Id: Security Status Message (9)",
  [11] = "Template Id: Trading Session Status Message (11)",
  [16] = "Template Id: Trade Message (16)",
  [1000] = "Template Id: Logon Message (1000)",
  [1001] = "Template Id: Logout Message (1001)",
  [1002] = "Template Id: Market Data Request Message (1002)",
  [1003] = "Template Id: Market Data Dummy Message (1003)",
}

moex_asts_orderlistincremental_simba_v1_13.template_id.display = function(value)
  return moex_asts_orderlistincremental_simba_v1_13.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
moex_asts_orderlistincremental_simba_v1_13.template_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.template_id.size
  local range = buffer(offset, length)
  local value = moex_asts_orderlistincremental_simba_v1_13.template_id.parse(range)
  local display = moex_asts_orderlistincremental_simba_v1_13.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id

moex_asts_orderlistincremental_simba_v1_13.trade_id = {}

-- Size: Trade Id
moex_asts_orderlistincremental_simba_v1_13.trade_id.size = 8

-- Parse: Trade Id
moex_asts_orderlistincremental_simba_v1_13.trade_id.parse = TvbRange.le_uint64

-- Display: Trade Id
moex_asts_orderlistincremental_simba_v1_13.trade_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Trade Id: No Value"
  end

  return "Trade Id: "..value
end

-- Dissect: Trade Id
moex_asts_orderlistincremental_simba_v1_13.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.trade_id.size
  local range = buffer(offset, length)
  local value = moex_asts_orderlistincremental_simba_v1_13.trade_id.parse(range)
  local display = moex_asts_orderlistincremental_simba_v1_13.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transact Time

moex_asts_orderlistincremental_simba_v1_13.transact_time = {}

-- Size: Transact Time
moex_asts_orderlistincremental_simba_v1_13.transact_time.size = 8

-- Parse: Transact Time
moex_asts_orderlistincremental_simba_v1_13.transact_time.parse = TvbRange.le_uint64

-- Dissect: Transact Time
moex_asts_orderlistincremental_simba_v1_13.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.transact_time.size
  local range = buffer(offset, length)
  local value = moex_asts_orderlistincremental_simba_v1_13.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_moex_asts_orderlistincremental_simba_v1_13.fields.transact_time
  if moex_asts_orderlistincremental_simba_v1_13.timestamp_format == 3 then field = omi_moex_asts_orderlistincremental_simba_v1_13.fields.transact_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Transact Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Version: Message schema version

moex_asts_orderlistincremental_simba_v1_13.version = {}

-- Size: Version
moex_asts_orderlistincremental_simba_v1_13.version.size = 2

-- Parse: Version
moex_asts_orderlistincremental_simba_v1_13.version.parse = TvbRange.le_uint

-- Display: Version
moex_asts_orderlistincremental_simba_v1_13.version.display = function(value)
  if value == 1 then
    return "Version: 1"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
moex_asts_orderlistincremental_simba_v1_13.version.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderlistincremental_simba_v1_13.version.size
  local range = buffer(offset, length)
  local value = moex_asts_orderlistincremental_simba_v1_13.version.parse(range)
  local display = moex_asts_orderlistincremental_simba_v1_13.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Moex Asts OrderListIncremental Simba 1.13
-----------------------------------------------------------------------

-- ***********************************************************************
-- Md Flags: MDFlagSet bit set

moex_asts_orderlistincremental_simba_v1_13.md_flags = {}

-- Size: Md Flags
moex_asts_orderlistincremental_simba_v1_13.md_flags.size = 4

-- Parse: Md Flags
moex_asts_orderlistincremental_simba_v1_13.md_flags.parse = TvbRange.le_uint

-- Display: Md Flags
moex_asts_orderlistincremental_simba_v1_13.md_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Order flag set?
  if bit.band(value, 0x00000001) ~= 0 then
    flags[#flags + 1] = "Order"
  end
  -- Is Quote flag set?
  if bit.band(value, 0x00000002) ~= 0 then
    flags[#flags + 1] = "Quote"
  end
  -- Is Market In Auction flag set?
  if bit.band(value, 0x00000004) ~= 0 then
    flags[#flags + 1] = "Market In Auction"
  end
  -- Is Md Last Fragment flag set?
  if bit.band(value, 0x00000008) ~= 0 then
    flags[#flags + 1] = "Md Last Fragment"
  end
  -- Is Negotiated flag set?
  if bit.band(value, 0x00000010) ~= 0 then
    flags[#flags + 1] = "Negotiated"
  end
  -- Is Confirmed flag set?
  if bit.band(value, 0x00000020) ~= 0 then
    flags[#flags + 1] = "Confirmed"
  end
  -- Is Dark Pool flag set?
  if bit.band(value, 0x00000040) ~= 0 then
    flags[#flags + 1] = "Dark Pool"
  end
  -- Is Auction Result flag set?
  if bit.band(value, 0x00000080) ~= 0 then
    flags[#flags + 1] = "Auction Result"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Md Flags
moex_asts_orderlistincremental_simba_v1_13.md_flags.bits = function(range, value, packet, parent)

  -- Order: 1 Bit
  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.order, range, value)

  -- Quote: 1 Bit
  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.quote, range, value)

  -- Market In Auction: 1 Bit
  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.market_in_auction, range, value)

  -- Md Last Fragment: 1 Bit
  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.md_last_fragment, range, value)

  -- Negotiated: 1 Bit
  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.negotiated, range, value)

  -- Confirmed: 1 Bit
  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.confirmed, range, value)

  -- Dark Pool: 1 Bit
  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.dark_pool, range, value)

  -- Auction Result: 1 Bit
  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.auction_result, range, value)

  -- Reserved 9 To 32: 24 Bit
  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.reserved_9_to_32, range, value)
end

-- Dissect: Md Flags
moex_asts_orderlistincremental_simba_v1_13.md_flags.dissect = function(buffer, offset, packet, parent)
  local size = moex_asts_orderlistincremental_simba_v1_13.md_flags.size
  local range = buffer(offset, size)
  local value = moex_asts_orderlistincremental_simba_v1_13.md_flags.parse(range)
  local display = moex_asts_orderlistincremental_simba_v1_13.md_flags.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.md_flags, range, display)

  if show.structs then
    moex_asts_orderlistincremental_simba_v1_13.md_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Trade Message

moex_asts_orderlistincremental_simba_v1_13.trade_message = {}

-- Size: Trade Message
moex_asts_orderlistincremental_simba_v1_13.trade_message.size =
  moex_asts_orderlistincremental_simba_v1_13.last_px.size + 
  moex_asts_orderlistincremental_simba_v1_13.last_qty.size + 
  moex_asts_orderlistincremental_simba_v1_13.trade_id.size + 
  moex_asts_orderlistincremental_simba_v1_13.md_flags.size + 
  moex_asts_orderlistincremental_simba_v1_13.rpt_seq_optional.size + 
  moex_asts_orderlistincremental_simba_v1_13.md_update_action.size + 
  moex_asts_orderlistincremental_simba_v1_13.board.size + 
  moex_asts_orderlistincremental_simba_v1_13.symbol.size

-- Display: Trade Message
moex_asts_orderlistincremental_simba_v1_13.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
moex_asts_orderlistincremental_simba_v1_13.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Px: Decimal9NULL
  index, last_px = moex_asts_orderlistincremental_simba_v1_13.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: Int64NULL
  index, last_qty = moex_asts_orderlistincremental_simba_v1_13.last_qty.dissect(buffer, index, packet, parent)

  -- Trade Id: uInt64NULL
  index, trade_id = moex_asts_orderlistincremental_simba_v1_13.trade_id.dissect(buffer, index, packet, parent)

  -- Md Flags: Struct of 9 fields
  index, md_flags = moex_asts_orderlistincremental_simba_v1_13.md_flags.dissect(buffer, index, packet, parent)

  -- Rpt Seq Optional: uInt32NULL
  index, rpt_seq_optional = moex_asts_orderlistincremental_simba_v1_13.rpt_seq_optional.dissect(buffer, index, packet, parent)

  -- Md Update Action: MDUpdateAction
  index, md_update_action = moex_asts_orderlistincremental_simba_v1_13.md_update_action.dissect(buffer, index, packet, parent)

  -- Board: BoardID
  index, board = moex_asts_orderlistincremental_simba_v1_13.board.dissect(buffer, index, packet, parent)

  -- Symbol: SecurityID
  index, symbol = moex_asts_orderlistincremental_simba_v1_13.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
moex_asts_orderlistincremental_simba_v1_13.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.trade_message, buffer(offset, 0))
    local index = moex_asts_orderlistincremental_simba_v1_13.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderlistincremental_simba_v1_13.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderlistincremental_simba_v1_13.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Execution Message

moex_asts_orderlistincremental_simba_v1_13.order_execution_message = {}

-- Size: Order Execution Message
moex_asts_orderlistincremental_simba_v1_13.order_execution_message.size =
  moex_asts_orderlistincremental_simba_v1_13.md_entry_id.size + 
  moex_asts_orderlistincremental_simba_v1_13.md_entry_px.size + 
  moex_asts_orderlistincremental_simba_v1_13.md_entry_size.size + 
  moex_asts_orderlistincremental_simba_v1_13.last_px.size + 
  moex_asts_orderlistincremental_simba_v1_13.last_qty.size + 
  moex_asts_orderlistincremental_simba_v1_13.trade_id.size + 
  moex_asts_orderlistincremental_simba_v1_13.md_flags.size + 
  moex_asts_orderlistincremental_simba_v1_13.rpt_seq_optional.size + 
  moex_asts_orderlistincremental_simba_v1_13.md_update_action.size + 
  moex_asts_orderlistincremental_simba_v1_13.md_entry_type.size + 
  moex_asts_orderlistincremental_simba_v1_13.board.size + 
  moex_asts_orderlistincremental_simba_v1_13.symbol.size

-- Display: Order Execution Message
moex_asts_orderlistincremental_simba_v1_13.order_execution_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Execution Message
moex_asts_orderlistincremental_simba_v1_13.order_execution_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Entry Id: Int64NULL
  index, md_entry_id = moex_asts_orderlistincremental_simba_v1_13.md_entry_id.dissect(buffer, index, packet, parent)

  -- Md Entry Px: Decimal9NULL
  index, md_entry_px = moex_asts_orderlistincremental_simba_v1_13.md_entry_px.dissect(buffer, index, packet, parent)

  -- Md Entry Size: Int64NULL
  index, md_entry_size = moex_asts_orderlistincremental_simba_v1_13.md_entry_size.dissect(buffer, index, packet, parent)

  -- Last Px: Decimal9NULL
  index, last_px = moex_asts_orderlistincremental_simba_v1_13.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: Int64NULL
  index, last_qty = moex_asts_orderlistincremental_simba_v1_13.last_qty.dissect(buffer, index, packet, parent)

  -- Trade Id: uInt64NULL
  index, trade_id = moex_asts_orderlistincremental_simba_v1_13.trade_id.dissect(buffer, index, packet, parent)

  -- Md Flags: Struct of 9 fields
  index, md_flags = moex_asts_orderlistincremental_simba_v1_13.md_flags.dissect(buffer, index, packet, parent)

  -- Rpt Seq Optional: uInt32NULL
  index, rpt_seq_optional = moex_asts_orderlistincremental_simba_v1_13.rpt_seq_optional.dissect(buffer, index, packet, parent)

  -- Md Update Action: MDUpdateAction
  index, md_update_action = moex_asts_orderlistincremental_simba_v1_13.md_update_action.dissect(buffer, index, packet, parent)

  -- Md Entry Type: MDEntryType
  index, md_entry_type = moex_asts_orderlistincremental_simba_v1_13.md_entry_type.dissect(buffer, index, packet, parent)

  -- Board: BoardID
  index, board = moex_asts_orderlistincremental_simba_v1_13.board.dissect(buffer, index, packet, parent)

  -- Symbol: SecurityID
  index, symbol = moex_asts_orderlistincremental_simba_v1_13.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Execution Message
moex_asts_orderlistincremental_simba_v1_13.order_execution_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.order_execution_message, buffer(offset, 0))
    local index = moex_asts_orderlistincremental_simba_v1_13.order_execution_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderlistincremental_simba_v1_13.order_execution_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderlistincremental_simba_v1_13.order_execution_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Update Message

moex_asts_orderlistincremental_simba_v1_13.order_update_message = {}

-- Size: Order Update Message
moex_asts_orderlistincremental_simba_v1_13.order_update_message.size =
  moex_asts_orderlistincremental_simba_v1_13.md_entry_id.size + 
  moex_asts_orderlistincremental_simba_v1_13.md_entry_px.size + 
  moex_asts_orderlistincremental_simba_v1_13.md_entry_size.size + 
  moex_asts_orderlistincremental_simba_v1_13.md_flags.size + 
  moex_asts_orderlistincremental_simba_v1_13.rpt_seq_optional.size + 
  moex_asts_orderlistincremental_simba_v1_13.md_update_action.size + 
  moex_asts_orderlistincremental_simba_v1_13.md_entry_type.size + 
  moex_asts_orderlistincremental_simba_v1_13.board.size + 
  moex_asts_orderlistincremental_simba_v1_13.symbol.size

-- Display: Order Update Message
moex_asts_orderlistincremental_simba_v1_13.order_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Update Message
moex_asts_orderlistincremental_simba_v1_13.order_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Entry Id: Int64NULL
  index, md_entry_id = moex_asts_orderlistincremental_simba_v1_13.md_entry_id.dissect(buffer, index, packet, parent)

  -- Md Entry Px: Decimal9NULL
  index, md_entry_px = moex_asts_orderlistincremental_simba_v1_13.md_entry_px.dissect(buffer, index, packet, parent)

  -- Md Entry Size: Int64NULL
  index, md_entry_size = moex_asts_orderlistincremental_simba_v1_13.md_entry_size.dissect(buffer, index, packet, parent)

  -- Md Flags: Struct of 9 fields
  index, md_flags = moex_asts_orderlistincremental_simba_v1_13.md_flags.dissect(buffer, index, packet, parent)

  -- Rpt Seq Optional: uInt32NULL
  index, rpt_seq_optional = moex_asts_orderlistincremental_simba_v1_13.rpt_seq_optional.dissect(buffer, index, packet, parent)

  -- Md Update Action: MDUpdateAction
  index, md_update_action = moex_asts_orderlistincremental_simba_v1_13.md_update_action.dissect(buffer, index, packet, parent)

  -- Md Entry Type: MDEntryType
  index, md_entry_type = moex_asts_orderlistincremental_simba_v1_13.md_entry_type.dissect(buffer, index, packet, parent)

  -- Board: BoardID
  index, board = moex_asts_orderlistincremental_simba_v1_13.board.dissect(buffer, index, packet, parent)

  -- Symbol: SecurityID
  index, symbol = moex_asts_orderlistincremental_simba_v1_13.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Update Message
moex_asts_orderlistincremental_simba_v1_13.order_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.order_update_message, buffer(offset, 0))
    local index = moex_asts_orderlistincremental_simba_v1_13.order_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderlistincremental_simba_v1_13.order_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderlistincremental_simba_v1_13.order_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Empty Book Message

moex_asts_orderlistincremental_simba_v1_13.empty_book_message = {}

-- Display: Empty Book Message
moex_asts_orderlistincremental_simba_v1_13.empty_book_message.display = function(packet, parent, length)
  return "Empty Book Message"
end


-- Dissect: Empty Book Message
moex_asts_orderlistincremental_simba_v1_13.empty_book_message.dissect = function(buffer, offset, packet, parent)
  local display = moex_asts_orderlistincremental_simba_v1_13.empty_book_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Best Prices Message No M D Entries Group: NoMDEntries

moex_asts_orderlistincremental_simba_v1_13.best_prices_message_no_m_d_entries_group = {}

-- Size: Best Prices Message No M D Entries Group
moex_asts_orderlistincremental_simba_v1_13.best_prices_message_no_m_d_entries_group.size =
  moex_asts_orderlistincremental_simba_v1_13.mkt_bid_px.size + 
  moex_asts_orderlistincremental_simba_v1_13.mkt_offer_px.size + 
  moex_asts_orderlistincremental_simba_v1_13.mkt_bid_size.size + 
  moex_asts_orderlistincremental_simba_v1_13.mkt_offer_size.size + 
  moex_asts_orderlistincremental_simba_v1_13.board.size + 
  moex_asts_orderlistincremental_simba_v1_13.symbol.size

-- Display: Best Prices Message No M D Entries Group
moex_asts_orderlistincremental_simba_v1_13.best_prices_message_no_m_d_entries_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Prices Message No M D Entries Group
moex_asts_orderlistincremental_simba_v1_13.best_prices_message_no_m_d_entries_group.fields = function(buffer, offset, packet, parent, best_prices_message_no_m_d_entries_group_index)
  local index = offset

  -- Implicit Best Prices Message No M D Entries Group Index
  if best_prices_message_no_m_d_entries_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.best_prices_message_no_m_d_entries_group_index, best_prices_message_no_m_d_entries_group_index)
    tree.set_generated(iteration)
  end

  -- Mkt Bid Px: Decimal9NULL
  index, mkt_bid_px = moex_asts_orderlistincremental_simba_v1_13.mkt_bid_px.dissect(buffer, index, packet, parent)

  -- Mkt Offer Px: Decimal9NULL
  index, mkt_offer_px = moex_asts_orderlistincremental_simba_v1_13.mkt_offer_px.dissect(buffer, index, packet, parent)

  -- Mkt Bid Size: Int64NULL
  index, mkt_bid_size = moex_asts_orderlistincremental_simba_v1_13.mkt_bid_size.dissect(buffer, index, packet, parent)

  -- Mkt Offer Size: Int64NULL
  index, mkt_offer_size = moex_asts_orderlistincremental_simba_v1_13.mkt_offer_size.dissect(buffer, index, packet, parent)

  -- Board: BoardID
  index, board = moex_asts_orderlistincremental_simba_v1_13.board.dissect(buffer, index, packet, parent)

  -- Symbol: SecurityID
  index, symbol = moex_asts_orderlistincremental_simba_v1_13.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Prices Message No M D Entries Group
moex_asts_orderlistincremental_simba_v1_13.best_prices_message_no_m_d_entries_group.dissect = function(buffer, offset, packet, parent, best_prices_message_no_m_d_entries_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.best_prices_message_no_m_d_entries_group, buffer(offset, 0))
    local index = moex_asts_orderlistincremental_simba_v1_13.best_prices_message_no_m_d_entries_group.fields(buffer, offset, packet, parent, best_prices_message_no_m_d_entries_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderlistincremental_simba_v1_13.best_prices_message_no_m_d_entries_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderlistincremental_simba_v1_13.best_prices_message_no_m_d_entries_group.fields(buffer, offset, packet, parent, best_prices_message_no_m_d_entries_group_index)
  end
end

-- ***********************************************************************
-- Group Size

moex_asts_orderlistincremental_simba_v1_13.group_size = {}

-- Size: Group Size
moex_asts_orderlistincremental_simba_v1_13.group_size.size =
  moex_asts_orderlistincremental_simba_v1_13.block_length.size + 
  moex_asts_orderlistincremental_simba_v1_13.num_in_group.size

-- Display: Group Size
moex_asts_orderlistincremental_simba_v1_13.group_size.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Group Size
moex_asts_orderlistincremental_simba_v1_13.group_size.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = moex_asts_orderlistincremental_simba_v1_13.block_length.dissect(buffer, index, packet, parent)

  -- Num In Group: uint8
  index, num_in_group = moex_asts_orderlistincremental_simba_v1_13.num_in_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Group Size
moex_asts_orderlistincremental_simba_v1_13.group_size.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.group_size, buffer(offset, 0))
    local index = moex_asts_orderlistincremental_simba_v1_13.group_size.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderlistincremental_simba_v1_13.group_size.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderlistincremental_simba_v1_13.group_size.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Prices Message No M D Entries Groups: NoMDEntries Block

moex_asts_orderlistincremental_simba_v1_13.best_prices_message_no_m_d_entries_groups = {}

-- Calculate size of: Best Prices Message No M D Entries Groups
moex_asts_orderlistincremental_simba_v1_13.best_prices_message_no_m_d_entries_groups.size = function(buffer, offset)
  local index = 0

  index = index + moex_asts_orderlistincremental_simba_v1_13.group_size.size

  -- Calculate field size from count
  local best_prices_message_no_m_d_entries_group_count = buffer(offset + index - 1, 1):uint()
  index = index + best_prices_message_no_m_d_entries_group_count * 48

  return index
end

-- Display: Best Prices Message No M D Entries Groups
moex_asts_orderlistincremental_simba_v1_13.best_prices_message_no_m_d_entries_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Prices Message No M D Entries Groups
moex_asts_orderlistincremental_simba_v1_13.best_prices_message_no_m_d_entries_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = moex_asts_orderlistincremental_simba_v1_13.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Best Prices Message No M D Entries Group
  for best_prices_message_no_m_d_entries_group_index = 1, num_in_group do
    index, best_prices_message_no_m_d_entries_group = moex_asts_orderlistincremental_simba_v1_13.best_prices_message_no_m_d_entries_group.dissect(buffer, index, packet, parent, best_prices_message_no_m_d_entries_group_index)
  end

  return index
end

-- Dissect: Best Prices Message No M D Entries Groups
moex_asts_orderlistincremental_simba_v1_13.best_prices_message_no_m_d_entries_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.best_prices_message_no_m_d_entries_groups, buffer(offset, 0))
    local index = moex_asts_orderlistincremental_simba_v1_13.best_prices_message_no_m_d_entries_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderlistincremental_simba_v1_13.best_prices_message_no_m_d_entries_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderlistincremental_simba_v1_13.best_prices_message_no_m_d_entries_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Prices Message

moex_asts_orderlistincremental_simba_v1_13.best_prices_message = {}

-- Calculate size of: Best Prices Message
moex_asts_orderlistincremental_simba_v1_13.best_prices_message.size = function(buffer, offset)
  local index = 0

  index = index + moex_asts_orderlistincremental_simba_v1_13.best_prices_message_no_m_d_entries_groups.size(buffer, offset + index)

  return index
end

-- Display: Best Prices Message
moex_asts_orderlistincremental_simba_v1_13.best_prices_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Prices Message
moex_asts_orderlistincremental_simba_v1_13.best_prices_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Best Prices Message No M D Entries Groups: Struct of 2 fields
  index, best_prices_message_no_m_d_entries_groups = moex_asts_orderlistincremental_simba_v1_13.best_prices_message_no_m_d_entries_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Prices Message
moex_asts_orderlistincremental_simba_v1_13.best_prices_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.best_prices_message, buffer(offset, 0))
    local index = moex_asts_orderlistincremental_simba_v1_13.best_prices_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderlistincremental_simba_v1_13.best_prices_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderlistincremental_simba_v1_13.best_prices_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Heartbeat Message

moex_asts_orderlistincremental_simba_v1_13.heartbeat_message = {}

-- Display: Heartbeat Message
moex_asts_orderlistincremental_simba_v1_13.heartbeat_message.display = function(packet, parent, length)
  return "Heartbeat Message"
end


-- Dissect: Heartbeat Message
moex_asts_orderlistincremental_simba_v1_13.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  local display = moex_asts_orderlistincremental_simba_v1_13.heartbeat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Payload: Branch

moex_asts_orderlistincremental_simba_v1_13.payload = {}

-- Dispatch: Payload
moex_asts_orderlistincremental_simba_v1_13.payload.dispatch = {
  [1] = moex_asts_orderlistincremental_simba_v1_13.heartbeat_message.dissect,
  [3] = moex_asts_orderlistincremental_simba_v1_13.best_prices_message.dissect,
  [4] = moex_asts_orderlistincremental_simba_v1_13.empty_book_message.dissect,
  [5] = moex_asts_orderlistincremental_simba_v1_13.order_update_message.dissect,
  [6] = moex_asts_orderlistincremental_simba_v1_13.order_execution_message.dissect,
  [16] = moex_asts_orderlistincremental_simba_v1_13.trade_message.dissect,
}

-- Dissect: Payload
moex_asts_orderlistincremental_simba_v1_13.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = moex_asts_orderlistincremental_simba_v1_13.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sbe Header: Root block length, message template id, message schema id and schema version

moex_asts_orderlistincremental_simba_v1_13.sbe_header = {}

-- Size: Sbe Header
moex_asts_orderlistincremental_simba_v1_13.sbe_header.size =
  moex_asts_orderlistincremental_simba_v1_13.block_length.size + 
  moex_asts_orderlistincremental_simba_v1_13.template_id.size + 
  moex_asts_orderlistincremental_simba_v1_13.schema_id.size + 
  moex_asts_orderlistincremental_simba_v1_13.version.size

-- Display: Sbe Header
moex_asts_orderlistincremental_simba_v1_13.sbe_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Header
moex_asts_orderlistincremental_simba_v1_13.sbe_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = moex_asts_orderlistincremental_simba_v1_13.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: 2 Byte Unsigned Fixed Width Integer Enum with 15 values
  index, template_id = moex_asts_orderlistincremental_simba_v1_13.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: 2 Byte Unsigned Fixed Width Integer Static
  index, schema_id = moex_asts_orderlistincremental_simba_v1_13.schema_id.dissect(buffer, index, packet, parent)

  -- Version: 2 Byte Unsigned Fixed Width Integer Static
  index, version = moex_asts_orderlistincremental_simba_v1_13.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sbe Header
moex_asts_orderlistincremental_simba_v1_13.sbe_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.sbe_header, buffer(offset, 0))
    local index = moex_asts_orderlistincremental_simba_v1_13.sbe_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderlistincremental_simba_v1_13.sbe_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderlistincremental_simba_v1_13.sbe_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Moex Asts Simba Market Data Message

moex_asts_orderlistincremental_simba_v1_13.message = {}

-- Calculate size of: Message
moex_asts_orderlistincremental_simba_v1_13.message.size = function(buffer, offset)
  local index = 0

  index = index + moex_asts_orderlistincremental_simba_v1_13.sbe_header.size

  -- Calculate runtime size of Payload field
  local payload_offset = offset + index
  local payload_type = buffer(payload_offset - 6, 2):le_uint()
  index = index + moex_asts_orderlistincremental_simba_v1_13.payload.size(buffer, payload_offset, payload_type)

  return index
end

-- Display: Message
moex_asts_orderlistincremental_simba_v1_13.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
moex_asts_orderlistincremental_simba_v1_13.message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sbe Header: Struct of 4 fields
  index, sbe_header = moex_asts_orderlistincremental_simba_v1_13.sbe_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Payload: Runtime Type with 6 branches
  index = moex_asts_orderlistincremental_simba_v1_13.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Message
moex_asts_orderlistincremental_simba_v1_13.message.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.message, buffer(offset, 0))
    local index = moex_asts_orderlistincremental_simba_v1_13.message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderlistincremental_simba_v1_13.message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderlistincremental_simba_v1_13.message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Packet Header: MarketDataDummyMessage

moex_asts_orderlistincremental_simba_v1_13.incremental_packet_header = {}

-- Size: Incremental Packet Header
moex_asts_orderlistincremental_simba_v1_13.incremental_packet_header.size =
  moex_asts_orderlistincremental_simba_v1_13.transact_time.size + 
  moex_asts_orderlistincremental_simba_v1_13.exchange_trading_session_id.size

-- Display: Incremental Packet Header
moex_asts_orderlistincremental_simba_v1_13.incremental_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Packet Header
moex_asts_orderlistincremental_simba_v1_13.incremental_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, transact_time = moex_asts_orderlistincremental_simba_v1_13.transact_time.dissect(buffer, index, packet, parent)

  -- Exchange Trading Session Id: 4 Byte Unsigned Fixed Width Integer Nullable
  index, exchange_trading_session_id = moex_asts_orderlistincremental_simba_v1_13.exchange_trading_session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Incremental Packet Header
moex_asts_orderlistincremental_simba_v1_13.incremental_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.incremental_packet_header, buffer(offset, 0))
    local index = moex_asts_orderlistincremental_simba_v1_13.incremental_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderlistincremental_simba_v1_13.incremental_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderlistincremental_simba_v1_13.incremental_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Msg Flags: MsgFlagsSet bit set

moex_asts_orderlistincremental_simba_v1_13.msg_flags = {}

-- Size: Msg Flags
moex_asts_orderlistincremental_simba_v1_13.msg_flags.size = 2

-- Parse: Msg Flags
moex_asts_orderlistincremental_simba_v1_13.msg_flags.parse = TvbRange.le_uint

-- Display: Msg Flags
moex_asts_orderlistincremental_simba_v1_13.msg_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Last Fragment flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Last Fragment"
  end
  -- Is Start Of Snapshot flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Start Of Snapshot"
  end
  -- Is End Of Snapshot flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "End Of Snapshot"
  end
  -- Is Incremental Packet flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Incremental Packet"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Msg Flags
moex_asts_orderlistincremental_simba_v1_13.msg_flags.bits = function(range, value, packet, parent)

  -- Last Fragment: 1 Bit Enum with 2 values
  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.last_fragment, range, value)

  -- Start Of Snapshot: 1 Bit
  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.start_of_snapshot, range, value)

  -- End Of Snapshot: 1 Bit
  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.end_of_snapshot, range, value)

  -- Incremental Packet: 1 Bit Enum with 2 values
  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.incremental_packet, range, value)

  -- Reserved 5 To 16: 12 Bit
  tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.reserved_5_to_16, range, value)
end

-- Dissect: Msg Flags
moex_asts_orderlistincremental_simba_v1_13.msg_flags.dissect = function(buffer, offset, packet, parent)
  local size = moex_asts_orderlistincremental_simba_v1_13.msg_flags.size
  local range = buffer(offset, size)
  local value = moex_asts_orderlistincremental_simba_v1_13.msg_flags.parse(range)
  local display = moex_asts_orderlistincremental_simba_v1_13.msg_flags.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.msg_flags, range, display)

  if show.structs then
    moex_asts_orderlistincremental_simba_v1_13.msg_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Market Data Packet Header: MarketDataDummyMessage

moex_asts_orderlistincremental_simba_v1_13.market_data_packet_header = {}

-- Size: Market Data Packet Header
moex_asts_orderlistincremental_simba_v1_13.market_data_packet_header.size =
  moex_asts_orderlistincremental_simba_v1_13.msg_seq_num.size + 
  moex_asts_orderlistincremental_simba_v1_13.msg_size.size + 
  moex_asts_orderlistincremental_simba_v1_13.msg_flags.size + 
  moex_asts_orderlistincremental_simba_v1_13.sending_time.size

-- Display: Market Data Packet Header
moex_asts_orderlistincremental_simba_v1_13.market_data_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Packet Header
moex_asts_orderlistincremental_simba_v1_13.market_data_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: uint32
  index, msg_seq_num = moex_asts_orderlistincremental_simba_v1_13.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Msg Size: uint16
  index, msg_size = moex_asts_orderlistincremental_simba_v1_13.msg_size.dissect(buffer, index, packet, parent)

  -- Msg Flags: Struct of 5 fields
  index, msg_flags = moex_asts_orderlistincremental_simba_v1_13.msg_flags.dissect(buffer, index, packet, parent)

  -- Sending Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, sending_time = moex_asts_orderlistincremental_simba_v1_13.sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Packet Header
moex_asts_orderlistincremental_simba_v1_13.market_data_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13.fields.market_data_packet_header, buffer(offset, 0))
    local index = moex_asts_orderlistincremental_simba_v1_13.market_data_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderlistincremental_simba_v1_13.market_data_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderlistincremental_simba_v1_13.market_data_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Udp Packet: Moex Asts Simba Incremental Packet

moex_asts_orderlistincremental_simba_v1_13.udp_packet = {}

-- Verify required size of Udp packet
moex_asts_orderlistincremental_simba_v1_13.udp_packet.requiredsize = function(buffer)
  return buffer:len() >= moex_asts_orderlistincremental_simba_v1_13.market_data_packet_header.size + moex_asts_orderlistincremental_simba_v1_13.incremental_packet_header.size + moex_asts_orderlistincremental_simba_v1_13.sbe_header.size
end

-- Dissect Udp Packet
moex_asts_orderlistincremental_simba_v1_13.udp_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Market Data Packet Header: Struct of 4 fields
  index, market_data_packet_header = moex_asts_orderlistincremental_simba_v1_13.market_data_packet_header.dissect(buffer, index, packet, parent)

  -- Incremental Packet Header: Struct of 2 fields
  index, incremental_packet_header = moex_asts_orderlistincremental_simba_v1_13.incremental_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, message = moex_asts_orderlistincremental_simba_v1_13.message.dissect(buffer, index, packet, parent)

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
function omi_moex_asts_orderlistincremental_simba_v1_13.init()
end

-- Dissector for Moex Asts OrderListIncremental Simba 1.13
function omi_moex_asts_orderlistincremental_simba_v1_13.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_moex_asts_orderlistincremental_simba_v1_13.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_moex_asts_orderlistincremental_simba_v1_13, buffer(), omi_moex_asts_orderlistincremental_simba_v1_13.description, "("..buffer:len().." Bytes)")
  return moex_asts_orderlistincremental_simba_v1_13.udp_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Udp Packet: would its message dispatch accept this frame?
moex_asts_orderlistincremental_simba_v1_13.udp_packet.fingerprint = function(buffer)
  if buffer:len() < 32 then
    return false
  end

  local template_id = buffer(30, 2):le_uint()

  -- Heartbeat Message
  if template_id == 1 then
    return true
  end

  -- Best Prices Message
  if template_id == 3 then
    return true
  end

  -- Empty Book Message
  if template_id == 4 then
    return true
  end

  -- Order Update Message
  if template_id == 5 then
    return true
  end

  -- Order Execution Message
  if template_id == 6 then
    return true
  end

  -- Trade Message
  if template_id == 16 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Schema Id Field
moex_asts_orderlistincremental_simba_v1_13.schema_id.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 32 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(32, 2):le_uint()

  if value == 19780 then
    return true
  end

  return false
end

-- Verify Version Field
moex_asts_orderlistincremental_simba_v1_13.version.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 34 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(34, 2):le_uint()

  if value == 1 then
    return true
  end

  return false
end

-- Dissector Heuristic for Moex Asts OrderListIncremental Simba 1.13 (Udp)
local function omi_moex_asts_orderlistincremental_simba_v1_13_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not moex_asts_orderlistincremental_simba_v1_13.udp_packet.requiredsize(buffer) then return false end

  -- Verify Schema Id
  if not moex_asts_orderlistincremental_simba_v1_13.schema_id.verify(buffer) then return false end

  -- Verify Version
  if not moex_asts_orderlistincremental_simba_v1_13.version.verify(buffer) then return false end

  -- Verify the frame matches this udp udp packet message dispatch
  if not moex_asts_orderlistincremental_simba_v1_13.udp_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_moex_asts_orderlistincremental_simba_v1_13
  omi_moex_asts_orderlistincremental_simba_v1_13.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Moex Asts OrderListIncremental Simba 1.13
omi_moex_asts_orderlistincremental_simba_v1_13:register_heuristic("udp", omi_moex_asts_orderlistincremental_simba_v1_13_udp_heuristic)

-- Register Moex Asts OrderListIncremental Simba 1.13 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_moex_asts_orderlistincremental_simba_v1_13)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Moscow Exchange
--   Version: 1.13
--   Date: Tuesday, February 28, 2023
--   Specification: sbe_asts_marketdata_user_guide_eng_v_1.13.pdf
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
