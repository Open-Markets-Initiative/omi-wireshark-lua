-----------------------------------------------------------------------
-- OtcMarkets LinkAts ExtendedTrade Link v4.10.4 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: OTC Markets Group
--   Version: 4.10.4
--   Publication: Tuesday, June 16, 2026
--   Model: OtcMarkets.LinkAts.ExtendedTrade.Link.v4.10.4
--   Specification: OTC Markets Multicast Data Feeds v4.10.4.pdf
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

-- OtcMarkets LinkAts ExtendedTrade Link 4.10.4 Protocol
local omi_otcmarkets_linkats_extendedtrade_link_v4_10_4 = Proto("Omi.OtcMarkets.LinkAts.ExtendedTrade.Link.v4.10.4", "OtcMarkets LinkAts ExtendedTrade Link 4.10.4")

-- Protocol table
local otcmarkets_linkats_extendedtrade_link_v4_10_4 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- OtcMarkets LinkAts ExtendedTrade Link 4.10.4 Fields
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.channel_seq_num = ProtoField.new("Channel Seq Num", "otcmarkets.linkats.extendedtrade.link.v4.10.4.channelseqnum", ftypes.UINT32, nil, nil, nil, "Monotonically increasing message sequence number at the channel level.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.deprecated_utf_85 = ProtoField.new("Deprecated Utf 85", "otcmarkets.linkats.extendedtrade.link.v4.10.4.deprecatedutf85", ftypes.STRING, nil, nil, nil, "Deprecated field. Spaces will be sent in message.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.heartbeat = ProtoField.new("Heartbeat", "otcmarkets.linkats.extendedtrade.link.v4.10.4.heartbeat", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "A Heartbeat is sent if no business level message has been published for more than a second")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.irregular = ProtoField.new("Irregular", "otcmarkets.linkats.extendedtrade.link.v4.10.4.irregular", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Indicates irregular trade")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.market_close_utc = ProtoField.new("Market Close", "otcmarkets.linkats.extendedtrade.link.v4.10.4.marketclose.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Anticipated market close time in milliseconds since UTC epoch.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.market_close = ProtoField.new("Market Close", "otcmarkets.linkats.extendedtrade.link.v4.10.4.marketclose", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Anticipated market close time in milliseconds since UTC epoch.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.market_close_time_milli_utc = ProtoField.new("Market Close Time Milli", "otcmarkets.linkats.extendedtrade.link.v4.10.4.marketclosetimemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Market close time in milliseconds since UTC epoch midnight.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.market_close_time_milli = ProtoField.new("Market Close Time Milli", "otcmarkets.linkats.extendedtrade.link.v4.10.4.marketclosetimemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Market close time in milliseconds since UTC epoch midnight.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.market_msg_ct = ProtoField.new("Market Msg Ct", "otcmarkets.linkats.extendedtrade.link.v4.10.4.marketmsgct", ftypes.UINT32, nil, nil, nil, "Total day message count.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.market_open_utc = ProtoField.new("Market Open", "otcmarkets.linkats.extendedtrade.link.v4.10.4.marketopen.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Market open time in milliseconds since UTC epoch.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.market_open = ProtoField.new("Market Open", "otcmarkets.linkats.extendedtrade.link.v4.10.4.marketopen", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Market open time in milliseconds since UTC epoch.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.message_count = ProtoField.new("Message Count", "otcmarkets.linkats.extendedtrade.link.v4.10.4.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages in packet")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.message_size = ProtoField.new("Message Size", "otcmarkets.linkats.extendedtrade.link.v4.10.4.messagesize", ftypes.UINT16, nil, nil, nil, "Size of message in bytes")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.message_type = ProtoField.new("Message Type", "otcmarkets.linkats.extendedtrade.link.v4.10.4.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.packet_flag = ProtoField.new("Packet Flag", "otcmarkets.linkats.extendedtrade.link.v4.10.4.packetflag", ftypes.STRING, nil, nil, nil, "Packet Flags")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.packet_milli = ProtoField.new("Packet Milli", "otcmarkets.linkats.extendedtrade.link.v4.10.4.packetmilli", ftypes.UINT32, nil, nil, nil, "Milliseconds since local time midnight (EST/EDT)")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.packet_size = ProtoField.new("Packet Size", "otcmarkets.linkats.extendedtrade.link.v4.10.4.packetsize", ftypes.UINT16, nil, nil, nil, "Size of packet in bytes")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.replay = ProtoField.new("Replay", "otcmarkets.linkats.extendedtrade.link.v4.10.4.replay", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Packet contains replay messages")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.reserved_4 = ProtoField.new("Reserved 4", "otcmarkets.linkats.extendedtrade.link.v4.10.4.reserved4", ftypes.UINT8, nil, base.DEC, 0x3C)
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.reserved_7 = ProtoField.new("Reserved 7", "otcmarkets.linkats.extendedtrade.link.v4.10.4.reserved7", ftypes.UINT8, nil, base.DEC, 0xFE, "Reserved Trade Flag bits.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.security_id = ProtoField.new("Security Id", "otcmarkets.linkats.extendedtrade.link.v4.10.4.securityid", ftypes.UINT32, nil, nil, nil, "OTC Markets security ID.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.seq_num = ProtoField.new("Seq Num", "otcmarkets.linkats.extendedtrade.link.v4.10.4.seqnum", ftypes.UINT32, nil, nil, nil, "Channel specific Sequence number of packet")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.seq_num_reset = ProtoField.new("Seq Num Reset", "otcmarkets.linkats.extendedtrade.link.v4.10.4.seqnumreset", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "indicates that the channel sequence numbers are being reset to 1")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.spin_end_time_milli_utc = ProtoField.new("Spin End Time Milli", "otcmarkets.linkats.extendedtrade.link.v4.10.4.spinendtimemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.spin_end_time_milli = ProtoField.new("Spin End Time Milli", "otcmarkets.linkats.extendedtrade.link.v4.10.4.spinendtimemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.spin_last_seq_num = ProtoField.new("Spin Last Seq Num", "otcmarkets.linkats.extendedtrade.link.v4.10.4.spinlastseqnum", ftypes.UINT32, nil, nil, nil, "Last sequence number applied to this spin.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.spin_msg_ct = ProtoField.new("Spin Msg Ct", "otcmarkets.linkats.extendedtrade.link.v4.10.4.spinmsgct", ftypes.UINT32, nil, nil, nil, "Total number of messages in the spin.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.spin_start_time_milli_utc = ProtoField.new("Spin Start Time Milli", "otcmarkets.linkats.extendedtrade.link.v4.10.4.spinstarttimemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.spin_start_time_milli = ProtoField.new("Spin Start Time Milli", "otcmarkets.linkats.extendedtrade.link.v4.10.4.spinstarttimemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.spin_type = ProtoField.new("Spin Type", "otcmarkets.linkats.extendedtrade.link.v4.10.4.spintype", ftypes.UINT8)
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.test = ProtoField.new("Test", "otcmarkets.linkats.extendedtrade.link.v4.10.4.test", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Packet contains test messages")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.trade_action = ProtoField.new("Trade Action", "otcmarkets.linkats.extendedtrade.link.v4.10.4.tradeaction", ftypes.UINT8, nil, nil, nil, "Trade action indicator.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.trade_flags = ProtoField.new("Trade Flags", "otcmarkets.linkats.extendedtrade.link.v4.10.4.tradeflags", ftypes.UINT8, nil, nil, nil, "Trade flags. See TradeFlag definition.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.trade_id = ProtoField.new("Trade Id", "otcmarkets.linkats.extendedtrade.link.v4.10.4.tradeid", ftypes.UINT64, nil, nil, nil, "Unique Trade ID.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.trade_price = ProtoField.new("Trade Price", "otcmarkets.linkats.extendedtrade.link.v4.10.4.tradeprice", ftypes.DOUBLE, nil, nil, nil, "Trade price. Eight decimal places assumed.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.trade_size = ProtoField.new("Trade Size", "otcmarkets.linkats.extendedtrade.link.v4.10.4.tradesize", ftypes.DOUBLE, nil, nil, nil, "Number of shares. Eight decimal places assumed for fractional shares.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.trade_status = ProtoField.new("Trade Status", "otcmarkets.linkats.extendedtrade.link.v4.10.4.tradestatus", ftypes.STRING, nil, nil, nil, "Trade Status Information")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.trade_time_milli_utc = ProtoField.new("Trade Time Milli", "otcmarkets.linkats.extendedtrade.link.v4.10.4.tradetimemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Milliseconds from UTC epoch.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.trade_time_milli = ProtoField.new("Trade Time Milli", "otcmarkets.linkats.extendedtrade.link.v4.10.4.tradetimemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Milliseconds from UTC epoch.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.venue = ProtoField.new("Venue", "otcmarkets.linkats.extendedtrade.link.v4.10.4.venue", ftypes.STRING, nil, nil, nil, "Executing venue. Values: ATS, ECN, NQB.")

-- OtcMarkets LinkAts ExtendedTrade Link 4.10.4 Framing
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.message = ProtoField.new("Message", "otcmarkets.linkats.extendedtrade.link.v4.10.4.message", ftypes.STRING)
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.message_header = ProtoField.new("Message Header", "otcmarkets.linkats.extendedtrade.link.v4.10.4.messageheader", ftypes.STRING, nil, nil, nil, "Otc Udp Message Header")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.packet = ProtoField.new("Packet", "otcmarkets.linkats.extendedtrade.link.v4.10.4.packet", ftypes.STRING, nil, nil, nil, "Otc Udp Packet")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.packet_header = ProtoField.new("Packet Header", "otcmarkets.linkats.extendedtrade.link.v4.10.4.packetheader", ftypes.STRING)

-- OtcMarkets LinkAts ExtendedTrade 4.10.4 Application Messages
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.end_of_spin_message = ProtoField.new("End Of Spin Message", "otcmarkets.linkats.extendedtrade.link.v4.10.4.endofspinmessage", ftypes.STRING, nil, nil, nil, "This message appears on all channels and indicates the end of a spin message cycle.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.extended_trade_message = ProtoField.new("Extended Trade Message", "otcmarkets.linkats.extendedtrade.link.v4.10.4.extendedtrademessage", ftypes.STRING, nil, nil, nil, "Extended Trade Channel message. Created for every trade that occurs on OTC Markets OTC Link ATS, OTC Link ECN, and OTC Link NQB platforms. Differs from Trade in that TradeID is 8 bytes, and TradeSize and TradePrice are 8 bytes with 8 decimal places assumed for fractional shares.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.market_close_message = ProtoField.new("Market Close Message", "otcmarkets.linkats.extendedtrade.link.v4.10.4.marketclosemessage", ftypes.STRING, nil, nil, nil, "This message is sent out at 5 PM on all channels. The message can also be sent mid-day if a technical outage causes a temporary closure of the market.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.market_open_message = ProtoField.new("Market Open Message", "otcmarkets.linkats.extendedtrade.link.v4.10.4.marketopenmessage", ftypes.STRING, nil, nil, nil, "This message is sent out at 6 AM on all channels. The message can also be sent mid-day if a technical outage caused a temporary closure of the market.")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.start_of_spin_message = ProtoField.new("Start Of Spin Message", "otcmarkets.linkats.extendedtrade.link.v4.10.4.startofspinmessage", ftypes.STRING, nil, nil, nil, "This message appears on all channels and indicates the beginning of a spin message cycle.")

-- OtcMarkets LinkAts ExtendedTrade 4.10.4 Session Messages
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.heartbeat_packet = ProtoField.new("Heartbeat Packet", "otcmarkets.linkats.extendedtrade.link.v4.10.4.heartbeatpacket", ftypes.BYTES, nil, nil, nil, "Otc Markets heartbeat, a packet header with no messages behind it")

-- OtcMarkets LinkAts ExtendedTrade Link 4.10.4 Generated Fields
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.message_index = ProtoField.new("Message Index", "otcmarkets.linkats.extendedtrade.link.v4.10.4.messageindex", ftypes.UINT16)
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "otcmarkets.linkats.extendedtrade.link.v4.10.4.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- OtcMarkets LinkAts ExtendedTrade Link 4.10.4 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 },
  { 5, "DateTime America/New York", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
otcmarkets_linkats_extendedtrade_link_v4_10_4.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- OtcMarkets LinkAts ExtendedTrade Link 4.10.4 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register OtcMarkets LinkAts ExtendedTrade Link 4.10.4 Show Options
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.prefs.show_application_messages then
    show.application_messages = omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.prefs.show_application_messages
  end
  if show.headers ~= omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.prefs.show_headers then
    show.headers = omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.prefs.show_headers
  end
  if show.structs ~= omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.prefs.show_structs then
    show.structs = omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.prefs.show_structs
  end
  if show.indexes ~= omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.prefs.show_indexes then
    show.indexes = omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.prefs.show_indexes
  end
  if show.sequences ~= omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.prefs.show_sequences then
    show.sequences = omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.prefs.show_sequences
  end
  if otcmarkets_linkats_extendedtrade_link_v4_10_4.timestamp_format ~= omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.prefs.timestamp_format then
    otcmarkets_linkats_extendedtrade_link_v4_10_4.timestamp_format = omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.prefs.timestamp_format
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
-- OtcMarkets LinkAts ExtendedTrade Link 4.10.4 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Channel Seq Num: Monotonically increasing message sequence number at the channel level.

otcmarkets_linkats_extendedtrade_link_v4_10_4.channel_seq_num = {}

-- Size: Channel Seq Num
otcmarkets_linkats_extendedtrade_link_v4_10_4.channel_seq_num.size = 4

-- Parse: Channel Seq Num
otcmarkets_linkats_extendedtrade_link_v4_10_4.channel_seq_num.parse = TvbRange.uint

-- Display: Channel Seq Num
otcmarkets_linkats_extendedtrade_link_v4_10_4.channel_seq_num.display = function(value)
  return "Channel Seq Num: "..value
end

-- Dissect: Channel Seq Num
otcmarkets_linkats_extendedtrade_link_v4_10_4.channel_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.channel_seq_num.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.channel_seq_num.parse(range)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.channel_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.channel_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Deprecated Utf 85: Deprecated field. Spaces will be sent in message.

otcmarkets_linkats_extendedtrade_link_v4_10_4.deprecated_utf_85 = {}

-- Size: Deprecated Utf 85
otcmarkets_linkats_extendedtrade_link_v4_10_4.deprecated_utf_85.size = 5

-- Parse: Deprecated Utf 85
otcmarkets_linkats_extendedtrade_link_v4_10_4.deprecated_utf_85.parse = TvbRange.string

-- Display: Deprecated Utf 85
otcmarkets_linkats_extendedtrade_link_v4_10_4.deprecated_utf_85.display = function(value)
  return "Deprecated Utf 85: "..value
end

-- Dissect: Deprecated Utf 85
otcmarkets_linkats_extendedtrade_link_v4_10_4.deprecated_utf_85.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.deprecated_utf_85.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.deprecated_utf_85.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.deprecated_utf_85.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.deprecated_utf_85, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Close: Anticipated market close time in milliseconds since UTC epoch.

otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close = {}

-- Size: Market Close
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close.size = 8

-- Parse: Market Close
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close.parse = TvbRange.uint64

-- Dissect: Market Close
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.market_close
  if otcmarkets_linkats_extendedtrade_link_v4_10_4.timestamp_format == 3 then field = omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.market_close_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Close Time Milli: Market close time in milliseconds since UTC epoch midnight.

otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close_time_milli = {}

-- Size: Market Close Time Milli
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close_time_milli.size = 8

-- Parse: Market Close Time Milli
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close_time_milli.parse = TvbRange.uint64

-- Dissect: Market Close Time Milli
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close_time_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close_time_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close_time_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.market_close_time_milli
  if otcmarkets_linkats_extendedtrade_link_v4_10_4.timestamp_format == 3 then field = omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.market_close_time_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Msg Ct: Total day message count.

otcmarkets_linkats_extendedtrade_link_v4_10_4.market_msg_ct = {}

-- Size: Market Msg Ct
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_msg_ct.size = 4

-- Parse: Market Msg Ct
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_msg_ct.parse = TvbRange.uint

-- Display: Market Msg Ct
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_msg_ct.display = function(value)
  return "Market Msg Ct: "..value
end

-- Dissect: Market Msg Ct
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_msg_ct.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.market_msg_ct.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.market_msg_ct.parse(range)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.market_msg_ct.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.market_msg_ct, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Open: Market open time in milliseconds since UTC epoch.

otcmarkets_linkats_extendedtrade_link_v4_10_4.market_open = {}

-- Size: Market Open
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_open.size = 8

-- Parse: Market Open
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_open.parse = TvbRange.uint64

-- Dissect: Market Open
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_open.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.market_open.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.market_open.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.market_open
  if otcmarkets_linkats_extendedtrade_link_v4_10_4.timestamp_format == 3 then field = omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.market_open_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Count: Number of messages in packet

otcmarkets_linkats_extendedtrade_link_v4_10_4.message_count = {}

-- Size: Message Count
otcmarkets_linkats_extendedtrade_link_v4_10_4.message_count.size = 1

-- Parse: Message Count
otcmarkets_linkats_extendedtrade_link_v4_10_4.message_count.parse = TvbRange.uint

-- Display: Message Count
otcmarkets_linkats_extendedtrade_link_v4_10_4.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
otcmarkets_linkats_extendedtrade_link_v4_10_4.message_count.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.message_count.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.message_count.parse(range)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Size: Size of message in bytes

otcmarkets_linkats_extendedtrade_link_v4_10_4.message_size = {}

-- Size: Message Size
otcmarkets_linkats_extendedtrade_link_v4_10_4.message_size.size = 2

-- Parse: Message Size
otcmarkets_linkats_extendedtrade_link_v4_10_4.message_size.parse = TvbRange.uint

-- Display: Message Size
otcmarkets_linkats_extendedtrade_link_v4_10_4.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
otcmarkets_linkats_extendedtrade_link_v4_10_4.message_size.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.message_size.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.message_size.parse(range)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.message_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: Code identifying this message type

otcmarkets_linkats_extendedtrade_link_v4_10_4.message_type = {}

-- Size: Message Type
otcmarkets_linkats_extendedtrade_link_v4_10_4.message_type.size = 1

-- Parse: Message Type
otcmarkets_linkats_extendedtrade_link_v4_10_4.message_type.parse = TvbRange.uint

-- Display: Message Type
otcmarkets_linkats_extendedtrade_link_v4_10_4.message_type.labels = {
  [11] = "Message Type: Start Of Spin Message (11)",
  [12] = "Message Type: End Of Spin Message (12)",
  [13] = "Message Type: Market Open Message (13)",
  [14] = "Message Type: Market Close Message (14)",
  [18] = "Message Type: Extended Trade Message (18)",
}

otcmarkets_linkats_extendedtrade_link_v4_10_4.message_type.display = function(value)
  return otcmarkets_linkats_extendedtrade_link_v4_10_4.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
otcmarkets_linkats_extendedtrade_link_v4_10_4.message_type.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.message_type.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.message_type.parse(range)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Milli: Milliseconds since local time midnight (EST/EDT)

otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_milli = {}

-- Size: Packet Milli
otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_milli.size = 4

-- Parse: Packet Milli
otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_milli.parse = TvbRange.uint

-- Display: Packet Milli
otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_milli.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if otcmarkets_linkats_extendedtrade_link_v4_10_4.timestamp_format == 0 then
    return "Packet Milli: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(value / 1000)
  local milliseconds = value % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if otcmarkets_linkats_extendedtrade_link_v4_10_4.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if otcmarkets_linkats_extendedtrade_link_v4_10_4.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Packet Milli: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%03d", milliseconds).." America/New York"
      end

      local format = otcmarkets_linkats_extendedtrade_link_v4_10_4.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Packet Milli: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Packet Milli: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Packet Milli
otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_milli.parse(range)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_milli.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.packet_milli, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Size: Size of packet in bytes

otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_size = {}

-- Size: Packet Size
otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_size.size = 2

-- Parse: Packet Size
otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_size.parse = TvbRange.uint

-- Display: Packet Size
otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_size.display = function(value)
  return "Packet Size: "..value
end

-- Dissect: Packet Size
otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_size.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_size.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_size.parse(range)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.packet_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Id: OTC Markets security ID.

otcmarkets_linkats_extendedtrade_link_v4_10_4.security_id = {}

-- Size: Security Id
otcmarkets_linkats_extendedtrade_link_v4_10_4.security_id.size = 4

-- Parse: Security Id
otcmarkets_linkats_extendedtrade_link_v4_10_4.security_id.parse = TvbRange.uint

-- Display: Security Id
otcmarkets_linkats_extendedtrade_link_v4_10_4.security_id.display = function(value)
  return "Security Id: "..value
end

-- Dissect: Security Id
otcmarkets_linkats_extendedtrade_link_v4_10_4.security_id.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.security_id.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.security_id.parse(range)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.security_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seq Num: Channel specific Sequence number of packet

otcmarkets_linkats_extendedtrade_link_v4_10_4.seq_num = {}

-- Size: Seq Num
otcmarkets_linkats_extendedtrade_link_v4_10_4.seq_num.size = 4

-- Parse: Seq Num
otcmarkets_linkats_extendedtrade_link_v4_10_4.seq_num.parse = TvbRange.uint

-- Display: Seq Num
otcmarkets_linkats_extendedtrade_link_v4_10_4.seq_num.display = function(value)
  return "Seq Num: "..value
end

-- Dissect: Seq Num
otcmarkets_linkats_extendedtrade_link_v4_10_4.seq_num.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.seq_num.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.seq_num.parse(range)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Spin End Time Milli: Milliseconds since UTC epoch.

otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_end_time_milli = {}

-- Size: Spin End Time Milli
otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_end_time_milli.size = 8

-- Parse: Spin End Time Milli
otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_end_time_milli.parse = TvbRange.uint64

-- Dissect: Spin End Time Milli
otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_end_time_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_end_time_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_end_time_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.spin_end_time_milli
  if otcmarkets_linkats_extendedtrade_link_v4_10_4.timestamp_format == 3 then field = omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.spin_end_time_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Spin Last Seq Num: Last sequence number applied to this spin.

otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_last_seq_num = {}

-- Size: Spin Last Seq Num
otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_last_seq_num.size = 4

-- Parse: Spin Last Seq Num
otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_last_seq_num.parse = TvbRange.uint

-- Display: Spin Last Seq Num
otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_last_seq_num.display = function(value)
  return "Spin Last Seq Num: "..value
end

-- Dissect: Spin Last Seq Num
otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_last_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_last_seq_num.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_last_seq_num.parse(range)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_last_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.spin_last_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Spin Msg Ct: Total number of messages in the spin.

otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_msg_ct = {}

-- Size: Spin Msg Ct
otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_msg_ct.size = 4

-- Parse: Spin Msg Ct
otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_msg_ct.parse = TvbRange.uint

-- Display: Spin Msg Ct
otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_msg_ct.display = function(value)
  return "Spin Msg Ct: "..value
end

-- Dissect: Spin Msg Ct
otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_msg_ct.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_msg_ct.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_msg_ct.parse(range)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_msg_ct.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.spin_msg_ct, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Spin Start Time Milli: Milliseconds since UTC epoch.

otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_start_time_milli = {}

-- Size: Spin Start Time Milli
otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_start_time_milli.size = 8

-- Parse: Spin Start Time Milli
otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_start_time_milli.parse = TvbRange.uint64

-- Dissect: Spin Start Time Milli
otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_start_time_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_start_time_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_start_time_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.spin_start_time_milli
  if otcmarkets_linkats_extendedtrade_link_v4_10_4.timestamp_format == 3 then field = omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.spin_start_time_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Spin Type

otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_type = {}

-- Size: Spin Type
otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_type.size = 1

-- Parse: Spin Type
otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_type.parse = TvbRange.uint

-- Display: Spin Type
otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_type.labels = {
  [1] = "Spin Type: Reference (1)",
  [2] = "Spin Type: Market Data (2)",
  [3] = "Spin Type: Opening (3)",
}

otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_type.display = function(value)
  return otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_type.labels[value] or "Spin Type: Unknown("..value..")"
end

-- Dissect: Spin Type
otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_type.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_type.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_type.parse(range)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.spin_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Action: Trade action indicator.

otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_action = {}

-- Size: Trade Action
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_action.size = 1

-- Parse: Trade Action
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_action.parse = TvbRange.uint

-- Display: Trade Action
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_action.labels = {
  [2] = "Trade Action: Add (2)",
}

otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_action.display = function(value)
  return otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_action.labels[value] or "Trade Action: Unknown("..value..")"
end

-- Dissect: Trade Action
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_action.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_action.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_action.parse(range)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.trade_action, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Flags: Trade flags. See TradeFlag definition.

otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_flags = {}

-- Size: Trade Flags
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_flags.size = 1

-- Parse: Trade Flags
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_flags.parse = TvbRange.uint

-- Display: Trade Flags
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_flags.display = function(value)
  return "Trade Flags: "..value
end

-- Dissect: Trade Flags
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_flags.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_flags.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_flags.parse(range)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_flags.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.trade_flags, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Id: Unique Trade ID.

otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_id = {}

-- Size: Trade Id
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_id.size = 8

-- Parse: Trade Id
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_id.parse = TvbRange.uint64

-- Display: Trade Id
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_id.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_id.parse(range)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Price: Trade price. Eight decimal places assumed.

otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_price = {}

-- Size: Trade Price
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_price.size = 8

-- Parse: Trade Price
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_price.parse = TvbRange.uint64

-- Display: Trade Price
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Trade Price
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_price.size
  local range = buffer(offset, length)
  local raw = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_price.parse(range)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_price.translate(raw)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.trade_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Size: Number of shares. Eight decimal places assumed for fractional shares.

otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_size = {}

-- Size: Trade Size
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_size.size = 8

-- Parse: Trade Size
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_size.parse = TvbRange.uint64

-- Display: Trade Size
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_size.display = function(value)
  return "Trade Size: "..value
end

-- Translate: Trade Size
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Trade Size
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_size.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_size.size
  local range = buffer(offset, length)
  local raw = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_size.parse(range)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_size.translate(raw)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.trade_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Time Milli: Milliseconds from UTC epoch.

otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_time_milli = {}

-- Size: Trade Time Milli
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_time_milli.size = 8

-- Parse: Trade Time Milli
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_time_milli.parse = TvbRange.uint64

-- Dissect: Trade Time Milli
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_time_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_time_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_time_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.trade_time_milli
  if otcmarkets_linkats_extendedtrade_link_v4_10_4.timestamp_format == 3 then field = omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.trade_time_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Venue: Executing venue. Values: ATS, ECN, NQB.

otcmarkets_linkats_extendedtrade_link_v4_10_4.venue = {}

-- Size: Venue
otcmarkets_linkats_extendedtrade_link_v4_10_4.venue.size = 3

-- Parse: Venue
otcmarkets_linkats_extendedtrade_link_v4_10_4.venue.parse = TvbRange.string

-- Display: Venue
otcmarkets_linkats_extendedtrade_link_v4_10_4.venue.display = function(value)
  return "Venue: "..value
end

-- Dissect: Venue
otcmarkets_linkats_extendedtrade_link_v4_10_4.venue.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_extendedtrade_link_v4_10_4.venue.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.venue.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.venue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.venue, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect OtcMarkets LinkAts ExtendedTrade Link 4.10.4
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Trade Status: Trade Status Information

otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_status = {}

-- Size: Trade Status
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_status.size = 1

-- Parse: Trade Status
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_status.parse = TvbRange.le_uint

-- Display: Trade Status
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_status.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Irregular flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Irregular"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trade Status
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_status.bits = function(range, value, packet, parent)

  -- Irregular: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.irregular, range, value)

  -- Reserved 7: 7 Bit
  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.reserved_7, range, value)
end

-- Dissect: Trade Status
otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_status.dissect = function(buffer, offset, packet, parent)
  local size = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_status.size
  local range = buffer(offset, size)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_status.parse(range)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_status.display(range, value, packet, parent)
  local element = tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.trade_status, range, display)

  if show.structs then
    otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_status.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Extended Trade Message: Extended Trade Channel message. Created for every trade that occurs on
-- OTC Markets OTC Link ATS, OTC Link ECN, and OTC Link NQB platforms. Differs from Trade in that
-- TradeID is 8 bytes, and TradeSize and TradePrice are 8 bytes with 8 decimal places assumed for
-- fractional shares.

otcmarkets_linkats_extendedtrade_link_v4_10_4.extended_trade_message = {}

-- Size: Extended Trade Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.extended_trade_message.size =
  otcmarkets_linkats_extendedtrade_link_v4_10_4.channel_seq_num.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_id.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_action.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_flags.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.security_id.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_status.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.venue.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.deprecated_utf_85.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_price.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_size.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_time_milli.size

-- Display: Extended Trade Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.extended_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Extended Trade Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.extended_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_extendedtrade_link_v4_10_4.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Trade Id: Unsigned Integer
  index, trade_id = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_id.dissect(buffer, index, packet, parent)

  -- Trade Action: Unsigned Integer
  index, trade_action = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_action.dissect(buffer, index, packet, parent)

  -- Trade Flags: Unsigned Integer
  index, trade_flags = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_flags.dissect(buffer, index, packet, parent)

  -- Security Id: Unsigned Integer
  index, security_id = otcmarkets_linkats_extendedtrade_link_v4_10_4.security_id.dissect(buffer, index, packet, parent)

  -- Trade Status: Struct of 2 fields
  index, trade_status = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_status.dissect(buffer, index, packet, parent)

  -- Venue: UTF-8
  index, venue = otcmarkets_linkats_extendedtrade_link_v4_10_4.venue.dissect(buffer, index, packet, parent)

  -- Deprecated Utf 85: UTF-8
  index, deprecated_utf_85 = otcmarkets_linkats_extendedtrade_link_v4_10_4.deprecated_utf_85.dissect(buffer, index, packet, parent)

  -- Trade Price: Unsigned Integer
  index, trade_price = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Size: Unsigned Integer
  index, trade_size = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_size.dissect(buffer, index, packet, parent)

  -- Trade Time Milli: Unsigned Integer
  index, trade_time_milli = otcmarkets_linkats_extendedtrade_link_v4_10_4.trade_time_milli.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Extended Trade Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.extended_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.extended_trade_message, buffer(offset, 0))
    local index = otcmarkets_linkats_extendedtrade_link_v4_10_4.extended_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.extended_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_extendedtrade_link_v4_10_4.extended_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Close Message: This message is sent out at 5 PM on all channels. The message can also be
-- sent mid-day if a technical outage causes a temporary closure of the market.

otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close_message = {}

-- Size: Market Close Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close_message.size =
  otcmarkets_linkats_extendedtrade_link_v4_10_4.channel_seq_num.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close_time_milli.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.market_msg_ct.size

-- Display: Market Close Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Close Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_extendedtrade_link_v4_10_4.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Market Close Time Milli: Unsigned Integer
  index, market_close_time_milli = otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close_time_milli.dissect(buffer, index, packet, parent)

  -- Market Msg Ct: Unsigned Integer
  index, market_msg_ct = otcmarkets_linkats_extendedtrade_link_v4_10_4.market_msg_ct.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Close Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.market_close_message, buffer(offset, 0))
    local index = otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Open Message: This message is sent out at 6 AM on all channels. The message can also be
-- sent mid-day if a technical outage caused a temporary closure of the market.

otcmarkets_linkats_extendedtrade_link_v4_10_4.market_open_message = {}

-- Size: Market Open Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_open_message.size =
  otcmarkets_linkats_extendedtrade_link_v4_10_4.channel_seq_num.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.market_open.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close.size

-- Display: Market Open Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_open_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Open Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_open_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_extendedtrade_link_v4_10_4.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Market Open: Unsigned Integer
  index, market_open = otcmarkets_linkats_extendedtrade_link_v4_10_4.market_open.dissect(buffer, index, packet, parent)

  -- Market Close: Unsigned Integer
  index, market_close = otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Open Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.market_open_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.market_open_message, buffer(offset, 0))
    local index = otcmarkets_linkats_extendedtrade_link_v4_10_4.market_open_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.market_open_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_extendedtrade_link_v4_10_4.market_open_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- End Of Spin Message: This message appears on all channels and indicates the end of a spin message
-- cycle.

otcmarkets_linkats_extendedtrade_link_v4_10_4.end_of_spin_message = {}

-- Size: End Of Spin Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.end_of_spin_message.size =
  otcmarkets_linkats_extendedtrade_link_v4_10_4.channel_seq_num.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_type.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_msg_ct.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_end_time_milli.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_last_seq_num.size

-- Display: End Of Spin Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.end_of_spin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Spin Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.end_of_spin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_extendedtrade_link_v4_10_4.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Spin Type: Unsigned Byte
  index, spin_type = otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_type.dissect(buffer, index, packet, parent)

  -- Spin Msg Ct: Unsigned Integer
  index, spin_msg_ct = otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_msg_ct.dissect(buffer, index, packet, parent)

  -- Spin End Time Milli: Unsigned Integer
  index, spin_end_time_milli = otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_end_time_milli.dissect(buffer, index, packet, parent)

  -- Spin Last Seq Num: Unsigned Integer
  index, spin_last_seq_num = otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_last_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Spin Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.end_of_spin_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.end_of_spin_message, buffer(offset, 0))
    local index = otcmarkets_linkats_extendedtrade_link_v4_10_4.end_of_spin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.end_of_spin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_extendedtrade_link_v4_10_4.end_of_spin_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Start Of Spin Message: This message appears on all channels and indicates the beginning of a spin
-- message cycle.

otcmarkets_linkats_extendedtrade_link_v4_10_4.start_of_spin_message = {}

-- Size: Start Of Spin Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.start_of_spin_message.size =
  otcmarkets_linkats_extendedtrade_link_v4_10_4.channel_seq_num.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_type.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_start_time_milli.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_last_seq_num.size

-- Display: Start Of Spin Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.start_of_spin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Spin Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.start_of_spin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_extendedtrade_link_v4_10_4.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Spin Type: Unsigned Byte
  index, spin_type = otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_type.dissect(buffer, index, packet, parent)

  -- Spin Start Time Milli: Unsigned Integer
  index, spin_start_time_milli = otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_start_time_milli.dissect(buffer, index, packet, parent)

  -- Spin Last Seq Num: Unsigned Integer
  index, spin_last_seq_num = otcmarkets_linkats_extendedtrade_link_v4_10_4.spin_last_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Spin Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.start_of_spin_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.start_of_spin_message, buffer(offset, 0))
    local index = otcmarkets_linkats_extendedtrade_link_v4_10_4.start_of_spin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.start_of_spin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_extendedtrade_link_v4_10_4.start_of_spin_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

otcmarkets_linkats_extendedtrade_link_v4_10_4.payload = {}

-- Dispatch: Payload
otcmarkets_linkats_extendedtrade_link_v4_10_4.payload.dispatch = {
  [11] = otcmarkets_linkats_extendedtrade_link_v4_10_4.start_of_spin_message.dissect,
  [12] = otcmarkets_linkats_extendedtrade_link_v4_10_4.end_of_spin_message.dissect,
  [13] = otcmarkets_linkats_extendedtrade_link_v4_10_4.market_open_message.dissect,
  [14] = otcmarkets_linkats_extendedtrade_link_v4_10_4.market_close_message.dissect,
  [18] = otcmarkets_linkats_extendedtrade_link_v4_10_4.extended_trade_message.dissect,
}

-- Dissect: Payload
otcmarkets_linkats_extendedtrade_link_v4_10_4.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = otcmarkets_linkats_extendedtrade_link_v4_10_4.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header: Otc Udp Message Header

otcmarkets_linkats_extendedtrade_link_v4_10_4.message_header = {}

-- Size: Message Header
otcmarkets_linkats_extendedtrade_link_v4_10_4.message_header.size =
  otcmarkets_linkats_extendedtrade_link_v4_10_4.message_size.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.message_type.size

-- Display: Message Header
otcmarkets_linkats_extendedtrade_link_v4_10_4.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
otcmarkets_linkats_extendedtrade_link_v4_10_4.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: 2 Byte Unsigned Fixed Width Integer
  index, message_size = otcmarkets_linkats_extendedtrade_link_v4_10_4.message_size.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 5 values
  index, message_type = otcmarkets_linkats_extendedtrade_link_v4_10_4.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
otcmarkets_linkats_extendedtrade_link_v4_10_4.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.message_header, buffer(offset, 0))
    local index = otcmarkets_linkats_extendedtrade_link_v4_10_4.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_extendedtrade_link_v4_10_4.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message

otcmarkets_linkats_extendedtrade_link_v4_10_4.message = {}

-- Read runtime size of: Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Size
  local message_size = buffer(offset, 2):uint()

  return message_size
end

-- Display: Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.message_sequence_number, UInt64.new(otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_sequence))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = otcmarkets_linkats_extendedtrade_link_v4_10_4.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 5 branches
  index = otcmarkets_linkats_extendedtrade_link_v4_10_4.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
otcmarkets_linkats_extendedtrade_link_v4_10_4.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = otcmarkets_linkats_extendedtrade_link_v4_10_4.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.message, buffer(offset, 0))
    local current = otcmarkets_linkats_extendedtrade_link_v4_10_4.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    otcmarkets_linkats_extendedtrade_link_v4_10_4.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-----------------------------------------------------------------------
-- Heartbeat Packet: Otc Markets heartbeat, a packet header with no messages behind it

otcmarkets_linkats_extendedtrade_link_v4_10_4.heartbeat_packet = {}

-- Display: Heartbeat Packet
otcmarkets_linkats_extendedtrade_link_v4_10_4.heartbeat_packet.display = function(packet, parent, length)
  return "Heartbeat Packet"
end


-- Dissect: Heartbeat Packet
otcmarkets_linkats_extendedtrade_link_v4_10_4.heartbeat_packet.dissect = function(buffer, offset, packet, parent)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.heartbeat_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Message Block: Branch

otcmarkets_linkats_extendedtrade_link_v4_10_4.message_block = {}

-- Dispatch: Message Block
otcmarkets_linkats_extendedtrade_link_v4_10_4.message_block.dispatch = {
  [1] = otcmarkets_linkats_extendedtrade_link_v4_10_4.heartbeat_packet.dissect,
}

-- Dissect: Message Block
otcmarkets_linkats_extendedtrade_link_v4_10_4.message_block.dissect = function(buffer, offset, packet, parent, packet_flag)
  local dissect = otcmarkets_linkats_extendedtrade_link_v4_10_4.message_block.dispatch[bit.band(packet_flag, 0x01)]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Size
    local message_size = buffer(offset, 2):uint()

    -- Message: Struct of 2 fields
    offset = otcmarkets_linkats_extendedtrade_link_v4_10_4.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-----------------------------------------------------------------------
-- Packet Flag: Packet Flags

otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_flag = {}

-- Size: Packet Flag
otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_flag.size = 1

-- Parse: Packet Flag
otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_flag.parse = TvbRange.le_uint

-- Display: Packet Flag
otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_flag.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Heartbeat flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Heartbeat"
  end
  -- Is Seq Num Reset flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Seq Num Reset"
  end
  -- Is Replay flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Replay"
  end
  -- Is Test flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Test"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Packet Flag
otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_flag.bits = function(range, value, packet, parent)

  -- Heartbeat: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.heartbeat, range, value)

  -- Seq Num Reset: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.seq_num_reset, range, value)

  -- Reserved 4: 4 Bit
  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.reserved_4, range, value)

  -- Replay: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.replay, range, value)

  -- Test: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.test, range, value)
end

-- Dissect: Packet Flag
otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_flag.dissect = function(buffer, offset, packet, parent)
  local size = otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_flag.size
  local range = buffer(offset, size)
  local value = otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_flag.parse(range)
  local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_flag.display(range, value, packet, parent)
  local element = tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.packet_flag, range, display)

  if show.structs then
    otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_flag.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Packet Header

otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_header = {}

-- Size: Packet Header
otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_header.size =
  otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_size.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.seq_num.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_flag.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.message_count.size + 
  otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_milli.size

-- Display: Packet Header
otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Size: 2 Byte Unsigned Fixed Width Integer
  index, packet_size = otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_size.dissect(buffer, index, packet, parent)

  -- Seq Num: 4 Byte Unsigned Fixed Width Integer
  index, seq_num = otcmarkets_linkats_extendedtrade_link_v4_10_4.seq_num.dissect(buffer, index, packet, parent)

  -- Packet Flag: Struct of 5 fields
  index, packet_flag = otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_flag.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = otcmarkets_linkats_extendedtrade_link_v4_10_4.message_count.dissect(buffer, index, packet, parent)

  -- Packet Milli: 4 Byte Unsigned Fixed Width Integer
  index, packet_milli = otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_milli.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_sequence = seq_num

  return index
end

-- Dissect: Packet Header
otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.fields.packet_header, buffer(offset, 0))
    local index = otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Otc Udp Packet

otcmarkets_linkats_extendedtrade_link_v4_10_4.packet = {}

-- Verify required size of Udp packet
otcmarkets_linkats_extendedtrade_link_v4_10_4.packet.requiredsize = function(buffer)
  return buffer:len() >= otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_header.size
