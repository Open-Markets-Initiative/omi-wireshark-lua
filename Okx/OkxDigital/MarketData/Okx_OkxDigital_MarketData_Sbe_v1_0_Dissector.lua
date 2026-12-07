-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Okx OkxDigital MarketData Sbe 1.0 Protocol
local omi_okx_okxdigital_marketdata_sbe_v1_0 = Proto("Omi.Okx.OkxDigital.MarketData.Sbe.v1.0", "Okx OkxDigital MarketData Sbe 1.0")

-- Protocol table
local okx_okxdigital_marketdata_sbe_v1_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Okx OkxDigital MarketData Sbe 1.0 Fields
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.ask_ord_count = ProtoField.new("Ask Ord Count", "okx.okxdigital.marketdata.sbe.v1.0.askordcount", ftypes.INT32, nil, nil, nil, "askOrdCount")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.ask_px_mantissa = ProtoField.new("Ask Px Mantissa", "okx.okxdigital.marketdata.sbe.v1.0.askpxmantissa", ftypes.INT64, nil, nil, nil, "askPxMantissa")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.ask_sz_mantissa = ProtoField.new("Ask Sz Mantissa", "okx.okxdigital.marketdata.sbe.v1.0.askszmantissa", ftypes.INT64, nil, nil, nil, "askSzMantissa")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.bid_ord_count = ProtoField.new("Bid Ord Count", "okx.okxdigital.marketdata.sbe.v1.0.bidordcount", ftypes.INT32, nil, nil, nil, "bidOrdCount")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.bid_px_mantissa = ProtoField.new("Bid Px Mantissa", "okx.okxdigital.marketdata.sbe.v1.0.bidpxmantissa", ftypes.INT64, nil, nil, nil, "bidPxMantissa")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.bid_sz_mantissa = ProtoField.new("Bid Sz Mantissa", "okx.okxdigital.marketdata.sbe.v1.0.bidszmantissa", ftypes.INT64, nil, nil, nil, "bidSzMantissa")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.block_length = ProtoField.new("Block Length", "okx.okxdigital.marketdata.sbe.v1.0.blocklength", ftypes.UINT16, nil, nil, nil, "blockLength")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_channel_event_message_asks_group = ProtoField.new("Books L 2 Tbt Channel Event Message Asks Group", "okx.okxdigital.marketdata.sbe.v1.0.booksl2tbtchanneleventmessageasksgroup", ftypes.STRING, nil, nil, nil, "asks")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_channel_event_message_asks_groups = ProtoField.new("Books L 2 Tbt Channel Event Message Asks Groups", "okx.okxdigital.marketdata.sbe.v1.0.booksl2tbtchanneleventmessageasksgroups", ftypes.STRING, nil, nil, nil, "asks Block")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_channel_event_message_bids_group = ProtoField.new("Books L 2 Tbt Channel Event Message Bids Group", "okx.okxdigital.marketdata.sbe.v1.0.booksl2tbtchanneleventmessagebidsgroup", ftypes.STRING, nil, nil, nil, "bids")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_channel_event_message_bids_groups = ProtoField.new("Books L 2 Tbt Channel Event Message Bids Groups", "okx.okxdigital.marketdata.sbe.v1.0.booksl2tbtchanneleventmessagebidsgroups", ftypes.STRING, nil, nil, nil, "bids Block")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_elp_channel_event_message_asks_group = ProtoField.new("Books L 2 Tbt Elp Channel Event Message Asks Group", "okx.okxdigital.marketdata.sbe.v1.0.booksl2tbtelpchanneleventmessageasksgroup", ftypes.STRING, nil, nil, nil, "asks")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_elp_channel_event_message_asks_groups = ProtoField.new("Books L 2 Tbt Elp Channel Event Message Asks Groups", "okx.okxdigital.marketdata.sbe.v1.0.booksl2tbtelpchanneleventmessageasksgroups", ftypes.STRING, nil, nil, nil, "asks Block")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_elp_channel_event_message_bids_group = ProtoField.new("Books L 2 Tbt Elp Channel Event Message Bids Group", "okx.okxdigital.marketdata.sbe.v1.0.booksl2tbtelpchanneleventmessagebidsgroup", ftypes.STRING, nil, nil, nil, "bids")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_elp_channel_event_message_bids_groups = ProtoField.new("Books L 2 Tbt Elp Channel Event Message Bids Groups", "okx.okxdigital.marketdata.sbe.v1.0.booksl2tbtelpchanneleventmessagebidsgroups", ftypes.STRING, nil, nil, nil, "bids Block")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.count = ProtoField.new("Count", "okx.okxdigital.marketdata.sbe.v1.0.count", ftypes.INT16)
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.group_size_16_encoding = ProtoField.new("Group Size 16 Encoding", "okx.okxdigital.marketdata.sbe.v1.0.groupsize16encoding", ftypes.STRING, nil, nil, nil, "groupSize16Encoding")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.inst_id_code = ProtoField.new("Inst Id Code", "okx.okxdigital.marketdata.sbe.v1.0.instidcode", ftypes.INT64, nil, nil, nil, "instIdCode")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.num_in_group = ProtoField.new("Num In Group", "okx.okxdigital.marketdata.sbe.v1.0.numingroup", ftypes.UINT16, nil, nil, nil, "numInGroup")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.ord_count = ProtoField.new("Ord Count", "okx.okxdigital.marketdata.sbe.v1.0.ordcount", ftypes.INT32, nil, nil, nil, "Number of orders at the price level")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.out_time_utc = ProtoField.new("Out Time", "okx.okxdigital.marketdata.sbe.v1.0.outtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "outTime")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.out_time = ProtoField.new("Out Time", "okx.okxdigital.marketdata.sbe.v1.0.outtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "outTime")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.prev_seq_id = ProtoField.new("Prev Seq Id", "okx.okxdigital.marketdata.sbe.v1.0.prevseqid", ftypes.INT64, nil, nil, nil, "prevSeqId")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.px_exponent = ProtoField.new("Px Exponent", "okx.okxdigital.marketdata.sbe.v1.0.pxexponent", ftypes.INT8, nil, nil, nil, "pxExponent")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.px_mantissa = ProtoField.new("Px Mantissa", "okx.okxdigital.marketdata.sbe.v1.0.pxmantissa", ftypes.INT64, nil, nil, nil, "pxMantissa")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.schema_id = ProtoField.new("Schema Id", "okx.okxdigital.marketdata.sbe.v1.0.schemaid", ftypes.UINT16, nil, nil, nil, "Identifier of the schema the message belongs to")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.seq_id = ProtoField.new("Seq Id", "okx.okxdigital.marketdata.sbe.v1.0.seqid", ftypes.INT64, nil, nil, nil, "seqId")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.side = ProtoField.new("Side", "okx.okxdigital.marketdata.sbe.v1.0.side", ftypes.INT8)
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.snapshot_depth_response_event_message_asks_group = ProtoField.new("Snapshot Depth Response Event Message Asks Group", "okx.okxdigital.marketdata.sbe.v1.0.snapshotdepthresponseeventmessageasksgroup", ftypes.STRING, nil, nil, nil, "asks")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.snapshot_depth_response_event_message_asks_groups = ProtoField.new("Snapshot Depth Response Event Message Asks Groups", "okx.okxdigital.marketdata.sbe.v1.0.snapshotdepthresponseeventmessageasksgroups", ftypes.STRING, nil, nil, nil, "asks Block")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.snapshot_depth_response_event_message_bids_group = ProtoField.new("Snapshot Depth Response Event Message Bids Group", "okx.okxdigital.marketdata.sbe.v1.0.snapshotdepthresponseeventmessagebidsgroup", ftypes.STRING, nil, nil, nil, "bids")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.snapshot_depth_response_event_message_bids_groups = ProtoField.new("Snapshot Depth Response Event Message Bids Groups", "okx.okxdigital.marketdata.sbe.v1.0.snapshotdepthresponseeventmessagebidsgroups", ftypes.STRING, nil, nil, nil, "bids Block")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.source = ProtoField.new("Source", "okx.okxdigital.marketdata.sbe.v1.0.source", ftypes.INT8)
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.sz_exponent = ProtoField.new("Sz Exponent", "okx.okxdigital.marketdata.sbe.v1.0.szexponent", ftypes.INT8, nil, nil, nil, "szExponent")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.sz_mantissa = ProtoField.new("Sz Mantissa", "okx.okxdigital.marketdata.sbe.v1.0.szmantissa", ftypes.INT64, nil, nil, nil, "szMantissa")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.template_id = ProtoField.new("Template Id", "okx.okxdigital.marketdata.sbe.v1.0.templateid", ftypes.UINT16, nil, nil, nil, "Template id of the message")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.trade_id = ProtoField.new("Trade Id", "okx.okxdigital.marketdata.sbe.v1.0.tradeid", ftypes.INT64, nil, nil, nil, "tradeId")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.ts_us_utc = ProtoField.new("Ts Us", "okx.okxdigital.marketdata.sbe.v1.0.tsus.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "tsUs")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.ts_us = ProtoField.new("Ts Us", "okx.okxdigital.marketdata.sbe.v1.0.tsus", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "tsUs")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.version = ProtoField.new("Version", "okx.okxdigital.marketdata.sbe.v1.0.version", ftypes.UINT16, nil, nil, nil, "Schema version")

-- Okx OkxDigital MarketData Sbe 1.0 Framing
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.frame = ProtoField.new("Frame", "okx.okxdigital.marketdata.sbe.v1.0.frame", ftypes.STRING, nil, nil, nil, "Okx WebSocket binary frame payload: one Sbe message")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.message_header = ProtoField.new("Message Header", "okx.okxdigital.marketdata.sbe.v1.0.messageheader", ftypes.STRING, nil, nil, nil, "Okx Sbe message header — block length, template id, schema id and version of the message root")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.sbe_message = ProtoField.new("Sbe Message", "okx.okxdigital.marketdata.sbe.v1.0.sbemessage", ftypes.STRING, nil, nil, nil, "Okx Sbe message")

-- Okx OkxDigital MarketData 1.0 Application Messages
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.bbo_tbt_channel_event_message = ProtoField.new("Bbo Tbt Channel Event Message", "okx.okxdigital.marketdata.sbe.v1.0.bbotbtchanneleventmessage", ftypes.STRING, nil, nil, nil, "BboTbtChannelEventMessage")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_channel_event_message = ProtoField.new("Books L 2 Tbt Channel Event Message", "okx.okxdigital.marketdata.sbe.v1.0.booksl2tbtchanneleventmessage", ftypes.STRING, nil, nil, nil, "BooksL2TbtChannelEventMessage")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_elp_channel_event_message = ProtoField.new("Books L 2 Tbt Elp Channel Event Message", "okx.okxdigital.marketdata.sbe.v1.0.booksl2tbtelpchanneleventmessage", ftypes.STRING, nil, nil, nil, "BooksL2TbtElpChannelEventMessage")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_elp_exponent_update_event_message = ProtoField.new("Books L 2 Tbt Elp Exponent Update Event Message", "okx.okxdigital.marketdata.sbe.v1.0.booksl2tbtelpexponentupdateeventmessage", ftypes.STRING, nil, nil, nil, "BooksL2TbtElpExponentUpdateEventMessage")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_exponent_update_event_message = ProtoField.new("Books L 2 Tbt Exponent Update Event Message", "okx.okxdigital.marketdata.sbe.v1.0.booksl2tbtexponentupdateeventmessage", ftypes.STRING, nil, nil, nil, "BooksL2TbtExponentUpdateEventMessage")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.snapshot_depth_response_event_message = ProtoField.new("Snapshot Depth Response Event Message", "okx.okxdigital.marketdata.sbe.v1.0.snapshotdepthresponseeventmessage", ftypes.STRING, nil, nil, nil, "SnapshotDepthResponseEventMessage")
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.trades_channel_event_message = ProtoField.new("Trades Channel Event Message", "okx.okxdigital.marketdata.sbe.v1.0.tradeschanneleventmessage", ftypes.STRING, nil, nil, nil, "TradesChannelEventMessage")

-- Okx OkxDigital MarketData Sbe 1.0 Generated Fields
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_channel_event_message_asks_group_index = ProtoField.new("Books L 2 Tbt Channel Event Message Asks Group Index", "okx.okxdigital.marketdata.sbe.v1.0.booksl2tbtchanneleventmessageasksgroupindex", ftypes.UINT16)
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_channel_event_message_bids_group_index = ProtoField.new("Books L 2 Tbt Channel Event Message Bids Group Index", "okx.okxdigital.marketdata.sbe.v1.0.booksl2tbtchanneleventmessagebidsgroupindex", ftypes.UINT16)
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_elp_channel_event_message_asks_group_index = ProtoField.new("Books L 2 Tbt Elp Channel Event Message Asks Group Index", "okx.okxdigital.marketdata.sbe.v1.0.booksl2tbtelpchanneleventmessageasksgroupindex", ftypes.UINT16)
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_elp_channel_event_message_bids_group_index = ProtoField.new("Books L 2 Tbt Elp Channel Event Message Bids Group Index", "okx.okxdigital.marketdata.sbe.v1.0.booksl2tbtelpchanneleventmessagebidsgroupindex", ftypes.UINT16)
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.snapshot_depth_response_event_message_asks_group_index = ProtoField.new("Snapshot Depth Response Event Message Asks Group Index", "okx.okxdigital.marketdata.sbe.v1.0.snapshotdepthresponseeventmessageasksgroupindex", ftypes.UINT16)
omi_okx_okxdigital_marketdata_sbe_v1_0.fields.snapshot_depth_response_event_message_bids_group_index = ProtoField.new("Snapshot Depth Response Event Message Bids Group Index", "okx.okxdigital.marketdata.sbe.v1.0.snapshotdepthresponseeventmessagebidsgroupindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Okx OkxDigital MarketData Sbe 1.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
okx_okxdigital_marketdata_sbe_v1_0.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Okx OkxDigital MarketData Sbe 1.0 Element Dissection Options
show.application_messages = true
show.repeating_groups = true
show.headers = true
show.structs = true
show.indexes = true

-- Register Okx OkxDigital MarketData Sbe 1.0 Show Options
omi_okx_okxdigital_marketdata_sbe_v1_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_okx_okxdigital_marketdata_sbe_v1_0.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_okx_okxdigital_marketdata_sbe_v1_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_okx_okxdigital_marketdata_sbe_v1_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_okx_okxdigital_marketdata_sbe_v1_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_okx_okxdigital_marketdata_sbe_v1_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_okx_okxdigital_marketdata_sbe_v1_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_okx_okxdigital_marketdata_sbe_v1_0.prefs.show_application_messages then
    show.application_messages = omi_okx_okxdigital_marketdata_sbe_v1_0.prefs.show_application_messages
  end
  if show.headers ~= omi_okx_okxdigital_marketdata_sbe_v1_0.prefs.show_headers then
    show.headers = omi_okx_okxdigital_marketdata_sbe_v1_0.prefs.show_headers
  end
  if show.repeating_groups ~= omi_okx_okxdigital_marketdata_sbe_v1_0.prefs.show_repeating_groups then
    show.repeating_groups = omi_okx_okxdigital_marketdata_sbe_v1_0.prefs.show_repeating_groups
  end
  if show.structs ~= omi_okx_okxdigital_marketdata_sbe_v1_0.prefs.show_structs then
    show.structs = omi_okx_okxdigital_marketdata_sbe_v1_0.prefs.show_structs
  end
  if show.indexes ~= omi_okx_okxdigital_marketdata_sbe_v1_0.prefs.show_indexes then
    show.indexes = omi_okx_okxdigital_marketdata_sbe_v1_0.prefs.show_indexes
  end
  if okx_okxdigital_marketdata_sbe_v1_0.timestamp_format ~= omi_okx_okxdigital_marketdata_sbe_v1_0.prefs.timestamp_format then
    okx_okxdigital_marketdata_sbe_v1_0.timestamp_format = omi_okx_okxdigital_marketdata_sbe_v1_0.prefs.timestamp_format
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
-- Okx OkxDigital MarketData Sbe 1.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Ask Ord Count

okx_okxdigital_marketdata_sbe_v1_0.ask_ord_count = {}

-- Size: Ask Ord Count
okx_okxdigital_marketdata_sbe_v1_0.ask_ord_count.size = 4

-- Parse: Ask Ord Count
okx_okxdigital_marketdata_sbe_v1_0.ask_ord_count.parse = TvbRange.le_int

-- Display: Ask Ord Count
okx_okxdigital_marketdata_sbe_v1_0.ask_ord_count.display = function(value)
  return "Ask Ord Count: "..value
end

-- Dissect: Ask Ord Count
okx_okxdigital_marketdata_sbe_v1_0.ask_ord_count.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.ask_ord_count.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.ask_ord_count.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.ask_ord_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.ask_ord_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Px Mantissa

okx_okxdigital_marketdata_sbe_v1_0.ask_px_mantissa = {}

-- Size: Ask Px Mantissa
okx_okxdigital_marketdata_sbe_v1_0.ask_px_mantissa.size = 8

-- Parse: Ask Px Mantissa
okx_okxdigital_marketdata_sbe_v1_0.ask_px_mantissa.parse = TvbRange.le_int64

-- Display: Ask Px Mantissa
okx_okxdigital_marketdata_sbe_v1_0.ask_px_mantissa.display = function(value)
  return "Ask Px Mantissa: "..value
end

-- Dissect: Ask Px Mantissa
okx_okxdigital_marketdata_sbe_v1_0.ask_px_mantissa.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.ask_px_mantissa.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.ask_px_mantissa.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.ask_px_mantissa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.ask_px_mantissa, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Sz Mantissa

okx_okxdigital_marketdata_sbe_v1_0.ask_sz_mantissa = {}

-- Size: Ask Sz Mantissa
okx_okxdigital_marketdata_sbe_v1_0.ask_sz_mantissa.size = 8

-- Parse: Ask Sz Mantissa
okx_okxdigital_marketdata_sbe_v1_0.ask_sz_mantissa.parse = TvbRange.le_int64

-- Display: Ask Sz Mantissa
okx_okxdigital_marketdata_sbe_v1_0.ask_sz_mantissa.display = function(value)
  return "Ask Sz Mantissa: "..value
end

-- Dissect: Ask Sz Mantissa
okx_okxdigital_marketdata_sbe_v1_0.ask_sz_mantissa.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.ask_sz_mantissa.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.ask_sz_mantissa.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.ask_sz_mantissa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.ask_sz_mantissa, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Ord Count

okx_okxdigital_marketdata_sbe_v1_0.bid_ord_count = {}

-- Size: Bid Ord Count
okx_okxdigital_marketdata_sbe_v1_0.bid_ord_count.size = 4

-- Parse: Bid Ord Count
okx_okxdigital_marketdata_sbe_v1_0.bid_ord_count.parse = TvbRange.le_int

-- Display: Bid Ord Count
okx_okxdigital_marketdata_sbe_v1_0.bid_ord_count.display = function(value)
  return "Bid Ord Count: "..value
end

-- Dissect: Bid Ord Count
okx_okxdigital_marketdata_sbe_v1_0.bid_ord_count.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.bid_ord_count.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.bid_ord_count.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.bid_ord_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.bid_ord_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Px Mantissa

okx_okxdigital_marketdata_sbe_v1_0.bid_px_mantissa = {}

-- Size: Bid Px Mantissa
okx_okxdigital_marketdata_sbe_v1_0.bid_px_mantissa.size = 8

-- Parse: Bid Px Mantissa
okx_okxdigital_marketdata_sbe_v1_0.bid_px_mantissa.parse = TvbRange.le_int64

-- Display: Bid Px Mantissa
okx_okxdigital_marketdata_sbe_v1_0.bid_px_mantissa.display = function(value)
  return "Bid Px Mantissa: "..value
end

-- Dissect: Bid Px Mantissa
okx_okxdigital_marketdata_sbe_v1_0.bid_px_mantissa.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.bid_px_mantissa.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.bid_px_mantissa.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.bid_px_mantissa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.bid_px_mantissa, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Sz Mantissa

okx_okxdigital_marketdata_sbe_v1_0.bid_sz_mantissa = {}

-- Size: Bid Sz Mantissa
okx_okxdigital_marketdata_sbe_v1_0.bid_sz_mantissa.size = 8

-- Parse: Bid Sz Mantissa
okx_okxdigital_marketdata_sbe_v1_0.bid_sz_mantissa.parse = TvbRange.le_int64

-- Display: Bid Sz Mantissa
okx_okxdigital_marketdata_sbe_v1_0.bid_sz_mantissa.display = function(value)
  return "Bid Sz Mantissa: "..value
end

-- Dissect: Bid Sz Mantissa
okx_okxdigital_marketdata_sbe_v1_0.bid_sz_mantissa.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.bid_sz_mantissa.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.bid_sz_mantissa.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.bid_sz_mantissa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.bid_sz_mantissa, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length

okx_okxdigital_marketdata_sbe_v1_0.block_length = {}

-- Size: Block Length
okx_okxdigital_marketdata_sbe_v1_0.block_length.size = 2

-- Parse: Block Length
okx_okxdigital_marketdata_sbe_v1_0.block_length.parse = TvbRange.le_uint

-- Display: Block Length
okx_okxdigital_marketdata_sbe_v1_0.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
okx_okxdigital_marketdata_sbe_v1_0.block_length.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.block_length.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.block_length.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Count

okx_okxdigital_marketdata_sbe_v1_0.count = {}

-- Size: Count
okx_okxdigital_marketdata_sbe_v1_0.count.size = 2

-- Parse: Count
okx_okxdigital_marketdata_sbe_v1_0.count.parse = TvbRange.le_int

-- Display: Count
okx_okxdigital_marketdata_sbe_v1_0.count.display = function(value)
  return "Count: "..value
end

-- Dissect: Count
okx_okxdigital_marketdata_sbe_v1_0.count.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.count.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.count.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inst Id Code

okx_okxdigital_marketdata_sbe_v1_0.inst_id_code = {}

-- Size: Inst Id Code
okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.size = 8

-- Parse: Inst Id Code
okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.parse = TvbRange.le_int64

-- Display: Inst Id Code
okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.display = function(value)
  return "Inst Id Code: "..value
end

-- Dissect: Inst Id Code
okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.inst_id_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num In Group

okx_okxdigital_marketdata_sbe_v1_0.num_in_group = {}

-- Size: Num In Group
okx_okxdigital_marketdata_sbe_v1_0.num_in_group.size = 2

-- Parse: Num In Group
okx_okxdigital_marketdata_sbe_v1_0.num_in_group.parse = TvbRange.le_uint

-- Display: Num In Group
okx_okxdigital_marketdata_sbe_v1_0.num_in_group.display = function(value)
  return "Num In Group: "..value
end

-- Dissect: Num In Group
okx_okxdigital_marketdata_sbe_v1_0.num_in_group.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.num_in_group.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.num_in_group.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.num_in_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.num_in_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ord Count: Number of orders at the price level

okx_okxdigital_marketdata_sbe_v1_0.ord_count = {}

-- Size: Ord Count
okx_okxdigital_marketdata_sbe_v1_0.ord_count.size = 4

-- Parse: Ord Count
okx_okxdigital_marketdata_sbe_v1_0.ord_count.parse = TvbRange.le_int

-- Display: Ord Count
okx_okxdigital_marketdata_sbe_v1_0.ord_count.display = function(value)
  return "Ord Count: "..value
end

-- Dissect: Ord Count
okx_okxdigital_marketdata_sbe_v1_0.ord_count.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.ord_count.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.ord_count.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.ord_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.ord_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Out Time

okx_okxdigital_marketdata_sbe_v1_0.out_time = {}

-- Size: Out Time
okx_okxdigital_marketdata_sbe_v1_0.out_time.size = 8

-- Parse: Out Time
okx_okxdigital_marketdata_sbe_v1_0.out_time.parse = TvbRange.le_int64

-- Dissect: Out Time
okx_okxdigital_marketdata_sbe_v1_0.out_time.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.out_time.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.out_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_okx_okxdigital_marketdata_sbe_v1_0.fields.out_time
  if okx_okxdigital_marketdata_sbe_v1_0.timestamp_format == 3 then field = omi_okx_okxdigital_marketdata_sbe_v1_0.fields.out_time_utc end

  local seconds = (value / UInt64(1000000)):tonumber()
  local nanos = (value % UInt64(1000000)):tonumber() * 1000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Prev Seq Id

okx_okxdigital_marketdata_sbe_v1_0.prev_seq_id = {}

-- Size: Prev Seq Id
okx_okxdigital_marketdata_sbe_v1_0.prev_seq_id.size = 8

-- Parse: Prev Seq Id
okx_okxdigital_marketdata_sbe_v1_0.prev_seq_id.parse = TvbRange.le_int64

-- Display: Prev Seq Id
okx_okxdigital_marketdata_sbe_v1_0.prev_seq_id.display = function(value)
  return "Prev Seq Id: "..value
end

-- Dissect: Prev Seq Id
okx_okxdigital_marketdata_sbe_v1_0.prev_seq_id.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.prev_seq_id.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.prev_seq_id.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.prev_seq_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.prev_seq_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Px Exponent

okx_okxdigital_marketdata_sbe_v1_0.px_exponent = {}

-- Size: Px Exponent
okx_okxdigital_marketdata_sbe_v1_0.px_exponent.size = 1

-- Parse: Px Exponent
okx_okxdigital_marketdata_sbe_v1_0.px_exponent.parse = TvbRange.int

-- Display: Px Exponent
okx_okxdigital_marketdata_sbe_v1_0.px_exponent.display = function(value)
  return "Px Exponent: "..value
end

-- Dissect: Px Exponent
okx_okxdigital_marketdata_sbe_v1_0.px_exponent.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.px_exponent.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.px_exponent.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.px_exponent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.px_exponent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Px Mantissa

okx_okxdigital_marketdata_sbe_v1_0.px_mantissa = {}

-- Size: Px Mantissa
okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.size = 8

-- Parse: Px Mantissa
okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.parse = TvbRange.le_int64

-- Display: Px Mantissa
okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.display = function(value)
  return "Px Mantissa: "..value
end

-- Dissect: Px Mantissa
okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.px_mantissa, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id: Identifier of the schema the message belongs to

okx_okxdigital_marketdata_sbe_v1_0.schema_id = {}

-- Size: Schema Id
okx_okxdigital_marketdata_sbe_v1_0.schema_id.size = 2

-- Parse: Schema Id
okx_okxdigital_marketdata_sbe_v1_0.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
okx_okxdigital_marketdata_sbe_v1_0.schema_id.display = function(value)
  if value == 1 then
    return "Schema Id: Com Okx Sbe (1)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
okx_okxdigital_marketdata_sbe_v1_0.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.schema_id.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.schema_id.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seq Id

okx_okxdigital_marketdata_sbe_v1_0.seq_id = {}

-- Size: Seq Id
okx_okxdigital_marketdata_sbe_v1_0.seq_id.size = 8

-- Parse: Seq Id
okx_okxdigital_marketdata_sbe_v1_0.seq_id.parse = TvbRange.le_int64

-- Display: Seq Id
okx_okxdigital_marketdata_sbe_v1_0.seq_id.display = function(value)
  return "Seq Id: "..value
end

-- Dissect: Seq Id
okx_okxdigital_marketdata_sbe_v1_0.seq_id.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.seq_id.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.seq_id.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.seq_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.seq_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side

okx_okxdigital_marketdata_sbe_v1_0.side = {}

-- Size: Side
okx_okxdigital_marketdata_sbe_v1_0.side.size = 1

-- Parse: Side
okx_okxdigital_marketdata_sbe_v1_0.side.parse = TvbRange.int

-- Display: Side
okx_okxdigital_marketdata_sbe_v1_0.side.labels = {
  [0] = "Side: Sell (0)",
  [1] = "Side: Buy (1)",
}

okx_okxdigital_marketdata_sbe_v1_0.side.display = function(value)
  return okx_okxdigital_marketdata_sbe_v1_0.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
okx_okxdigital_marketdata_sbe_v1_0.side.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.side.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.side.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source

okx_okxdigital_marketdata_sbe_v1_0.source = {}

-- Size: Source
okx_okxdigital_marketdata_sbe_v1_0.source.size = 1

-- Parse: Source
okx_okxdigital_marketdata_sbe_v1_0.source.parse = TvbRange.int

-- Display: Source
okx_okxdigital_marketdata_sbe_v1_0.source.labels = {
  [0] = "Source: Normal (0)",
  [1] = "Source: Elp (1)",
}

okx_okxdigital_marketdata_sbe_v1_0.source.display = function(value)
  return okx_okxdigital_marketdata_sbe_v1_0.source.labels[value] or "Source: Unknown("..value..")"
end

-- Dissect: Source
okx_okxdigital_marketdata_sbe_v1_0.source.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.source.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.source.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sz Exponent

okx_okxdigital_marketdata_sbe_v1_0.sz_exponent = {}

-- Size: Sz Exponent
okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.size = 1

-- Parse: Sz Exponent
okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.parse = TvbRange.int

-- Display: Sz Exponent
okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.display = function(value)
  return "Sz Exponent: "..value
end

-- Dissect: Sz Exponent
okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.sz_exponent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sz Mantissa

okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa = {}

-- Size: Sz Mantissa
okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.size = 8

-- Parse: Sz Mantissa
okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.parse = TvbRange.le_int64

-- Display: Sz Mantissa
okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.display = function(value)
  return "Sz Mantissa: "..value
end

-- Dissect: Sz Mantissa
okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.sz_mantissa, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id: Template id of the message

okx_okxdigital_marketdata_sbe_v1_0.template_id = {}

-- Size: Template Id
okx_okxdigital_marketdata_sbe_v1_0.template_id.size = 2

-- Parse: Template Id
okx_okxdigital_marketdata_sbe_v1_0.template_id.parse = TvbRange.le_uint

-- Display: Template Id
okx_okxdigital_marketdata_sbe_v1_0.template_id.labels = {
  [1000] = "Template Id: Bbo Tbt Channel Event Message (1000)",
  [1001] = "Template Id: Books L 2 Tbt Channel Event Message (1001)",
  [1002] = "Template Id: Books L 2 Tbt Exponent Update Event Message (1002)",
  [1003] = "Template Id: Books L 2 Tbt Elp Channel Event Message (1003)",
  [1004] = "Template Id: Books L 2 Tbt Elp Exponent Update Event Message (1004)",
  [1005] = "Template Id: Trades Channel Event Message (1005)",
  [1006] = "Template Id: Snapshot Depth Response Event Message (1006)",
}

okx_okxdigital_marketdata_sbe_v1_0.template_id.display = function(value)
  return okx_okxdigital_marketdata_sbe_v1_0.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
okx_okxdigital_marketdata_sbe_v1_0.template_id.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.template_id.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.template_id.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id

okx_okxdigital_marketdata_sbe_v1_0.trade_id = {}

-- Size: Trade Id
okx_okxdigital_marketdata_sbe_v1_0.trade_id.size = 8

-- Parse: Trade Id
okx_okxdigital_marketdata_sbe_v1_0.trade_id.parse = TvbRange.le_int64

-- Display: Trade Id
okx_okxdigital_marketdata_sbe_v1_0.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
okx_okxdigital_marketdata_sbe_v1_0.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.trade_id.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.trade_id.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ts Us

okx_okxdigital_marketdata_sbe_v1_0.ts_us = {}

-- Size: Ts Us
okx_okxdigital_marketdata_sbe_v1_0.ts_us.size = 8

-- Parse: Ts Us
okx_okxdigital_marketdata_sbe_v1_0.ts_us.parse = TvbRange.le_int64

-- Dissect: Ts Us
okx_okxdigital_marketdata_sbe_v1_0.ts_us.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.ts_us.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.ts_us.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_okx_okxdigital_marketdata_sbe_v1_0.fields.ts_us
  if okx_okxdigital_marketdata_sbe_v1_0.timestamp_format == 3 then field = omi_okx_okxdigital_marketdata_sbe_v1_0.fields.ts_us_utc end

  local seconds = (value / UInt64(1000000)):tonumber()
  local nanos = (value % UInt64(1000000)):tonumber() * 1000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Version: Schema version

okx_okxdigital_marketdata_sbe_v1_0.version = {}

-- Size: Version
okx_okxdigital_marketdata_sbe_v1_0.version.size = 2

-- Parse: Version
okx_okxdigital_marketdata_sbe_v1_0.version.parse = TvbRange.le_uint

-- Display: Version
okx_okxdigital_marketdata_sbe_v1_0.version.display = function(value)
  if value == 0 then
    return "Version: 0"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
okx_okxdigital_marketdata_sbe_v1_0.version.dissect = function(buffer, offset, packet, parent)
  local length = okx_okxdigital_marketdata_sbe_v1_0.version.size
  local range = buffer(offset, length)
  local value = okx_okxdigital_marketdata_sbe_v1_0.version.parse(range)
  local display = okx_okxdigital_marketdata_sbe_v1_0.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Okx OkxDigital MarketData Sbe 1.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- Snapshot Depth Response Event Message Bids Group: bids

okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_bids_group = {}

-- Size: Snapshot Depth Response Event Message Bids Group
okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_bids_group.size =
  okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.size + 
  okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.size + 
  okx_okxdigital_marketdata_sbe_v1_0.ord_count.size

-- Display: Snapshot Depth Response Event Message Bids Group
okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_bids_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Depth Response Event Message Bids Group
okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_bids_group.fields = function(buffer, offset, packet, parent, snapshot_depth_response_event_message_bids_group_index)
  local index = offset

  -- Implicit Snapshot Depth Response Event Message Bids Group Index
  if snapshot_depth_response_event_message_bids_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.snapshot_depth_response_event_message_bids_group_index, snapshot_depth_response_event_message_bids_group_index)
    tree.set_generated(iteration)
  end

  -- Px Mantissa: int64
  index, px_mantissa = okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.dissect(buffer, index, packet, parent)

  -- Sz Mantissa: int64
  index, sz_mantissa = okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.dissect(buffer, index, packet, parent)

  -- Ord Count: int32
  index, ord_count = okx_okxdigital_marketdata_sbe_v1_0.ord_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Depth Response Event Message Bids Group
okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_bids_group.dissect = function(buffer, offset, packet, parent, snapshot_depth_response_event_message_bids_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.snapshot_depth_response_event_message_bids_group, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_bids_group.fields(buffer, offset, packet, parent, snapshot_depth_response_event_message_bids_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_bids_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_bids_group.fields(buffer, offset, packet, parent, snapshot_depth_response_event_message_bids_group_index)
  end
end

-- ***********************************************************************
-- Group Size 16 Encoding

okx_okxdigital_marketdata_sbe_v1_0.group_size_16_encoding = {}

-- Size: Group Size 16 Encoding
okx_okxdigital_marketdata_sbe_v1_0.group_size_16_encoding.size =
  okx_okxdigital_marketdata_sbe_v1_0.block_length.size + 
  okx_okxdigital_marketdata_sbe_v1_0.num_in_group.size

-- Display: Group Size 16 Encoding
okx_okxdigital_marketdata_sbe_v1_0.group_size_16_encoding.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Group Size 16 Encoding
okx_okxdigital_marketdata_sbe_v1_0.group_size_16_encoding.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = okx_okxdigital_marketdata_sbe_v1_0.block_length.dissect(buffer, index, packet, parent)

  -- Num In Group: uint16
  index, num_in_group = okx_okxdigital_marketdata_sbe_v1_0.num_in_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Group Size 16 Encoding
okx_okxdigital_marketdata_sbe_v1_0.group_size_16_encoding.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.group_size_16_encoding, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.group_size_16_encoding.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.group_size_16_encoding.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.group_size_16_encoding.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Depth Response Event Message Bids Groups: bids Block

okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_bids_groups = {}

-- Calculate size of: Snapshot Depth Response Event Message Bids Groups
okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_bids_groups.size = function(buffer, offset)
  local index = 0

  index = index + okx_okxdigital_marketdata_sbe_v1_0.group_size_16_encoding.size

  -- Calculate field size from count
  local snapshot_depth_response_event_message_bids_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + snapshot_depth_response_event_message_bids_group_count * 20

  return index
end

-- Display: Snapshot Depth Response Event Message Bids Groups
okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_bids_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Depth Response Event Message Bids Groups
okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_bids_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size 16 Encoding: Struct of 2 fields
  index, group_size_16_encoding = okx_okxdigital_marketdata_sbe_v1_0.group_size_16_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Snapshot Depth Response Event Message Bids Group
  for snapshot_depth_response_event_message_bids_group_index = 1, num_in_group do
    index, snapshot_depth_response_event_message_bids_group = okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_bids_group.dissect(buffer, index, packet, parent, snapshot_depth_response_event_message_bids_group_index)
  end

  return index
end

-- Dissect: Snapshot Depth Response Event Message Bids Groups
okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_bids_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.snapshot_depth_response_event_message_bids_groups, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_bids_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_bids_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_bids_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Depth Response Event Message Asks Group: asks

okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_asks_group = {}

-- Size: Snapshot Depth Response Event Message Asks Group
okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_asks_group.size =
  okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.size + 
  okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.size + 
  okx_okxdigital_marketdata_sbe_v1_0.ord_count.size

-- Display: Snapshot Depth Response Event Message Asks Group
okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_asks_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Depth Response Event Message Asks Group
okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_asks_group.fields = function(buffer, offset, packet, parent, snapshot_depth_response_event_message_asks_group_index)
  local index = offset

  -- Implicit Snapshot Depth Response Event Message Asks Group Index
  if snapshot_depth_response_event_message_asks_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.snapshot_depth_response_event_message_asks_group_index, snapshot_depth_response_event_message_asks_group_index)
    tree.set_generated(iteration)
  end

  -- Px Mantissa: int64
  index, px_mantissa = okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.dissect(buffer, index, packet, parent)

  -- Sz Mantissa: int64
  index, sz_mantissa = okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.dissect(buffer, index, packet, parent)

  -- Ord Count: int32
  index, ord_count = okx_okxdigital_marketdata_sbe_v1_0.ord_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Depth Response Event Message Asks Group
okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_asks_group.dissect = function(buffer, offset, packet, parent, snapshot_depth_response_event_message_asks_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.snapshot_depth_response_event_message_asks_group, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_asks_group.fields(buffer, offset, packet, parent, snapshot_depth_response_event_message_asks_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_asks_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_asks_group.fields(buffer, offset, packet, parent, snapshot_depth_response_event_message_asks_group_index)
  end
end

-- ***********************************************************************
-- Snapshot Depth Response Event Message Asks Groups: asks Block

okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_asks_groups = {}

-- Calculate size of: Snapshot Depth Response Event Message Asks Groups
okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_asks_groups.size = function(buffer, offset)
  local index = 0

  index = index + okx_okxdigital_marketdata_sbe_v1_0.group_size_16_encoding.size

  -- Calculate field size from count
  local snapshot_depth_response_event_message_asks_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + snapshot_depth_response_event_message_asks_group_count * 20

  return index
end

-- Display: Snapshot Depth Response Event Message Asks Groups
okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_asks_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Depth Response Event Message Asks Groups
okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_asks_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size 16 Encoding: Struct of 2 fields
  index, group_size_16_encoding = okx_okxdigital_marketdata_sbe_v1_0.group_size_16_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Snapshot Depth Response Event Message Asks Group
  for snapshot_depth_response_event_message_asks_group_index = 1, num_in_group do
    index, snapshot_depth_response_event_message_asks_group = okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_asks_group.dissect(buffer, index, packet, parent, snapshot_depth_response_event_message_asks_group_index)
  end

  return index
end

-- Dissect: Snapshot Depth Response Event Message Asks Groups
okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_asks_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.snapshot_depth_response_event_message_asks_groups, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_asks_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_asks_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_asks_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Depth Response Event Message

okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message = {}

-- Calculate size of: Snapshot Depth Response Event Message
okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message.size = function(buffer, offset)
  local index = 0

  index = index + okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.size

  index = index + okx_okxdigital_marketdata_sbe_v1_0.ts_us.size

  index = index + okx_okxdigital_marketdata_sbe_v1_0.seq_id.size

  index = index + okx_okxdigital_marketdata_sbe_v1_0.px_exponent.size

  index = index + okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.size

  index = index + okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_asks_groups.size(buffer, offset + index)

  index = index + okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_bids_groups.size(buffer, offset + index)

  return index
end

-- Display: Snapshot Depth Response Event Message
okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Depth Response Event Message
okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Inst Id Code: int64
  index, inst_id_code = okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.dissect(buffer, index, packet, parent)

  -- Ts Us: int64
  index, ts_us = okx_okxdigital_marketdata_sbe_v1_0.ts_us.dissect(buffer, index, packet, parent)

  -- Seq Id: int64
  index, seq_id = okx_okxdigital_marketdata_sbe_v1_0.seq_id.dissect(buffer, index, packet, parent)

  -- Px Exponent: int8
  index, px_exponent = okx_okxdigital_marketdata_sbe_v1_0.px_exponent.dissect(buffer, index, packet, parent)

  -- Sz Exponent: int8
  index, sz_exponent = okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.dissect(buffer, index, packet, parent)

  -- Snapshot Depth Response Event Message Asks Groups: Struct of 2 fields
  index, snapshot_depth_response_event_message_asks_groups = okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_asks_groups.dissect(buffer, index, packet, parent)

  -- Snapshot Depth Response Event Message Bids Groups: Struct of 2 fields
  index, snapshot_depth_response_event_message_bids_groups = okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message_bids_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Depth Response Event Message
okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.snapshot_depth_response_event_message, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trades Channel Event Message

okx_okxdigital_marketdata_sbe_v1_0.trades_channel_event_message = {}

-- Size: Trades Channel Event Message
okx_okxdigital_marketdata_sbe_v1_0.trades_channel_event_message.size =
  okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.size + 
  okx_okxdigital_marketdata_sbe_v1_0.ts_us.size + 
  okx_okxdigital_marketdata_sbe_v1_0.out_time.size + 
  okx_okxdigital_marketdata_sbe_v1_0.seq_id.size + 
  okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.size + 
  okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.size + 
  okx_okxdigital_marketdata_sbe_v1_0.trade_id.size + 
  okx_okxdigital_marketdata_sbe_v1_0.count.size + 
  okx_okxdigital_marketdata_sbe_v1_0.side.size + 
  okx_okxdigital_marketdata_sbe_v1_0.px_exponent.size + 
  okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.size + 
  okx_okxdigital_marketdata_sbe_v1_0.source.size

-- Display: Trades Channel Event Message
okx_okxdigital_marketdata_sbe_v1_0.trades_channel_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trades Channel Event Message
okx_okxdigital_marketdata_sbe_v1_0.trades_channel_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Inst Id Code: int64
  index, inst_id_code = okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.dissect(buffer, index, packet, parent)

  -- Ts Us: int64
  index, ts_us = okx_okxdigital_marketdata_sbe_v1_0.ts_us.dissect(buffer, index, packet, parent)

  -- Out Time: int64
  index, out_time = okx_okxdigital_marketdata_sbe_v1_0.out_time.dissect(buffer, index, packet, parent)

  -- Seq Id: int64
  index, seq_id = okx_okxdigital_marketdata_sbe_v1_0.seq_id.dissect(buffer, index, packet, parent)

  -- Px Mantissa: int64
  index, px_mantissa = okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.dissect(buffer, index, packet, parent)

  -- Sz Mantissa: int64
  index, sz_mantissa = okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.dissect(buffer, index, packet, parent)

  -- Trade Id: int64
  index, trade_id = okx_okxdigital_marketdata_sbe_v1_0.trade_id.dissect(buffer, index, packet, parent)

  -- Count: int16
  index, count = okx_okxdigital_marketdata_sbe_v1_0.count.dissect(buffer, index, packet, parent)

  -- Side: sideEnum
  index, side = okx_okxdigital_marketdata_sbe_v1_0.side.dissect(buffer, index, packet, parent)

  -- Px Exponent: int8
  index, px_exponent = okx_okxdigital_marketdata_sbe_v1_0.px_exponent.dissect(buffer, index, packet, parent)

  -- Sz Exponent: int8
  index, sz_exponent = okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.dissect(buffer, index, packet, parent)

  -- Source: sourceEnum
  index, source = okx_okxdigital_marketdata_sbe_v1_0.source.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trades Channel Event Message
okx_okxdigital_marketdata_sbe_v1_0.trades_channel_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.trades_channel_event_message, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.trades_channel_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.trades_channel_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.trades_channel_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Books L 2 Tbt Elp Exponent Update Event Message

okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_exponent_update_event_message = {}

-- Size: Books L 2 Tbt Elp Exponent Update Event Message
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_exponent_update_event_message.size =
  okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.size + 
  okx_okxdigital_marketdata_sbe_v1_0.ts_us.size + 
  okx_okxdigital_marketdata_sbe_v1_0.out_time.size + 
  okx_okxdigital_marketdata_sbe_v1_0.seq_id.size + 
  okx_okxdigital_marketdata_sbe_v1_0.prev_seq_id.size + 
  okx_okxdigital_marketdata_sbe_v1_0.px_exponent.size + 
  okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.size

-- Display: Books L 2 Tbt Elp Exponent Update Event Message
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_exponent_update_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Books L 2 Tbt Elp Exponent Update Event Message
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_exponent_update_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Inst Id Code: int64
  index, inst_id_code = okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.dissect(buffer, index, packet, parent)

  -- Ts Us: int64
  index, ts_us = okx_okxdigital_marketdata_sbe_v1_0.ts_us.dissect(buffer, index, packet, parent)

  -- Out Time: int64
  index, out_time = okx_okxdigital_marketdata_sbe_v1_0.out_time.dissect(buffer, index, packet, parent)

  -- Seq Id: int64
  index, seq_id = okx_okxdigital_marketdata_sbe_v1_0.seq_id.dissect(buffer, index, packet, parent)

  -- Prev Seq Id: int64
  index, prev_seq_id = okx_okxdigital_marketdata_sbe_v1_0.prev_seq_id.dissect(buffer, index, packet, parent)

  -- Px Exponent: int8
  index, px_exponent = okx_okxdigital_marketdata_sbe_v1_0.px_exponent.dissect(buffer, index, packet, parent)

  -- Sz Exponent: int8
  index, sz_exponent = okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Books L 2 Tbt Elp Exponent Update Event Message
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_exponent_update_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_elp_exponent_update_event_message, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_exponent_update_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_exponent_update_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_exponent_update_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Books L 2 Tbt Elp Channel Event Message Bids Group: bids

okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_bids_group = {}

-- Size: Books L 2 Tbt Elp Channel Event Message Bids Group
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_bids_group.size =
  okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.size + 
  okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.size + 
  okx_okxdigital_marketdata_sbe_v1_0.ord_count.size

-- Display: Books L 2 Tbt Elp Channel Event Message Bids Group
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_bids_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Books L 2 Tbt Elp Channel Event Message Bids Group
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_bids_group.fields = function(buffer, offset, packet, parent, books_l_2_tbt_elp_channel_event_message_bids_group_index)
  local index = offset

  -- Implicit Books L 2 Tbt Elp Channel Event Message Bids Group Index
  if books_l_2_tbt_elp_channel_event_message_bids_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_elp_channel_event_message_bids_group_index, books_l_2_tbt_elp_channel_event_message_bids_group_index)
    tree.set_generated(iteration)
  end

  -- Px Mantissa: int64
  index, px_mantissa = okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.dissect(buffer, index, packet, parent)

  -- Sz Mantissa: int64
  index, sz_mantissa = okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.dissect(buffer, index, packet, parent)

  -- Ord Count: int32
  index, ord_count = okx_okxdigital_marketdata_sbe_v1_0.ord_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Books L 2 Tbt Elp Channel Event Message Bids Group
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_bids_group.dissect = function(buffer, offset, packet, parent, books_l_2_tbt_elp_channel_event_message_bids_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_elp_channel_event_message_bids_group, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_bids_group.fields(buffer, offset, packet, parent, books_l_2_tbt_elp_channel_event_message_bids_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_bids_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_bids_group.fields(buffer, offset, packet, parent, books_l_2_tbt_elp_channel_event_message_bids_group_index)
  end
end

-- ***********************************************************************
-- Books L 2 Tbt Elp Channel Event Message Bids Groups: bids Block

okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_bids_groups = {}

-- Calculate size of: Books L 2 Tbt Elp Channel Event Message Bids Groups
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_bids_groups.size = function(buffer, offset)
  local index = 0

  index = index + okx_okxdigital_marketdata_sbe_v1_0.group_size_16_encoding.size

  -- Calculate field size from count
  local books_l_2_tbt_elp_channel_event_message_bids_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + books_l_2_tbt_elp_channel_event_message_bids_group_count * 20

  return index
end

-- Display: Books L 2 Tbt Elp Channel Event Message Bids Groups
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_bids_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Books L 2 Tbt Elp Channel Event Message Bids Groups
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_bids_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size 16 Encoding: Struct of 2 fields
  index, group_size_16_encoding = okx_okxdigital_marketdata_sbe_v1_0.group_size_16_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Books L 2 Tbt Elp Channel Event Message Bids Group
  for books_l_2_tbt_elp_channel_event_message_bids_group_index = 1, num_in_group do
    index, books_l_2_tbt_elp_channel_event_message_bids_group = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_bids_group.dissect(buffer, index, packet, parent, books_l_2_tbt_elp_channel_event_message_bids_group_index)
  end

  return index
end

-- Dissect: Books L 2 Tbt Elp Channel Event Message Bids Groups
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_bids_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_elp_channel_event_message_bids_groups, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_bids_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_bids_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_bids_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Books L 2 Tbt Elp Channel Event Message Asks Group: asks

okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_asks_group = {}

-- Size: Books L 2 Tbt Elp Channel Event Message Asks Group
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_asks_group.size =
  okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.size + 
  okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.size + 
  okx_okxdigital_marketdata_sbe_v1_0.ord_count.size

-- Display: Books L 2 Tbt Elp Channel Event Message Asks Group
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_asks_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Books L 2 Tbt Elp Channel Event Message Asks Group
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_asks_group.fields = function(buffer, offset, packet, parent, books_l_2_tbt_elp_channel_event_message_asks_group_index)
  local index = offset

  -- Implicit Books L 2 Tbt Elp Channel Event Message Asks Group Index
  if books_l_2_tbt_elp_channel_event_message_asks_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_elp_channel_event_message_asks_group_index, books_l_2_tbt_elp_channel_event_message_asks_group_index)
    tree.set_generated(iteration)
  end

  -- Px Mantissa: int64
  index, px_mantissa = okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.dissect(buffer, index, packet, parent)

  -- Sz Mantissa: int64
  index, sz_mantissa = okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.dissect(buffer, index, packet, parent)

  -- Ord Count: int32
  index, ord_count = okx_okxdigital_marketdata_sbe_v1_0.ord_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Books L 2 Tbt Elp Channel Event Message Asks Group
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_asks_group.dissect = function(buffer, offset, packet, parent, books_l_2_tbt_elp_channel_event_message_asks_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_elp_channel_event_message_asks_group, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_asks_group.fields(buffer, offset, packet, parent, books_l_2_tbt_elp_channel_event_message_asks_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_asks_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_asks_group.fields(buffer, offset, packet, parent, books_l_2_tbt_elp_channel_event_message_asks_group_index)
  end
end

-- ***********************************************************************
-- Books L 2 Tbt Elp Channel Event Message Asks Groups: asks Block

okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_asks_groups = {}

-- Calculate size of: Books L 2 Tbt Elp Channel Event Message Asks Groups
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_asks_groups.size = function(buffer, offset)
  local index = 0

  index = index + okx_okxdigital_marketdata_sbe_v1_0.group_size_16_encoding.size

  -- Calculate field size from count
  local books_l_2_tbt_elp_channel_event_message_asks_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + books_l_2_tbt_elp_channel_event_message_asks_group_count * 20

  return index
end

-- Display: Books L 2 Tbt Elp Channel Event Message Asks Groups
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_asks_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Books L 2 Tbt Elp Channel Event Message Asks Groups
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_asks_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size 16 Encoding: Struct of 2 fields
  index, group_size_16_encoding = okx_okxdigital_marketdata_sbe_v1_0.group_size_16_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Books L 2 Tbt Elp Channel Event Message Asks Group
  for books_l_2_tbt_elp_channel_event_message_asks_group_index = 1, num_in_group do
    index, books_l_2_tbt_elp_channel_event_message_asks_group = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_asks_group.dissect(buffer, index, packet, parent, books_l_2_tbt_elp_channel_event_message_asks_group_index)
  end

  return index
end

-- Dissect: Books L 2 Tbt Elp Channel Event Message Asks Groups
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_asks_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_elp_channel_event_message_asks_groups, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_asks_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_asks_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_asks_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Books L 2 Tbt Elp Channel Event Message

okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message = {}

-- Calculate size of: Books L 2 Tbt Elp Channel Event Message
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message.size = function(buffer, offset)
  local index = 0

  index = index + okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.size

  index = index + okx_okxdigital_marketdata_sbe_v1_0.ts_us.size

  index = index + okx_okxdigital_marketdata_sbe_v1_0.out_time.size

  index = index + okx_okxdigital_marketdata_sbe_v1_0.seq_id.size

  index = index + okx_okxdigital_marketdata_sbe_v1_0.prev_seq_id.size

  index = index + okx_okxdigital_marketdata_sbe_v1_0.px_exponent.size

  index = index + okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.size

  index = index + okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_asks_groups.size(buffer, offset + index)

  index = index + okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_bids_groups.size(buffer, offset + index)

  return index
end

-- Display: Books L 2 Tbt Elp Channel Event Message
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Books L 2 Tbt Elp Channel Event Message
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Inst Id Code: int64
  index, inst_id_code = okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.dissect(buffer, index, packet, parent)

  -- Ts Us: int64
  index, ts_us = okx_okxdigital_marketdata_sbe_v1_0.ts_us.dissect(buffer, index, packet, parent)

  -- Out Time: int64
  index, out_time = okx_okxdigital_marketdata_sbe_v1_0.out_time.dissect(buffer, index, packet, parent)

  -- Seq Id: int64
  index, seq_id = okx_okxdigital_marketdata_sbe_v1_0.seq_id.dissect(buffer, index, packet, parent)

  -- Prev Seq Id: int64
  index, prev_seq_id = okx_okxdigital_marketdata_sbe_v1_0.prev_seq_id.dissect(buffer, index, packet, parent)

  -- Px Exponent: int8
  index, px_exponent = okx_okxdigital_marketdata_sbe_v1_0.px_exponent.dissect(buffer, index, packet, parent)

  -- Sz Exponent: int8
  index, sz_exponent = okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.dissect(buffer, index, packet, parent)

  -- Books L 2 Tbt Elp Channel Event Message Asks Groups: Struct of 2 fields
  index, books_l_2_tbt_elp_channel_event_message_asks_groups = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_asks_groups.dissect(buffer, index, packet, parent)

  -- Books L 2 Tbt Elp Channel Event Message Bids Groups: Struct of 2 fields
  index, books_l_2_tbt_elp_channel_event_message_bids_groups = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message_bids_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Books L 2 Tbt Elp Channel Event Message
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_elp_channel_event_message, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Books L 2 Tbt Exponent Update Event Message

okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_exponent_update_event_message = {}

-- Size: Books L 2 Tbt Exponent Update Event Message
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_exponent_update_event_message.size =
  okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.size + 
  okx_okxdigital_marketdata_sbe_v1_0.ts_us.size + 
  okx_okxdigital_marketdata_sbe_v1_0.out_time.size + 
  okx_okxdigital_marketdata_sbe_v1_0.seq_id.size + 
  okx_okxdigital_marketdata_sbe_v1_0.prev_seq_id.size + 
  okx_okxdigital_marketdata_sbe_v1_0.px_exponent.size + 
  okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.size

-- Display: Books L 2 Tbt Exponent Update Event Message
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_exponent_update_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Books L 2 Tbt Exponent Update Event Message
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_exponent_update_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Inst Id Code: int64
  index, inst_id_code = okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.dissect(buffer, index, packet, parent)

  -- Ts Us: int64
  index, ts_us = okx_okxdigital_marketdata_sbe_v1_0.ts_us.dissect(buffer, index, packet, parent)

  -- Out Time: int64
  index, out_time = okx_okxdigital_marketdata_sbe_v1_0.out_time.dissect(buffer, index, packet, parent)

  -- Seq Id: int64
  index, seq_id = okx_okxdigital_marketdata_sbe_v1_0.seq_id.dissect(buffer, index, packet, parent)

  -- Prev Seq Id: int64
  index, prev_seq_id = okx_okxdigital_marketdata_sbe_v1_0.prev_seq_id.dissect(buffer, index, packet, parent)

  -- Px Exponent: int8
  index, px_exponent = okx_okxdigital_marketdata_sbe_v1_0.px_exponent.dissect(buffer, index, packet, parent)

  -- Sz Exponent: int8
  index, sz_exponent = okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Books L 2 Tbt Exponent Update Event Message
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_exponent_update_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_exponent_update_event_message, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_exponent_update_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_exponent_update_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_exponent_update_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Books L 2 Tbt Channel Event Message Bids Group: bids

okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_bids_group = {}

-- Size: Books L 2 Tbt Channel Event Message Bids Group
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_bids_group.size =
  okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.size + 
  okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.size + 
  okx_okxdigital_marketdata_sbe_v1_0.ord_count.size

-- Display: Books L 2 Tbt Channel Event Message Bids Group
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_bids_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Books L 2 Tbt Channel Event Message Bids Group
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_bids_group.fields = function(buffer, offset, packet, parent, books_l_2_tbt_channel_event_message_bids_group_index)
  local index = offset

  -- Implicit Books L 2 Tbt Channel Event Message Bids Group Index
  if books_l_2_tbt_channel_event_message_bids_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_channel_event_message_bids_group_index, books_l_2_tbt_channel_event_message_bids_group_index)
    tree.set_generated(iteration)
  end

  -- Px Mantissa: int64
  index, px_mantissa = okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.dissect(buffer, index, packet, parent)

  -- Sz Mantissa: int64
  index, sz_mantissa = okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.dissect(buffer, index, packet, parent)

  -- Ord Count: int32
  index, ord_count = okx_okxdigital_marketdata_sbe_v1_0.ord_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Books L 2 Tbt Channel Event Message Bids Group
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_bids_group.dissect = function(buffer, offset, packet, parent, books_l_2_tbt_channel_event_message_bids_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_channel_event_message_bids_group, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_bids_group.fields(buffer, offset, packet, parent, books_l_2_tbt_channel_event_message_bids_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_bids_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_bids_group.fields(buffer, offset, packet, parent, books_l_2_tbt_channel_event_message_bids_group_index)
  end
end

-- ***********************************************************************
-- Books L 2 Tbt Channel Event Message Bids Groups: bids Block

okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_bids_groups = {}

-- Calculate size of: Books L 2 Tbt Channel Event Message Bids Groups
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_bids_groups.size = function(buffer, offset)
  local index = 0

  index = index + okx_okxdigital_marketdata_sbe_v1_0.group_size_16_encoding.size

  -- Calculate field size from count
  local books_l_2_tbt_channel_event_message_bids_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + books_l_2_tbt_channel_event_message_bids_group_count * 20

  return index
end

-- Display: Books L 2 Tbt Channel Event Message Bids Groups
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_bids_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Books L 2 Tbt Channel Event Message Bids Groups
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_bids_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size 16 Encoding: Struct of 2 fields
  index, group_size_16_encoding = okx_okxdigital_marketdata_sbe_v1_0.group_size_16_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Books L 2 Tbt Channel Event Message Bids Group
  for books_l_2_tbt_channel_event_message_bids_group_index = 1, num_in_group do
    index, books_l_2_tbt_channel_event_message_bids_group = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_bids_group.dissect(buffer, index, packet, parent, books_l_2_tbt_channel_event_message_bids_group_index)
  end

  return index
end

-- Dissect: Books L 2 Tbt Channel Event Message Bids Groups
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_bids_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_channel_event_message_bids_groups, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_bids_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_bids_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_bids_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Books L 2 Tbt Channel Event Message Asks Group: asks

okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_asks_group = {}

-- Size: Books L 2 Tbt Channel Event Message Asks Group
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_asks_group.size =
  okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.size + 
  okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.size + 
  okx_okxdigital_marketdata_sbe_v1_0.ord_count.size

-- Display: Books L 2 Tbt Channel Event Message Asks Group
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_asks_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Books L 2 Tbt Channel Event Message Asks Group
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_asks_group.fields = function(buffer, offset, packet, parent, books_l_2_tbt_channel_event_message_asks_group_index)
  local index = offset

  -- Implicit Books L 2 Tbt Channel Event Message Asks Group Index
  if books_l_2_tbt_channel_event_message_asks_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_channel_event_message_asks_group_index, books_l_2_tbt_channel_event_message_asks_group_index)
    tree.set_generated(iteration)
  end

  -- Px Mantissa: int64
  index, px_mantissa = okx_okxdigital_marketdata_sbe_v1_0.px_mantissa.dissect(buffer, index, packet, parent)

  -- Sz Mantissa: int64
  index, sz_mantissa = okx_okxdigital_marketdata_sbe_v1_0.sz_mantissa.dissect(buffer, index, packet, parent)

  -- Ord Count: int32
  index, ord_count = okx_okxdigital_marketdata_sbe_v1_0.ord_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Books L 2 Tbt Channel Event Message Asks Group
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_asks_group.dissect = function(buffer, offset, packet, parent, books_l_2_tbt_channel_event_message_asks_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_channel_event_message_asks_group, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_asks_group.fields(buffer, offset, packet, parent, books_l_2_tbt_channel_event_message_asks_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_asks_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_asks_group.fields(buffer, offset, packet, parent, books_l_2_tbt_channel_event_message_asks_group_index)
  end
end

-- ***********************************************************************
-- Books L 2 Tbt Channel Event Message Asks Groups: asks Block

okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_asks_groups = {}

-- Calculate size of: Books L 2 Tbt Channel Event Message Asks Groups
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_asks_groups.size = function(buffer, offset)
  local index = 0

  index = index + okx_okxdigital_marketdata_sbe_v1_0.group_size_16_encoding.size

  -- Calculate field size from count
  local books_l_2_tbt_channel_event_message_asks_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + books_l_2_tbt_channel_event_message_asks_group_count * 20

  return index
end

-- Display: Books L 2 Tbt Channel Event Message Asks Groups
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_asks_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Books L 2 Tbt Channel Event Message Asks Groups
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_asks_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size 16 Encoding: Struct of 2 fields
  index, group_size_16_encoding = okx_okxdigital_marketdata_sbe_v1_0.group_size_16_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Books L 2 Tbt Channel Event Message Asks Group
  for books_l_2_tbt_channel_event_message_asks_group_index = 1, num_in_group do
    index, books_l_2_tbt_channel_event_message_asks_group = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_asks_group.dissect(buffer, index, packet, parent, books_l_2_tbt_channel_event_message_asks_group_index)
  end

  return index
end

-- Dissect: Books L 2 Tbt Channel Event Message Asks Groups
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_asks_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_channel_event_message_asks_groups, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_asks_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_asks_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_asks_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Books L 2 Tbt Channel Event Message

okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message = {}

-- Calculate size of: Books L 2 Tbt Channel Event Message
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message.size = function(buffer, offset)
  local index = 0

  index = index + okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.size

  index = index + okx_okxdigital_marketdata_sbe_v1_0.ts_us.size

  index = index + okx_okxdigital_marketdata_sbe_v1_0.out_time.size

  index = index + okx_okxdigital_marketdata_sbe_v1_0.seq_id.size

  index = index + okx_okxdigital_marketdata_sbe_v1_0.prev_seq_id.size

  index = index + okx_okxdigital_marketdata_sbe_v1_0.px_exponent.size

  index = index + okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.size

  index = index + okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_asks_groups.size(buffer, offset + index)

  index = index + okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_bids_groups.size(buffer, offset + index)

  return index
end

-- Display: Books L 2 Tbt Channel Event Message
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Books L 2 Tbt Channel Event Message
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Inst Id Code: int64
  index, inst_id_code = okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.dissect(buffer, index, packet, parent)

  -- Ts Us: int64
  index, ts_us = okx_okxdigital_marketdata_sbe_v1_0.ts_us.dissect(buffer, index, packet, parent)

  -- Out Time: int64
  index, out_time = okx_okxdigital_marketdata_sbe_v1_0.out_time.dissect(buffer, index, packet, parent)

  -- Seq Id: int64
  index, seq_id = okx_okxdigital_marketdata_sbe_v1_0.seq_id.dissect(buffer, index, packet, parent)

  -- Prev Seq Id: int64
  index, prev_seq_id = okx_okxdigital_marketdata_sbe_v1_0.prev_seq_id.dissect(buffer, index, packet, parent)

  -- Px Exponent: int8
  index, px_exponent = okx_okxdigital_marketdata_sbe_v1_0.px_exponent.dissect(buffer, index, packet, parent)

  -- Sz Exponent: int8
  index, sz_exponent = okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.dissect(buffer, index, packet, parent)

  -- Books L 2 Tbt Channel Event Message Asks Groups: Struct of 2 fields
  index, books_l_2_tbt_channel_event_message_asks_groups = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_asks_groups.dissect(buffer, index, packet, parent)

  -- Books L 2 Tbt Channel Event Message Bids Groups: Struct of 2 fields
  index, books_l_2_tbt_channel_event_message_bids_groups = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message_bids_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Books L 2 Tbt Channel Event Message
okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.books_l_2_tbt_channel_event_message, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bbo Tbt Channel Event Message

okx_okxdigital_marketdata_sbe_v1_0.bbo_tbt_channel_event_message = {}

-- Size: Bbo Tbt Channel Event Message
okx_okxdigital_marketdata_sbe_v1_0.bbo_tbt_channel_event_message.size =
  okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.size + 
  okx_okxdigital_marketdata_sbe_v1_0.ts_us.size + 
  okx_okxdigital_marketdata_sbe_v1_0.out_time.size + 
  okx_okxdigital_marketdata_sbe_v1_0.seq_id.size + 
  okx_okxdigital_marketdata_sbe_v1_0.ask_px_mantissa.size + 
  okx_okxdigital_marketdata_sbe_v1_0.ask_sz_mantissa.size + 
  okx_okxdigital_marketdata_sbe_v1_0.bid_px_mantissa.size + 
  okx_okxdigital_marketdata_sbe_v1_0.bid_sz_mantissa.size + 
  okx_okxdigital_marketdata_sbe_v1_0.ask_ord_count.size + 
  okx_okxdigital_marketdata_sbe_v1_0.bid_ord_count.size + 
  okx_okxdigital_marketdata_sbe_v1_0.px_exponent.size + 
  okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.size

-- Display: Bbo Tbt Channel Event Message
okx_okxdigital_marketdata_sbe_v1_0.bbo_tbt_channel_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bbo Tbt Channel Event Message
okx_okxdigital_marketdata_sbe_v1_0.bbo_tbt_channel_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Inst Id Code: int64
  index, inst_id_code = okx_okxdigital_marketdata_sbe_v1_0.inst_id_code.dissect(buffer, index, packet, parent)

  -- Ts Us: int64
  index, ts_us = okx_okxdigital_marketdata_sbe_v1_0.ts_us.dissect(buffer, index, packet, parent)

  -- Out Time: int64
  index, out_time = okx_okxdigital_marketdata_sbe_v1_0.out_time.dissect(buffer, index, packet, parent)

  -- Seq Id: int64
  index, seq_id = okx_okxdigital_marketdata_sbe_v1_0.seq_id.dissect(buffer, index, packet, parent)

  -- Ask Px Mantissa: int64
  index, ask_px_mantissa = okx_okxdigital_marketdata_sbe_v1_0.ask_px_mantissa.dissect(buffer, index, packet, parent)

  -- Ask Sz Mantissa: int64
  index, ask_sz_mantissa = okx_okxdigital_marketdata_sbe_v1_0.ask_sz_mantissa.dissect(buffer, index, packet, parent)

  -- Bid Px Mantissa: int64
  index, bid_px_mantissa = okx_okxdigital_marketdata_sbe_v1_0.bid_px_mantissa.dissect(buffer, index, packet, parent)

  -- Bid Sz Mantissa: int64
  index, bid_sz_mantissa = okx_okxdigital_marketdata_sbe_v1_0.bid_sz_mantissa.dissect(buffer, index, packet, parent)

  -- Ask Ord Count: int32
  index, ask_ord_count = okx_okxdigital_marketdata_sbe_v1_0.ask_ord_count.dissect(buffer, index, packet, parent)

  -- Bid Ord Count: int32
  index, bid_ord_count = okx_okxdigital_marketdata_sbe_v1_0.bid_ord_count.dissect(buffer, index, packet, parent)

  -- Px Exponent: int8
  index, px_exponent = okx_okxdigital_marketdata_sbe_v1_0.px_exponent.dissect(buffer, index, packet, parent)

  -- Sz Exponent: int8
  index, sz_exponent = okx_okxdigital_marketdata_sbe_v1_0.sz_exponent.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bbo Tbt Channel Event Message
okx_okxdigital_marketdata_sbe_v1_0.bbo_tbt_channel_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.bbo_tbt_channel_event_message, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.bbo_tbt_channel_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.bbo_tbt_channel_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.bbo_tbt_channel_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

okx_okxdigital_marketdata_sbe_v1_0.payload = {}

-- Dispatch: Payload
okx_okxdigital_marketdata_sbe_v1_0.payload.dispatch = {
  [1000] = okx_okxdigital_marketdata_sbe_v1_0.bbo_tbt_channel_event_message.dissect,
  [1001] = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_channel_event_message.dissect,
  [1002] = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_exponent_update_event_message.dissect,
  [1003] = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_channel_event_message.dissect,
  [1004] = okx_okxdigital_marketdata_sbe_v1_0.books_l_2_tbt_elp_exponent_update_event_message.dissect,
  [1005] = okx_okxdigital_marketdata_sbe_v1_0.trades_channel_event_message.dissect,
  [1006] = okx_okxdigital_marketdata_sbe_v1_0.snapshot_depth_response_event_message.dissect,
}

-- Dissect: Payload
okx_okxdigital_marketdata_sbe_v1_0.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = okx_okxdigital_marketdata_sbe_v1_0.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Okx Sbe message header — block length, template id, schema id and version of the
-- message root

okx_okxdigital_marketdata_sbe_v1_0.message_header = {}

-- Size: Message Header
okx_okxdigital_marketdata_sbe_v1_0.message_header.size =
  okx_okxdigital_marketdata_sbe_v1_0.block_length.size + 
  okx_okxdigital_marketdata_sbe_v1_0.template_id.size + 
  okx_okxdigital_marketdata_sbe_v1_0.schema_id.size + 
  okx_okxdigital_marketdata_sbe_v1_0.version.size

-- Display: Message Header
okx_okxdigital_marketdata_sbe_v1_0.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
okx_okxdigital_marketdata_sbe_v1_0.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = okx_okxdigital_marketdata_sbe_v1_0.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = okx_okxdigital_marketdata_sbe_v1_0.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: uint16
  index, schema_id = okx_okxdigital_marketdata_sbe_v1_0.schema_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = okx_okxdigital_marketdata_sbe_v1_0.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
okx_okxdigital_marketdata_sbe_v1_0.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.message_header, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sbe Message: Okx Sbe message

okx_okxdigital_marketdata_sbe_v1_0.sbe_message = {}

-- Calculate size of: Sbe Message
okx_okxdigital_marketdata_sbe_v1_0.sbe_message.size = function(buffer, offset)
  local index = 0

  index = index + okx_okxdigital_marketdata_sbe_v1_0.message_header.size

  -- Calculate runtime size of Payload field
  local payload_offset = offset + index
  local payload_type = buffer(payload_offset - 6, 2):le_uint()
  index = index + okx_okxdigital_marketdata_sbe_v1_0.payload.size(buffer, payload_offset, payload_type)

  return index
end

-- Display: Sbe Message
okx_okxdigital_marketdata_sbe_v1_0.sbe_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Message
okx_okxdigital_marketdata_sbe_v1_0.sbe_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 4 fields
  index, message_header = okx_okxdigital_marketdata_sbe_v1_0.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Payload: Runtime Type with 7 branches
  index = okx_okxdigital_marketdata_sbe_v1_0.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Sbe Message
okx_okxdigital_marketdata_sbe_v1_0.sbe_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0.fields.sbe_message, buffer(offset, 0))
    local index = okx_okxdigital_marketdata_sbe_v1_0.sbe_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = okx_okxdigital_marketdata_sbe_v1_0.sbe_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return okx_okxdigital_marketdata_sbe_v1_0.sbe_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Frame: Okx WebSocket binary frame payload: one Sbe message

okx_okxdigital_marketdata_sbe_v1_0.frame = {}

-- Verify required size of WebSocket packet
okx_okxdigital_marketdata_sbe_v1_0.frame.requiredsize = function(buffer)
  return buffer:len() >= okx_okxdigital_marketdata_sbe_v1_0.message_header.size
end

-- Dissect Frame
okx_okxdigital_marketdata_sbe_v1_0.frame.dissect = function(buffer, packet, parent)
  local index = 0

  -- Sbe Message: Struct of 2 fields
  index, sbe_message = okx_okxdigital_marketdata_sbe_v1_0.sbe_message.dissect(buffer, index, packet, parent)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_okx_okxdigital_marketdata_sbe_v1_0.init()
end

-- Dissector for Okx OkxDigital MarketData Sbe 1.0
function omi_okx_okxdigital_marketdata_sbe_v1_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_okx_okxdigital_marketdata_sbe_v1_0.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_okx_okxdigital_marketdata_sbe_v1_0, buffer(), omi_okx_okxdigital_marketdata_sbe_v1_0.description, "("..buffer:len().." Bytes)")
  return okx_okxdigital_marketdata_sbe_v1_0.frame.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Frame: would its message dispatch accept this frame?
okx_okxdigital_marketdata_sbe_v1_0.frame.fingerprint = function(buffer)
  if buffer:len() < 4 then
    return false
  end

  local template_id = buffer(2, 2):le_uint()

  -- Bbo Tbt Channel Event Message
  if template_id == 1000 then
    return true
  end

  -- Books L 2 Tbt Channel Event Message
  if template_id == 1001 then
    return true
  end

  -- Books L 2 Tbt Exponent Update Event Message
  if template_id == 1002 then
    return true
  end

  -- Books L 2 Tbt Elp Channel Event Message
  if template_id == 1003 then
    return true
  end

  -- Books L 2 Tbt Elp Exponent Update Event Message
  if template_id == 1004 then
    return true
  end

  -- Trades Channel Event Message
  if template_id == 1005 then
    return true
  end

  -- Snapshot Depth Response Event Message
  if template_id == 1006 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Schema Id Field
okx_okxdigital_marketdata_sbe_v1_0.schema_id.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 4 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(4, 2):le_uint()

  if value == 1 then
    return true
  end

  return false
end

-- Verify Version Field
okx_okxdigital_marketdata_sbe_v1_0.version.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 6 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(6, 2):le_uint()

  if value == 0 then
    return true
  end

  return false
end

-- Dissector Heuristic for Okx OkxDigital MarketData Sbe 1.0 (WebSocket)
local function omi_okx_okxdigital_marketdata_sbe_v1_0_ws_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not okx_okxdigital_marketdata_sbe_v1_0.frame.requiredsize(buffer) then return false end

  -- Verify Schema Id
  if not okx_okxdigital_marketdata_sbe_v1_0.schema_id.verify(buffer) then return false end

  -- Verify Version
  if not okx_okxdigital_marketdata_sbe_v1_0.version.verify(buffer) then return false end

  -- Verify the frame matches this websocket frame message dispatch
  if not okx_okxdigital_marketdata_sbe_v1_0.frame.fingerprint(buffer) then return false end

  -- Protocol is valid, dissect this packet: each WebSocket message comes to the heuristic, so the conversation stays the WebSocket's
  omi_okx_okxdigital_marketdata_sbe_v1_0.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Okx OkxDigital MarketData Sbe 1.0
omi_okx_okxdigital_marketdata_sbe_v1_0:register_heuristic("ws", omi_okx_okxdigital_marketdata_sbe_v1_0_ws_heuristic)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: OKX
--   Version: 1.0
--   Date: Thursday, November 6, 2025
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