end

-- Dissect Packet
otcmarkets_linkats_extendedtrade_link_v4_10_4.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = otcmarkets_linkats_extendedtrade_link_v4_10_4.packet_header.dissect(buffer, index, packet, parent)

  -- Message Block: Runtime Type with 2 branches
  index = otcmarkets_linkats_extendedtrade_link_v4_10_4.message_block.dissect(buffer, index, packet, parent, packet_flag)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.init()
end

-- Dissector for OtcMarkets LinkAts ExtendedTrade Link 4.10.4
function omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_otcmarkets_linkats_extendedtrade_link_v4_10_4, buffer(), omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.description, "("..buffer:len().." Bytes)")
  return otcmarkets_linkats_extendedtrade_link_v4_10_4.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for OtcMarkets LinkAts ExtendedTrade Link 4.10.4 (Udp)
local function omi_otcmarkets_linkats_extendedtrade_link_v4_10_4_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not otcmarkets_linkats_extendedtrade_link_v4_10_4.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_otcmarkets_linkats_extendedtrade_link_v4_10_4
  omi_otcmarkets_linkats_extendedtrade_link_v4_10_4.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for OtcMarkets LinkAts ExtendedTrade Link 4.10.4
omi_otcmarkets_linkats_extendedtrade_link_v4_10_4:register_heuristic("udp", omi_otcmarkets_linkats_extendedtrade_link_v4_10_4_udp_heuristic)

-- Register OtcMarkets LinkAts ExtendedTrade Link 4.10.4 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_otcmarkets_linkats_extendedtrade_link_v4_10_4)
