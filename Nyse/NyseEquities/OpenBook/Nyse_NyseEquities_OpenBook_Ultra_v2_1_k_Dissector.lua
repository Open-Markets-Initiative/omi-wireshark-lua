-----------------------------------------------------------------------
-- Nyse NyseEquities OpenBook Ultra v2.1.k Lua Wireshark Dissector
--
-- Protocol:
--   Organization: New York Stock Exchange
--   Version: 2.1.k
--   Since: 2.1
--   Publication: Thursday, July 25, 2024
--   Model: Nyse.NyseEquities.OpenBook.Ultra.v2.1.k
--   Specification: OpenBook_Ultra_Client_Specification.pdf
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

-- Nyse NyseEquities OpenBook Ultra 2.1.k Protocol
local omi_nyse_nyseequities_openbook_ultra_v2_1_k = Proto("Omi.Nyse.NyseEquities.OpenBook.Ultra.v2.1.k", "Nyse NyseEquities OpenBook Ultra 2.1.k")

-- Protocol table
local nyse_nyseequities_openbook_ultra_v2_1_k = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nyse NyseEquities OpenBook Ultra 2.1.k Fields
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.begin_seq_num = ProtoField.new("Begin Seq Num", "nyse.nyseequities.openbook.ultra.v2.1.k.beginseqnum", ftypes.INT32, nil, nil, nil, "The beginning sequence number of the requested range of packets to be retransmitted.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.chg_qty = ProtoField.new("Chg Qty", "nyse.nyseequities.openbook.ultra.v2.1.k.chgqty", ftypes.INT32, nil, nil, nil, "The volume of the event taking place (i.e size of the order, cancel or execution).")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.delta_price_point = ProtoField.new("Delta Price Point", "nyse.nyseequities.openbook.ultra.v2.1.k.deltapricepoint", ftypes.STRING, nil, nil, nil, "Delta Message Price Point")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.delta_size = ProtoField.new("Delta Size", "nyse.nyseequities.openbook.ultra.v2.1.k.deltasize", ftypes.INT16, nil, nil, nil, "The number of bytes in this message including this field.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.end_seq_num = ProtoField.new("End Seq Num", "nyse.nyseequities.openbook.ultra.v2.1.k.endseqnum", ftypes.INT32, nil, nil, nil, "The ending sequence number of the requested range of packets to be retransmitted.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.filler_1 = ProtoField.new("Filler 1", "nyse.nyseequities.openbook.ultra.v2.1.k.filler1", ftypes.BYTES, nil, nil, nil, "Ignore any content.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.filler_2 = ProtoField.new("Filler 2", "nyse.nyseequities.openbook.ultra.v2.1.k.filler2", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.full_price_point = ProtoField.new("Full Price Point", "nyse.nyseequities.openbook.ultra.v2.1.k.fullpricepoint", ftypes.STRING, nil, nil, nil, "Full Message Price Point")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.link_flag = ProtoField.new("Link Flag", "nyse.nyseequities.openbook.ultra.v2.1.k.linkflag", ftypes.UINT8, nil, nil, nil, "The sequence number of this packet in a refresh sequence. If RetransFlag is not 5 or 6, this field is set to 0.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.link_id_1 = ProtoField.new("Link Id 1", "nyse.nyseequities.openbook.ultra.v2.1.k.linkid1", ftypes.INT32, nil, nil, nil, "Unique ID for an execution. Correlates to the Deal ID in the gateway Execution Report msg.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.link_id_2 = ProtoField.new("Link Id 2", "nyse.nyseequities.openbook.ultra.v2.1.k.linkid2", ftypes.INT32, nil, nil, nil, "Unused. Ignore any content.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.link_id_3 = ProtoField.new("Link Id 3", "nyse.nyseequities.openbook.ultra.v2.1.k.linkid3", ftypes.INT32, nil, nil, nil, "Unused. Ignore any content.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.message_count = ProtoField.new("Message Count", "nyse.nyseequities.openbook.ultra.v2.1.k.messagecount", ftypes.UINT8, nil, nil, nil, "The number of messages following this header in the packet")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.message_type = ProtoField.new("Message Type", "nyse.nyseequities.openbook.ultra.v2.1.k.messagetype", ftypes.UINT16, nil, nil, nil, "This field identifies the type of message")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.mpv = ProtoField.new("Mpv", "nyse.nyseequities.openbook.ultra.v2.1.k.mpv", ftypes.INT16, nil, nil, nil, "The minimum price variation, also known as Tick, the minimum amount by which prices can differ.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.msg_type = ProtoField.new("Msg Type", "nyse.nyseequities.openbook.ultra.v2.1.k.msgtype", ftypes.INT16, nil, nil, nil, "Unused. Any content will be ignored.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.next_seq_number = ProtoField.new("Next Seq Number", "nyse.nyseequities.openbook.ultra.v2.1.k.nextseqnumber", ftypes.INT32, nil, nil, nil, "The sequence number that will follow in the next packet. Always = 2.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.num_orders = ProtoField.new("Num Orders", "nyse.nyseequities.openbook.ultra.v2.1.k.numorders", ftypes.INT16, nil, nil, nil, "The number of orders at this price point.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.packet_size = ProtoField.new("Packet Size", "nyse.nyseequities.openbook.ultra.v2.1.k.packetsize", ftypes.UINT16, nil, nil, nil, "The size of the packet in bytes, excluding these two bytes")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.price_numerator = ProtoField.new("Price Numerator", "nyse.nyseequities.openbook.ultra.v2.1.k.pricenumerator", ftypes.INT32, nil, nil, nil, "The price (numerator) of this price point. Use the PriceScaleCode to determine the true dollar value of the price point.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.price_scale_code = ProtoField.new("Price Scale Code", "nyse.nyseequities.openbook.ultra.v2.1.k.pricescalecode", ftypes.INT8, nil, nil, nil, "The number of digits after the decimal place in all prices for this symbol.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.product_id = ProtoField.new("Product Id", "nyse.nyseequities.openbook.ultra.v2.1.k.productid", ftypes.UINT8, nil, nil, nil, "Product identifier")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.quote_condition = ProtoField.new("Quote Condition", "nyse.nyseequities.openbook.ultra.v2.1.k.quotecondition", ftypes.STRING, nil, nil, nil, "The current quote condition for the symbol.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.reason_code = ProtoField.new("Reason Code", "nyse.nyseequities.openbook.ultra.v2.1.k.reasoncode", ftypes.STRING, nil, nil, nil, "This field identifies why the volume at the price point was modified.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.reject_reason = ProtoField.new("Reject Reason", "nyse.nyseequities.openbook.ultra.v2.1.k.rejectreason", ftypes.STRING, nil, nil, nil, "The reason why the request was rejected.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.retransmission_flag = ProtoField.new("Retransmission Flag", "nyse.nyseequities.openbook.ultra.v2.1.k.retransmissionflag", ftypes.UINT8, nil, nil, nil, "Indicates whether this packet contains original, retransmitted, or refresh message")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.sequence_number = ProtoField.new("Sequence Number", "nyse.nyseequities.openbook.ultra.v2.1.k.sequencenumber", ftypes.UINT32, nil, nil, nil, "The packet sequence number. Incremented by 1 for each packet published in this channel except heartbeat packets.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.side = ProtoField.new("Side", "nyse.nyseequities.openbook.ultra.v2.1.k.side", ftypes.STRING, nil, nil, nil, "The side of the order, Buy vs Sell.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.source_id = ProtoField.new("Source Id", "nyse.nyseequities.openbook.ultra.v2.1.k.sourceid", ftypes.STRING, nil, nil, nil, "The ID of the client that sent the request, left justified and null padded.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.source_seq_num = ProtoField.new("Source Seq Num", "nyse.nyseequities.openbook.ultra.v2.1.k.sourceseqnum", ftypes.INT32, nil, nil, nil, "The sequence number assigned by the client to the original request. It is returned by NYSE in this message for the client's identification purposes.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.source_session_id = ProtoField.new("Source Session Id", "nyse.nyseequities.openbook.ultra.v2.1.k.sourcesessionid", ftypes.INT8, nil, nil, nil, "Unused. Ignore any content.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.source_time = ProtoField.new("Source Time", "nyse.nyseequities.openbook.ultra.v2.1.k.sourcetime", ftypes.INT32, nil, nil, nil, "The time the event occurred in the matching engine, in milliseconds since midnight.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.source_time_micro_secs = ProtoField.new("Source Time Micro Secs", "nyse.nyseequities.openbook.ultra.v2.1.k.sourcetimemicrosecs", ftypes.INT16, nil, nil, nil, "The number of microseconds that have elapsed within the millisecond published in the SourceTime field.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.status = ProtoField.new("Status", "nyse.nyseequities.openbook.ultra.v2.1.k.status", ftypes.STRING, nil, nil, nil, "Status of the request.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.symbol_11 = ProtoField.new("Symbol 11", "nyse.nyseequities.openbook.ultra.v2.1.k.symbol11", ftypes.STRING, nil, nil, nil, "The stock symbol in NYSE Symbology, right-padded with NULLs.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.symbol_16 = ProtoField.new("Symbol 16", "nyse.nyseequities.openbook.ultra.v2.1.k.symbol16", ftypes.STRING, nil, nil, nil, "A sequence of characters representing the symbol, padded with NULLs.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.symbol_index = ProtoField.new("Symbol Index", "nyse.nyseequities.openbook.ultra.v2.1.k.symbolindex", ftypes.INT32, nil, nil, nil, "The ID (from the last Full Refresh Update) of the symbol for which information is requested. 0 = Requesting all symbols in this channel.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.symbol_index_mapping_response_messages = ProtoField.new("Symbol Index Mapping Response Messages", "nyse.nyseequities.openbook.ultra.v2.1.k.symbolindexmappingresponsemessages", ftypes.STRING)
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.symbol_seq_num = ProtoField.new("Symbol Seq Num", "nyse.nyseequities.openbook.ultra.v2.1.k.symbolseqnum", ftypes.INT32, nil, nil, nil, "The sequence number of this message in the set of all messages for this symbol.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.timestamp = ProtoField.new("Timestamp", "nyse.nyseequities.openbook.ultra.v2.1.k.timestamp", ftypes.UINT32, nil, nil, nil, "The time this packet was published, in milliseconds since midnight")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.trading_status = ProtoField.new("Trading Status", "nyse.nyseequities.openbook.ultra.v2.1.k.tradingstatus", ftypes.STRING, nil, nil, nil, "The current trading status of the equity.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.update_size = ProtoField.new("Update Size", "nyse.nyseequities.openbook.ultra.v2.1.k.updatesize", ftypes.INT16, nil, nil, nil, "The number of bytes in this message including this field.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.volume = ProtoField.new("Volume", "nyse.nyseequities.openbook.ultra.v2.1.k.volume", ftypes.INT32, nil, nil, nil, "The total interest quantity at this price point.")

-- Nyse NyseEquities OpenBook Ultra 2.1.k Framing
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.packet = ProtoField.new("Packet", "nyse.nyseequities.openbook.ultra.v2.1.k.packet", ftypes.STRING, nil, nil, nil, "Ultra Udp Packet")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.packet_header = ProtoField.new("Packet Header", "nyse.nyseequities.openbook.ultra.v2.1.k.packetheader", ftypes.STRING, nil, nil, nil, "OpenBook Ultra packet header")

-- Nyse NyseEquities OpenBook 2.1.k Application Messages
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.book_refresh_request_message = ProtoField.new("Book Refresh Request Message", "nyse.nyseequities.openbook.ultra.v2.1.k.bookrefreshrequestmessage", ftypes.STRING, nil, nil, nil, "This message is sent by clients requesting a full book refresh.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.delta_update_message = ProtoField.new("Delta Update Message", "nyse.nyseequities.openbook.ultra.v2.1.k.deltaupdatemessage", ftypes.STRING, nil, nil, nil, "A Delta Update message is published in response to events that occur in the book such as interest being added, executions, cancellations and interest routed to a different market.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.delta_update_message_body = ProtoField.new("Delta Update Message Body", "nyse.nyseequities.openbook.ultra.v2.1.k.deltaupdatemessagebody", ftypes.STRING, nil, nil, nil, "A Delta Update message is published in response to events that occur in the book such as interest being added, executions, cancellations and interest routed to a different market.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.delta_update_messages = ProtoField.new("Delta Update Messages", "nyse.nyseequities.openbook.ultra.v2.1.k.deltaupdatemessages", ftypes.STRING, nil, nil, nil, "A Delta Update message is published in response to events that occur in the book such as interest being added, executions, cancellations and interest routed to a different market.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.extended_book_refresh_request_message = ProtoField.new("Extended Book Refresh Request Message", "nyse.nyseequities.openbook.ultra.v2.1.k.extendedbookrefreshrequestmessage", ftypes.STRING, nil, nil, nil, "The Extended Book Refresh Request message allows the client to request a refresh by symbol index as opposed to symbol, and to request a refresh of all symbols in a channel.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.full_update_message = ProtoField.new("Full Update Message", "nyse.nyseequities.openbook.ultra.v2.1.k.fullupdatemessage", ftypes.STRING, nil, nil, nil, "This message contains the complete order book for a single symbol, with all price points, an aggregated quantity at each price point and symbol mapping information.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.full_update_message_body = ProtoField.new("Full Update Message Body", "nyse.nyseequities.openbook.ultra.v2.1.k.fullupdatemessagebody", ftypes.STRING, nil, nil, nil, "This message contains the complete order book for a single symbol, with all price points, an aggregated quantity at each price point and symbol mapping information.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.full_update_messages = ProtoField.new("Full Update Messages", "nyse.nyseequities.openbook.ultra.v2.1.k.fullupdatemessages", ftypes.STRING, nil, nil, nil, "This message contains the complete order book for a single symbol, with all price points, an aggregated quantity at each price point and symbol mapping information.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "nyse.nyseequities.openbook.ultra.v2.1.k.heartbeatmessage", ftypes.BYTES, nil, nil, nil, "Ultra heartbeat message.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.heartbeat_response_message = ProtoField.new("Heartbeat Response Message", "nyse.nyseequities.openbook.ultra.v2.1.k.heartbeatresponsemessage", ftypes.STRING, nil, nil, nil, "Clients that remain connected to the Request server intraday must respond within 120 seconds to any heartbeat received with a single message of this type in its own packet.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.heartbeat_subscription_message = ProtoField.new("Heartbeat Subscription Message", "nyse.nyseequities.openbook.ultra.v2.1.k.heartbeatsubscriptionmessage", ftypes.BYTES, nil, nil, nil, "Heartbeat Subscription message.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.request_response_message = ProtoField.new("Request Response Message", "nyse.nyseequities.openbook.ultra.v2.1.k.requestresponsemessage", ftypes.STRING, nil, nil, nil, "This message will be sent immediately via TCP/IP in response to the client's request for a retransmission, refresh, or Symbol Index information.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.retransmission_request_message = ProtoField.new("Retransmission Request Message", "nyse.nyseequities.openbook.ultra.v2.1.k.retransmissionrequestmessage", ftypes.STRING, nil, nil, nil, "This message is sent by clients to request a retransmission of missed packets.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.sequence_number_reset_message = ProtoField.new("Sequence Number Reset Message", "nyse.nyseequities.openbook.ultra.v2.1.k.sequencenumberresetmessage", ftypes.STRING, nil, nil, nil, "This message is sent to reset the Packet Sequence Number.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.symbol_index_mapping_request_message = ProtoField.new("Symbol Index Mapping Request Message", "nyse.nyseequities.openbook.ultra.v2.1.k.symbolindexmappingrequestmessage", ftypes.STRING, nil, nil, nil, "This message is sent by clients requesting a refresh of Symbol Index mapping information only.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.symbol_index_mapping_response_message = ProtoField.new("Symbol Index Mapping Response Message", "nyse.nyseequities.openbook.ultra.v2.1.k.symbolindexmappingresponsemessage", ftypes.STRING, nil, nil, nil, "This message is sent by the NYSE in response to a Symbol Index Request.")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.unavailable_message = ProtoField.new("Unavailable Message", "nyse.nyseequities.openbook.ultra.v2.1.k.unavailablemessage", ftypes.STRING, nil, nil, nil, "This message will be sent over the Retransmission multicast channels to inform the clients of unavailability of a range of messages for which they have requested a retransmission.")

-- Nyse NyseEquities OpenBook Ultra 2.1.k Generated Fields
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.delta_update_message_index = ProtoField.new("Delta Update Message Index", "nyse.nyseequities.openbook.ultra.v2.1.k.deltaupdatemessageindex", ftypes.UINT16)
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.full_update_message_index = ProtoField.new("Full Update Message Index", "nyse.nyseequities.openbook.ultra.v2.1.k.fullupdatemessageindex", ftypes.UINT16)
omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.symbol_index_mapping_response_message_index = ProtoField.new("Symbol Index Mapping Response Message Index", "nyse.nyseequities.openbook.ultra.v2.1.k.symbolindexmappingresponsemessageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nyse_nyseequities_openbook_ultra_v2_1_k.experts.undecoded = ProtoExpert.new("nyse.nyseequities.openbook.ultra.v2.1.k.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nyse_nyseequities_openbook_ultra_v2_1_k.experts.trailing_bytes = ProtoExpert.new("nyse.nyseequities.openbook.ultra.v2.1.k.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Nyse NyseEquities OpenBook Ultra 2.1.k Formatting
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
nyse_nyseequities_openbook_ultra_v2_1_k.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nyse NyseEquities OpenBook Ultra 2.1.k Element Dissection Options
show.application_messages = true
show.repeating_groups = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Nyse NyseEquities OpenBook Ultra 2.1.k Show Options
omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.show_application_messages then
    show.application_messages = omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.show_application_messages
  end
  if show.headers ~= omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.show_headers then
    show.headers = omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.show_headers
  end
  if show.padding ~= omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.show_padding then
    show.padding = omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.show_padding
  end
  if show.repeating_groups ~= omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.show_repeating_groups then
    show.repeating_groups = omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.show_repeating_groups
  end
  if show.structs ~= omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.show_structs then
    show.structs = omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.show_structs
  end
  if show.indexes ~= omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.show_indexes then
    show.indexes = omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.show_indexes
  end
  if nyse_nyseequities_openbook_ultra_v2_1_k.timestamp_format ~= omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.timestamp_format then
    nyse_nyseequities_openbook_ultra_v2_1_k.timestamp_format = omi_nyse_nyseequities_openbook_ultra_v2_1_k.prefs.timestamp_format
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


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Nyse NyseEquities OpenBook Ultra 2.1.k Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Begin Seq Num: The beginning sequence number of the requested range of packets to be
-- retransmitted.

nyse_nyseequities_openbook_ultra_v2_1_k.begin_seq_num = {}

-- Size: Begin Seq Num
nyse_nyseequities_openbook_ultra_v2_1_k.begin_seq_num.size = 4

-- Parse: Begin Seq Num
nyse_nyseequities_openbook_ultra_v2_1_k.begin_seq_num.parse = TvbRange.int

-- Display: Begin Seq Num
nyse_nyseequities_openbook_ultra_v2_1_k.begin_seq_num.display = function(value)
  return "Begin Seq Num: "..value
end

-- Dissect: Begin Seq Num
nyse_nyseequities_openbook_ultra_v2_1_k.begin_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.begin_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.begin_seq_num.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.begin_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.begin_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Chg Qty: The volume of the event taking place (i.e size of the order, cancel or execution).

nyse_nyseequities_openbook_ultra_v2_1_k.chg_qty = {}

-- Size: Chg Qty
nyse_nyseequities_openbook_ultra_v2_1_k.chg_qty.size = 4

-- Parse: Chg Qty
nyse_nyseequities_openbook_ultra_v2_1_k.chg_qty.parse = TvbRange.int

-- Display: Chg Qty
nyse_nyseequities_openbook_ultra_v2_1_k.chg_qty.display = function(value)
  return "Chg Qty: "..value
end

-- Dissect: Chg Qty
nyse_nyseequities_openbook_ultra_v2_1_k.chg_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.chg_qty.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.chg_qty.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.chg_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.chg_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delta Size: The number of bytes in this message including this field.

nyse_nyseequities_openbook_ultra_v2_1_k.delta_size = {}

-- Size: Delta Size
nyse_nyseequities_openbook_ultra_v2_1_k.delta_size.size = 2

-- Parse: Delta Size
nyse_nyseequities_openbook_ultra_v2_1_k.delta_size.parse = TvbRange.int

-- Display: Delta Size
nyse_nyseequities_openbook_ultra_v2_1_k.delta_size.display = function(value)
  return "Delta Size: "..value
end

-- Dissect: Delta Size
nyse_nyseequities_openbook_ultra_v2_1_k.delta_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.delta_size.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.delta_size.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.delta_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.delta_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Seq Num: The ending sequence number of the requested range of packets to be retransmitted.

nyse_nyseequities_openbook_ultra_v2_1_k.end_seq_num = {}

-- Size: End Seq Num
nyse_nyseequities_openbook_ultra_v2_1_k.end_seq_num.size = 4

-- Parse: End Seq Num
nyse_nyseequities_openbook_ultra_v2_1_k.end_seq_num.parse = TvbRange.int

-- Display: End Seq Num
nyse_nyseequities_openbook_ultra_v2_1_k.end_seq_num.display = function(value)
  return "End Seq Num: "..value
end

-- Dissect: End Seq Num
nyse_nyseequities_openbook_ultra_v2_1_k.end_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.end_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.end_seq_num.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.end_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.end_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 1: Ignore any content.

nyse_nyseequities_openbook_ultra_v2_1_k.filler_1 = {}

-- Size: Filler 1
nyse_nyseequities_openbook_ultra_v2_1_k.filler_1.size = 1

-- Parse: Filler 1
nyse_nyseequities_openbook_ultra_v2_1_k.filler_1.parse = TvbRange.bytes

-- Display: Filler 1
nyse_nyseequities_openbook_ultra_v2_1_k.filler_1.display = function(value)
  return "Filler 1: "..value
end

-- Dissect: Filler 1
nyse_nyseequities_openbook_ultra_v2_1_k.filler_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.filler_1.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.filler_1.parse(range):tohex(false, " ")
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.filler_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.filler_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 2: Reserved for future use.

nyse_nyseequities_openbook_ultra_v2_1_k.filler_2 = {}

-- Size: Filler 2
nyse_nyseequities_openbook_ultra_v2_1_k.filler_2.size = 2

-- Parse: Filler 2
nyse_nyseequities_openbook_ultra_v2_1_k.filler_2.parse = TvbRange.bytes

-- Display: Filler 2
nyse_nyseequities_openbook_ultra_v2_1_k.filler_2.display = function(value)
  return "Filler 2: "..value
end

-- Dissect: Filler 2
nyse_nyseequities_openbook_ultra_v2_1_k.filler_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.filler_2.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.filler_2.parse(range):tohex(false, " ")
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.filler_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.filler_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Link Flag: The sequence number of this packet in a refresh sequence. If RetransFlag is not 5 or
-- 6, this field is set to 0.

nyse_nyseequities_openbook_ultra_v2_1_k.link_flag = {}

-- Size: Link Flag
nyse_nyseequities_openbook_ultra_v2_1_k.link_flag.size = 1

-- Parse: Link Flag
nyse_nyseequities_openbook_ultra_v2_1_k.link_flag.parse = TvbRange.uint

-- Display: Link Flag
nyse_nyseequities_openbook_ultra_v2_1_k.link_flag.display = function(value)
  return "Link Flag: "..value
end

-- Dissect: Link Flag
nyse_nyseequities_openbook_ultra_v2_1_k.link_flag.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.link_flag.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.link_flag.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.link_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.link_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Link Id 1: Unique ID for an execution. Correlates to the Deal ID in the gateway Execution Report
-- msg.

nyse_nyseequities_openbook_ultra_v2_1_k.link_id_1 = {}

-- Size: Link Id 1
nyse_nyseequities_openbook_ultra_v2_1_k.link_id_1.size = 4

-- Parse: Link Id 1
nyse_nyseequities_openbook_ultra_v2_1_k.link_id_1.parse = TvbRange.int

-- Display: Link Id 1
nyse_nyseequities_openbook_ultra_v2_1_k.link_id_1.display = function(value)
  return "Link Id 1: "..value
end

-- Dissect: Link Id 1
nyse_nyseequities_openbook_ultra_v2_1_k.link_id_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.link_id_1.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.link_id_1.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.link_id_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.link_id_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Link Id 2: Unused. Ignore any content.

nyse_nyseequities_openbook_ultra_v2_1_k.link_id_2 = {}

-- Size: Link Id 2
nyse_nyseequities_openbook_ultra_v2_1_k.link_id_2.size = 4

-- Parse: Link Id 2
nyse_nyseequities_openbook_ultra_v2_1_k.link_id_2.parse = TvbRange.int

-- Display: Link Id 2
nyse_nyseequities_openbook_ultra_v2_1_k.link_id_2.display = function(value)
  return "Link Id 2: "..value
end

-- Dissect: Link Id 2
nyse_nyseequities_openbook_ultra_v2_1_k.link_id_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.link_id_2.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.link_id_2.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.link_id_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.link_id_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Link Id 3: Unused. Ignore any content.

nyse_nyseequities_openbook_ultra_v2_1_k.link_id_3 = {}

-- Size: Link Id 3
nyse_nyseequities_openbook_ultra_v2_1_k.link_id_3.size = 4

-- Parse: Link Id 3
nyse_nyseequities_openbook_ultra_v2_1_k.link_id_3.parse = TvbRange.int

-- Display: Link Id 3
nyse_nyseequities_openbook_ultra_v2_1_k.link_id_3.display = function(value)
  return "Link Id 3: "..value
end

-- Dissect: Link Id 3
nyse_nyseequities_openbook_ultra_v2_1_k.link_id_3.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.link_id_3.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.link_id_3.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.link_id_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.link_id_3, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Count: The number of messages following this header in the packet

nyse_nyseequities_openbook_ultra_v2_1_k.message_count = {}

-- Size: Message Count
nyse_nyseequities_openbook_ultra_v2_1_k.message_count.size = 1

-- Parse: Message Count
nyse_nyseequities_openbook_ultra_v2_1_k.message_count.parse = TvbRange.uint

-- Display: Message Count
nyse_nyseequities_openbook_ultra_v2_1_k.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nyse_nyseequities_openbook_ultra_v2_1_k.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.message_count.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.message_count.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: This field identifies the type of message

nyse_nyseequities_openbook_ultra_v2_1_k.message_type = {}

-- Size: Message Type
nyse_nyseequities_openbook_ultra_v2_1_k.message_type.size = 2

-- Parse: Message Type
nyse_nyseequities_openbook_ultra_v2_1_k.message_type.parse = TvbRange.uint

-- Display: Message Type
nyse_nyseequities_openbook_ultra_v2_1_k.message_type.labels = {
  [1] = "Message Type: Sequence Number Reset Message (1)",
  [2] = "Message Type: Heartbeat Message (2)",
  [5] = "Message Type: Unavailable Message (5)",
  [10] = "Message Type: Request Response Message (10)",
  [19] = "Message Type: Heartbeat Subscription Message (19)",
  [20] = "Message Type: Retransmission Request Message (20)",
  [22] = "Message Type: Book Refresh Request Message (22)",
  [24] = "Message Type: Heartbeat Response Message (24)",
  [27] = "Message Type: Extended Book Refresh Request Message (27)",
  [34] = "Message Type: Symbol Index Mapping Request Message (34)",
  [35] = "Message Type: Symbol Index Mapping Response Message (35)",
  [230] = "Message Type: Full Update Message (230)",
  [231] = "Message Type: Delta Update Message (231)",
}

nyse_nyseequities_openbook_ultra_v2_1_k.message_type.display = function(value)
  return nyse_nyseequities_openbook_ultra_v2_1_k.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nyse_nyseequities_openbook_ultra_v2_1_k.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.message_type.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.message_type.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mpv: The minimum price variation, also known as Tick, the minimum amount by which prices can
-- differ.

nyse_nyseequities_openbook_ultra_v2_1_k.mpv = {}

-- Size: Mpv
nyse_nyseequities_openbook_ultra_v2_1_k.mpv.size = 2

-- Parse: Mpv
nyse_nyseequities_openbook_ultra_v2_1_k.mpv.parse = TvbRange.int

-- Display: Mpv
nyse_nyseequities_openbook_ultra_v2_1_k.mpv.display = function(value)
  return "Mpv: "..value
end

-- Dissect: Mpv
nyse_nyseequities_openbook_ultra_v2_1_k.mpv.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.mpv.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.mpv.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.mpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.mpv, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Type: Unused. Any content will be ignored.

nyse_nyseequities_openbook_ultra_v2_1_k.msg_type = {}

-- Size: Msg Type
nyse_nyseequities_openbook_ultra_v2_1_k.msg_type.size = 2

-- Parse: Msg Type
nyse_nyseequities_openbook_ultra_v2_1_k.msg_type.parse = TvbRange.int

-- Display: Msg Type
nyse_nyseequities_openbook_ultra_v2_1_k.msg_type.display = function(value)
  return "Msg Type: "..value
end

-- Dissect: Msg Type
nyse_nyseequities_openbook_ultra_v2_1_k.msg_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.msg_type.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.msg_type.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.msg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.msg_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Next Seq Number: The sequence number that will follow in the next packet. Always = 2.

nyse_nyseequities_openbook_ultra_v2_1_k.next_seq_number = {}

-- Size: Next Seq Number
nyse_nyseequities_openbook_ultra_v2_1_k.next_seq_number.size = 4

-- Parse: Next Seq Number
nyse_nyseequities_openbook_ultra_v2_1_k.next_seq_number.parse = TvbRange.int

-- Display: Next Seq Number
nyse_nyseequities_openbook_ultra_v2_1_k.next_seq_number.display = function(value)
  return "Next Seq Number: "..value
end

-- Dissect: Next Seq Number
nyse_nyseequities_openbook_ultra_v2_1_k.next_seq_number.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.next_seq_number.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.next_seq_number.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.next_seq_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.next_seq_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Num Orders: The number of orders at this price point.

nyse_nyseequities_openbook_ultra_v2_1_k.num_orders = {}

-- Size: Num Orders
nyse_nyseequities_openbook_ultra_v2_1_k.num_orders.size = 2

-- Parse: Num Orders
nyse_nyseequities_openbook_ultra_v2_1_k.num_orders.parse = TvbRange.int

-- Display: Num Orders
nyse_nyseequities_openbook_ultra_v2_1_k.num_orders.display = function(value)
  return "Num Orders: "..value
end

-- Dissect: Num Orders
nyse_nyseequities_openbook_ultra_v2_1_k.num_orders.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.num_orders.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.num_orders.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.num_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.num_orders, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Size: The size of the packet in bytes, excluding these two bytes

nyse_nyseequities_openbook_ultra_v2_1_k.packet_size = {}

-- Size: Packet Size
nyse_nyseequities_openbook_ultra_v2_1_k.packet_size.size = 2

-- Parse: Packet Size
nyse_nyseequities_openbook_ultra_v2_1_k.packet_size.parse = TvbRange.uint

-- Display: Packet Size
nyse_nyseequities_openbook_ultra_v2_1_k.packet_size.display = function(value)
  return "Packet Size: "..value
end

-- Dissect: Packet Size
nyse_nyseequities_openbook_ultra_v2_1_k.packet_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.packet_size.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.packet_size.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.packet_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.packet_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Numerator: The price (numerator) of this price point. Use the PriceScaleCode to determine
-- the true dollar value of the price point.

nyse_nyseequities_openbook_ultra_v2_1_k.price_numerator = {}

-- Size: Price Numerator
nyse_nyseequities_openbook_ultra_v2_1_k.price_numerator.size = 4

-- Parse: Price Numerator
nyse_nyseequities_openbook_ultra_v2_1_k.price_numerator.parse = TvbRange.int

-- Display: Price Numerator
nyse_nyseequities_openbook_ultra_v2_1_k.price_numerator.display = function(value)
  return "Price Numerator: "..value
end

-- Dissect: Price Numerator
nyse_nyseequities_openbook_ultra_v2_1_k.price_numerator.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.price_numerator.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.price_numerator.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.price_numerator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.price_numerator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Scale Code: The number of digits after the decimal place in all prices for this symbol.

nyse_nyseequities_openbook_ultra_v2_1_k.price_scale_code = {}

-- Size: Price Scale Code
nyse_nyseequities_openbook_ultra_v2_1_k.price_scale_code.size = 1

-- Parse: Price Scale Code
nyse_nyseequities_openbook_ultra_v2_1_k.price_scale_code.parse = TvbRange.int

-- Display: Price Scale Code
nyse_nyseequities_openbook_ultra_v2_1_k.price_scale_code.display = function(value)
  return "Price Scale Code: "..value
end

-- Dissect: Price Scale Code
nyse_nyseequities_openbook_ultra_v2_1_k.price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.price_scale_code.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.price_scale_code.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.price_scale_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Id: Product identifier

nyse_nyseequities_openbook_ultra_v2_1_k.product_id = {}

-- Size: Product Id
nyse_nyseequities_openbook_ultra_v2_1_k.product_id.size = 1

-- Parse: Product Id
nyse_nyseequities_openbook_ultra_v2_1_k.product_id.parse = TvbRange.uint

-- Display: Product Id
nyse_nyseequities_openbook_ultra_v2_1_k.product_id.labels = {
  [12] = "Product Id: NYSE Openbook Ultra (12)",
  [62] = "Product Id: NYSE American Openbook Ultra (62)",
}

nyse_nyseequities_openbook_ultra_v2_1_k.product_id.display = function(value)
  return nyse_nyseequities_openbook_ultra_v2_1_k.product_id.labels[value] or "Product Id: Unknown("..value..")"
end

-- Dissect: Product Id
nyse_nyseequities_openbook_ultra_v2_1_k.product_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.product_id.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.product_id.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.product_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Condition: The current quote condition for the symbol.

nyse_nyseequities_openbook_ultra_v2_1_k.quote_condition = {}

-- Size: Quote Condition
nyse_nyseequities_openbook_ultra_v2_1_k.quote_condition.size = 1

-- Display: Quote Condition
nyse_nyseequities_openbook_ultra_v2_1_k.quote_condition.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Quote Condition: No Value"
  end

  if value == " " then
    return "Quote Condition: No Special Quote Condition (<whitespace>)"
  end
  if value == "W" then
    return "Quote Condition: Slow Quote (W)"
  end

  return "Quote Condition: Unknown("..value..")"
end

-- Dissect: Quote Condition
nyse_nyseequities_openbook_ultra_v2_1_k.quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.quote_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_openbook_ultra_v2_1_k.quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.quote_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reason Code: This field identifies why the volume at the price point was modified.

nyse_nyseequities_openbook_ultra_v2_1_k.reason_code = {}

-- Size: Reason Code
nyse_nyseequities_openbook_ultra_v2_1_k.reason_code.size = 1

-- Display: Reason Code
nyse_nyseequities_openbook_ultra_v2_1_k.reason_code.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Reason Code: No Value"
  end

  if value == "O" then
    return "Reason Code: New Orderadditional Interest Added (O)"
  end
  if value == "C" then
    return "Reason Code: Cancel (C)"
  end
  if value == "E" then
    return "Reason Code: Execution (E)"
  end
  if value == "X" then
    return "Reason Code: Multiple Events (X)"
  end

  return "Reason Code: Unknown("..value..")"
end

-- Dissect: Reason Code
nyse_nyseequities_openbook_ultra_v2_1_k.reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.reason_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_openbook_ultra_v2_1_k.reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.reason_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reject Reason: The reason why the request was rejected.

nyse_nyseequities_openbook_ultra_v2_1_k.reject_reason = {}

-- Size: Reject Reason
nyse_nyseequities_openbook_ultra_v2_1_k.reject_reason.size = 1

-- Display: Reject Reason
nyse_nyseequities_openbook_ultra_v2_1_k.reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Reject Reason: No Value"
  end

  if value == "0" then
    return "Reject Reason: Request Accepted (0)"
  end
  if value == "1" then
    return "Reject Reason: Rejected Due To Permissions (1)"
  end
  if value == "2" then
    return "Reject Reason: Invalid Sequence Range Eg Low High (2)"
  end
  if value == "3" then
    return "Reject Reason: Exceeded Max Sequence Range 1000 (3)"
  end
  if value == "4" then
    return "Reject Reason: Exceeded Max Retrans Requests In A Day (4)"
  end
  if value == "5" then
    return "Reject Reason: Exceeded Max Refresh Requests In A Day (5)"
  end
  if value == "6" then
    return "Reject Reason: Rejected Requested Seqnum 1000000 Packets In The Past Use Refresh To Recover Current State If Necessary (6)"
  end

  return "Reject Reason: Unknown("..value..")"
end

-- Dissect: Reject Reason
nyse_nyseequities_openbook_ultra_v2_1_k.reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_openbook_ultra_v2_1_k.reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Retransmission Flag: Indicates whether this packet contains original, retransmitted, or refresh
-- message

nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_flag = {}

-- Size: Retransmission Flag
nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_flag.size = 1

-- Parse: Retransmission Flag
nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_flag.parse = TvbRange.uint

-- Display: Retransmission Flag
nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_flag.labels = {
  [1] = "Retransmission Flag: Original Packet (1)",
  [2] = "Retransmission Flag: Retransmitted Packet (2)",
  [5] = "Retransmission Flag: Refresh Packet (5)",
  [6] = "Retransmission Flag: Last Refresh Packet (6)",
}

nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_flag.display = function(value)
  return nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_flag.labels[value] or "Retransmission Flag: Unknown("..value..")"
end

-- Dissect: Retransmission Flag
nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_flag.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_flag.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_flag.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.retransmission_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: The packet sequence number. Incremented by 1 for each packet published in this
-- channel except heartbeat packets.

nyse_nyseequities_openbook_ultra_v2_1_k.sequence_number = {}

-- Size: Sequence Number
nyse_nyseequities_openbook_ultra_v2_1_k.sequence_number.size = 4

-- Parse: Sequence Number
nyse_nyseequities_openbook_ultra_v2_1_k.sequence_number.parse = TvbRange.uint

-- Display: Sequence Number
nyse_nyseequities_openbook_ultra_v2_1_k.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nyse_nyseequities_openbook_ultra_v2_1_k.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.sequence_number.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.sequence_number.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: The side of the order, Buy vs Sell.

nyse_nyseequities_openbook_ultra_v2_1_k.side = {}

-- Size: Side
nyse_nyseequities_openbook_ultra_v2_1_k.side.size = 1

-- Display: Side
nyse_nyseequities_openbook_ultra_v2_1_k.side.display = function(value)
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
nyse_nyseequities_openbook_ultra_v2_1_k.side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_openbook_ultra_v2_1_k.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Id: The ID of the client that sent the request, left justified and null padded.

nyse_nyseequities_openbook_ultra_v2_1_k.source_id = {}

-- Size: Source Id
nyse_nyseequities_openbook_ultra_v2_1_k.source_id.size = 20

-- Display: Source Id
nyse_nyseequities_openbook_ultra_v2_1_k.source_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Source Id: No Value"
  end

  return "Source Id: "..value
end

-- Dissect: Source Id
nyse_nyseequities_openbook_ultra_v2_1_k.source_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.source_id.size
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

  local display = nyse_nyseequities_openbook_ultra_v2_1_k.source_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.source_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Seq Num: The sequence number assigned by the client to the original request. It is
-- returned by NYSE in this message for the client's identification purposes.

nyse_nyseequities_openbook_ultra_v2_1_k.source_seq_num = {}

-- Size: Source Seq Num
nyse_nyseequities_openbook_ultra_v2_1_k.source_seq_num.size = 4

-- Parse: Source Seq Num
nyse_nyseequities_openbook_ultra_v2_1_k.source_seq_num.parse = TvbRange.int

-- Display: Source Seq Num
nyse_nyseequities_openbook_ultra_v2_1_k.source_seq_num.display = function(value)
  return "Source Seq Num: "..value
end

-- Dissect: Source Seq Num
nyse_nyseequities_openbook_ultra_v2_1_k.source_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.source_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.source_seq_num.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.source_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.source_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Session Id: Unused. Ignore any content.

nyse_nyseequities_openbook_ultra_v2_1_k.source_session_id = {}

-- Size: Source Session Id
nyse_nyseequities_openbook_ultra_v2_1_k.source_session_id.size = 1

-- Parse: Source Session Id
nyse_nyseequities_openbook_ultra_v2_1_k.source_session_id.parse = TvbRange.int

-- Display: Source Session Id
nyse_nyseequities_openbook_ultra_v2_1_k.source_session_id.display = function(value)
  return "Source Session Id: "..value
end

-- Dissect: Source Session Id
nyse_nyseequities_openbook_ultra_v2_1_k.source_session_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.source_session_id.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.source_session_id.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.source_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.source_session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Time: The time the event occurred in the matching engine, in milliseconds since midnight.

nyse_nyseequities_openbook_ultra_v2_1_k.source_time = {}

-- Size: Source Time
nyse_nyseequities_openbook_ultra_v2_1_k.source_time.size = 4

-- Parse: Source Time
nyse_nyseequities_openbook_ultra_v2_1_k.source_time.parse = TvbRange.int

-- Display: Source Time
nyse_nyseequities_openbook_ultra_v2_1_k.source_time.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nyse_nyseequities_openbook_ultra_v2_1_k.timestamp_format == 0 then
    return "Source Time: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(value / 1000)
  local milliseconds = value % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if nyse_nyseequities_openbook_ultra_v2_1_k.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nyse_nyseequities_openbook_ultra_v2_1_k.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Source Time: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%03d", milliseconds).." America/New York"
      end

      local format = nyse_nyseequities_openbook_ultra_v2_1_k.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Source Time: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Source Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Source Time
nyse_nyseequities_openbook_ultra_v2_1_k.source_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.source_time.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.source_time.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.source_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.source_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Time Micro Secs: The number of microseconds that have elapsed within the millisecond
-- published in the SourceTime field.

nyse_nyseequities_openbook_ultra_v2_1_k.source_time_micro_secs = {}

-- Size: Source Time Micro Secs
nyse_nyseequities_openbook_ultra_v2_1_k.source_time_micro_secs.size = 2

-- Parse: Source Time Micro Secs
nyse_nyseequities_openbook_ultra_v2_1_k.source_time_micro_secs.parse = TvbRange.int

-- Display: Source Time Micro Secs
nyse_nyseequities_openbook_ultra_v2_1_k.source_time_micro_secs.display = function(value)
  return "Source Time Micro Secs: "..value
end

-- Dissect: Source Time Micro Secs
nyse_nyseequities_openbook_ultra_v2_1_k.source_time_micro_secs.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.source_time_micro_secs.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.source_time_micro_secs.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.source_time_micro_secs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.source_time_micro_secs, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status: Status of the request.

nyse_nyseequities_openbook_ultra_v2_1_k.status = {}

-- Size: Status
nyse_nyseequities_openbook_ultra_v2_1_k.status.size = 1

-- Display: Status
nyse_nyseequities_openbook_ultra_v2_1_k.status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Status: No Value"
  end

  if value == "A" then
    return "Status: Accepted (A)"
  end
  if value == "R" then
    return "Status: Rejected (R)"
  end

  return "Status: Unknown("..value..")"
end

-- Dissect: Status
nyse_nyseequities_openbook_ultra_v2_1_k.status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_openbook_ultra_v2_1_k.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol 11: The stock symbol in NYSE Symbology, right-padded with NULLs.

nyse_nyseequities_openbook_ultra_v2_1_k.symbol_11 = {}

-- Size: Symbol 11
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_11.size = 11

-- Display: Symbol 11
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_11.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol 11: No Value"
  end

  return "Symbol 11: "..value
end

-- Dissect: Symbol 11
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_11.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_11.size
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

  local display = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_11.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.symbol_11, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol 16: A sequence of characters representing the symbol, padded with NULLs.

nyse_nyseequities_openbook_ultra_v2_1_k.symbol_16 = {}

-- Size: Symbol 16
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_16.size = 16

-- Display: Symbol 16
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_16.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol 16: No Value"
  end

  return "Symbol 16: "..value
end

-- Dissect: Symbol 16
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_16.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_16.size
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

  local display = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.symbol_16, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Index: The ID (from the last Full Refresh Update) of the symbol for which information is
-- requested. 0 = Requesting all symbols in this channel.

nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index = {}

-- Size: Symbol Index
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index.size = 4

-- Parse: Symbol Index
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index.parse = TvbRange.int

-- Display: Symbol Index
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index.display = function(value)
  return "Symbol Index: "..value
end

-- Dissect: Symbol Index
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.symbol_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Seq Num: The sequence number of this message in the set of all messages for this symbol.

nyse_nyseequities_openbook_ultra_v2_1_k.symbol_seq_num = {}

-- Size: Symbol Seq Num
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_seq_num.size = 4

-- Parse: Symbol Seq Num
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_seq_num.parse = TvbRange.int

-- Display: Symbol Seq Num
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_seq_num.display = function(value)
  return "Symbol Seq Num: "..value
end

-- Dissect: Symbol Seq Num
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_seq_num.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.symbol_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp: The time this packet was published, in milliseconds since midnight

nyse_nyseequities_openbook_ultra_v2_1_k.timestamp = {}

-- Size: Timestamp
nyse_nyseequities_openbook_ultra_v2_1_k.timestamp.size = 4

-- Parse: Timestamp
nyse_nyseequities_openbook_ultra_v2_1_k.timestamp.parse = TvbRange.uint

-- Display: Timestamp
nyse_nyseequities_openbook_ultra_v2_1_k.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nyse_nyseequities_openbook_ultra_v2_1_k.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(value / 1000)
  local milliseconds = value % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if nyse_nyseequities_openbook_ultra_v2_1_k.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nyse_nyseequities_openbook_ultra_v2_1_k.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%03d", milliseconds).." America/New York"
      end

      local format = nyse_nyseequities_openbook_ultra_v2_1_k.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Timestamp
nyse_nyseequities_openbook_ultra_v2_1_k.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.timestamp.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.timestamp.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.timestamp, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Status: The current trading status of the equity.

nyse_nyseequities_openbook_ultra_v2_1_k.trading_status = {}

-- Size: Trading Status
nyse_nyseequities_openbook_ultra_v2_1_k.trading_status.size = 1

-- Display: Trading Status
nyse_nyseequities_openbook_ultra_v2_1_k.trading_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trading Status: No Value"
  end

  if value == "P" then
    return "Trading Status: Pre Opening (P)"
  end
  if value == "B" then
    return "Trading Status: Begin Accepting Orders (B)"
  end
  if value == "E" then
    return "Trading Status: Early Session (E)"
  end
  if value == "O" then
    return "Trading Status: Core Session (O)"
  end
  if value == "L" then
    return "Trading Status: Late Session (L)"
  end
  if value == "X" then
    return "Trading Status: Closed (X)"
  end
  if value == "H" then
    return "Trading Status: Halted (H)"
  end
  if value == "6" then
    return "Trading Status: Suspended (6)"
  end

  return "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
nyse_nyseequities_openbook_ultra_v2_1_k.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.trading_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_openbook_ultra_v2_1_k.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.trading_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Update Size: The number of bytes in this message including this field.

nyse_nyseequities_openbook_ultra_v2_1_k.update_size = {}

-- Size: Update Size
nyse_nyseequities_openbook_ultra_v2_1_k.update_size.size = 2

-- Parse: Update Size
nyse_nyseequities_openbook_ultra_v2_1_k.update_size.parse = TvbRange.int

-- Display: Update Size
nyse_nyseequities_openbook_ultra_v2_1_k.update_size.display = function(value)
  return "Update Size: "..value
end

-- Dissect: Update Size
nyse_nyseequities_openbook_ultra_v2_1_k.update_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.update_size.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.update_size.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.update_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.update_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume: The total interest quantity at this price point.

nyse_nyseequities_openbook_ultra_v2_1_k.volume = {}

-- Size: Volume
nyse_nyseequities_openbook_ultra_v2_1_k.volume.size = 4

-- Parse: Volume
nyse_nyseequities_openbook_ultra_v2_1_k.volume.parse = TvbRange.int

-- Display: Volume
nyse_nyseequities_openbook_ultra_v2_1_k.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nyse_nyseequities_openbook_ultra_v2_1_k.volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_openbook_ultra_v2_1_k.volume.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_openbook_ultra_v2_1_k.volume.parse(range)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.volume, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nyse NyseEquities OpenBook Ultra 2.1.k
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Delta Price Point: Delta Message Price Point

nyse_nyseequities_openbook_ultra_v2_1_k.delta_price_point = {}

-- Size: Delta Price Point
nyse_nyseequities_openbook_ultra_v2_1_k.delta_price_point.size =
  nyse_nyseequities_openbook_ultra_v2_1_k.price_numerator.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.volume.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.chg_qty.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.num_orders.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.side.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.reason_code.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.link_id_1.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.link_id_2.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.link_id_3.size

-- Display: Delta Price Point
nyse_nyseequities_openbook_ultra_v2_1_k.delta_price_point.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delta Price Point
nyse_nyseequities_openbook_ultra_v2_1_k.delta_price_point.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price Numerator: Binary
  index, price_numerator = nyse_nyseequities_openbook_ultra_v2_1_k.price_numerator.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_nyseequities_openbook_ultra_v2_1_k.volume.dissect(buffer, index, packet, parent)

  -- Chg Qty: Binary
  index, chg_qty = nyse_nyseequities_openbook_ultra_v2_1_k.chg_qty.dissect(buffer, index, packet, parent)

  -- Num Orders: Binary
  index, num_orders = nyse_nyseequities_openbook_ultra_v2_1_k.num_orders.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_nyseequities_openbook_ultra_v2_1_k.side.dissect(buffer, index, packet, parent)

  -- Reason Code: ASCII
  index, reason_code = nyse_nyseequities_openbook_ultra_v2_1_k.reason_code.dissect(buffer, index, packet, parent)

  -- Link Id 1: Binary
  index, link_id_1 = nyse_nyseequities_openbook_ultra_v2_1_k.link_id_1.dissect(buffer, index, packet, parent)

  -- Link Id 2: Binary
  index, link_id_2 = nyse_nyseequities_openbook_ultra_v2_1_k.link_id_2.dissect(buffer, index, packet, parent)

  -- Link Id 3: Binary
  index, link_id_3 = nyse_nyseequities_openbook_ultra_v2_1_k.link_id_3.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delta Price Point
nyse_nyseequities_openbook_ultra_v2_1_k.delta_price_point.dissect = function(buffer, offset, packet, parent)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.delta_price_point, buffer(offset, 0))
    local index = nyse_nyseequities_openbook_ultra_v2_1_k.delta_price_point.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_openbook_ultra_v2_1_k.delta_price_point.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_openbook_ultra_v2_1_k.delta_price_point.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Delta Update Message Body: A Delta Update message is published in response to events that occur
-- in the book such as interest being added, executions, cancellations and interest routed to a
-- different market.

nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_message_body = {}

-- Display: Delta Update Message Body
nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_message_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delta Update Message Body
nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_message_body.fields = function(buffer, offset, packet, parent, size_of_delta_update_message_body)
  local index = offset

  -- Symbol Index: Binary
  index, symbol_index = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index.dissect(buffer, index, packet, parent)

  -- Source Time: Binary
  index, source_time = nyse_nyseequities_openbook_ultra_v2_1_k.source_time.dissect(buffer, index, packet, parent)

  -- Source Time Micro Secs: Binary
  index, source_time_micro_secs = nyse_nyseequities_openbook_ultra_v2_1_k.source_time_micro_secs.dissect(buffer, index, packet, parent)

  -- Source Seq Num: Binary
  index, source_seq_num = nyse_nyseequities_openbook_ultra_v2_1_k.source_seq_num.dissect(buffer, index, packet, parent)

  -- Source Session Id: Binary
  index, source_session_id = nyse_nyseequities_openbook_ultra_v2_1_k.source_session_id.dissect(buffer, index, packet, parent)

  -- Quote Condition: ASCII
  index, quote_condition = nyse_nyseequities_openbook_ultra_v2_1_k.quote_condition.dissect(buffer, index, packet, parent)

  -- Trading Status: ASCII
  index, trading_status = nyse_nyseequities_openbook_ultra_v2_1_k.trading_status.dissect(buffer, index, packet, parent)

  -- Price Scale Code: Binary
  index, price_scale_code = nyse_nyseequities_openbook_ultra_v2_1_k.price_scale_code.dissect(buffer, index, packet, parent)

  -- Dependency for Delta Price Point
  local end_of_payload = offset + size_of_delta_update_message_body

  -- Delta Price Point: Struct of 9 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, delta_price_point = nyse_nyseequities_openbook_ultra_v2_1_k.delta_price_point.dissect(buffer, index, packet, parent)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Delta Update Message Body
nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_message_body.dissect = function(buffer, offset, packet, parent, size_of_delta_update_message_body)
  local index = offset + size_of_delta_update_message_body

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.delta_update_message_body, buffer(offset, 0))
    local decoded, failure = pcall(nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_message_body.fields, bounded, offset, packet, parent, size_of_delta_update_message_body)
    if not decoded then
      undecoded(failure, parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.experts.undecoded, "Delta Update Message Body does not decode within its "..size_of_delta_update_message_body.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_nyseequities_openbook_ultra_v2_1_k.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Delta Update Message Body reads "..(failure - offset).." of its "..size_of_delta_update_message_body.." bytes")
    end
    tree.set_len(parent, size_of_delta_update_message_body)
    local display = nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_message_body.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_message_body.fields, bounded, offset, packet, parent, size_of_delta_update_message_body)
    if not decoded then
      undecoded(failure, parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.experts.undecoded, "Delta Update Message Body does not decode within its "..size_of_delta_update_message_body.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_nyseequities_openbook_ultra_v2_1_k.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Delta Update Message Body reads "..(failure - offset).." of its "..size_of_delta_update_message_body.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Delta Update Message: A Delta Update message is published in response to events that occur in the
-- book such as interest being added, executions, cancellations and interest routed to a different
-- market.

nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_message = {}

-- Calculate size of: Delta Update Message
nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_message.size = function(buffer, offset)
  local index = 0

  index = index + nyse_nyseequities_openbook_ultra_v2_1_k.delta_size.size

  -- Parse runtime size of: Delta Update Message Body
  local delta_size = buffer(offset + index - 2, 2):int()
  index = index + delta_size - 2

  return index
end

-- Display: Delta Update Message
nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delta Update Message
nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_message.fields = function(buffer, offset, packet, parent, delta_update_message_index)
  local index = offset

  -- Implicit Delta Update Message Index
  if delta_update_message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.delta_update_message_index, delta_update_message_index)
    tree.set_generated(iteration)
  end

  -- Delta Size: Binary
  index, delta_size = nyse_nyseequities_openbook_ultra_v2_1_k.delta_size.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Delta Update Message Body
  local size_of_delta_update_message_body = delta_size - 2

  -- Delta Update Message Body: Struct of 9 fields
  index, delta_update_message_body = nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_message_body.dissect(buffer, index, packet, parent, size_of_delta_update_message_body)

  return index
end

-- Dissect: Delta Update Message
nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_message.dissect = function(buffer, offset, packet, parent, delta_update_message_index)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.delta_update_message, buffer(offset, 0))
    local index = nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_message.fields(buffer, offset, packet, parent, delta_update_message_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_message.fields(buffer, offset, packet, parent, delta_update_message_index)
  end
end

-----------------------------------------------------------------------
-- Delta Update Messages: A Delta Update message is published in response to events that occur in
-- the book such as interest being added, executions, cancellations and interest routed to a
-- different market.

nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_messages = {}

-- Calculate size of: Delta Update Messages
nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_messages.size = function(buffer, offset)
  local index = 0

  -- Calculate field size from count
  local delta_update_message_count = buffer(offset + index - 2, 1):uint()
  for i = 1, delta_update_message_count do
    index = index + nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_message.size(buffer, offset + index)
  end
  return index
end

-- Display: Delta Update Messages
nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_messages.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delta Update Messages
nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_messages.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Message Count
  local message_count = buffer(offset - 2, 1):uint()

  -- Repeating: Delta Update Message
  for delta_update_message_index = 1, message_count do
    index, delta_update_message = nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_message.dissect(buffer, index, packet, parent, delta_update_message_index)
  end

  return index
end

-- Dissect: Delta Update Messages
nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_messages.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.delta_update_messages, buffer(offset, 0))
    local index = nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_messages.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_messages.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_messages.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Full Price Point: Full Message Price Point

nyse_nyseequities_openbook_ultra_v2_1_k.full_price_point = {}

-- Size: Full Price Point
nyse_nyseequities_openbook_ultra_v2_1_k.full_price_point.size =
  nyse_nyseequities_openbook_ultra_v2_1_k.price_numerator.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.volume.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.num_orders.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.side.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.filler_1.size

-- Display: Full Price Point
nyse_nyseequities_openbook_ultra_v2_1_k.full_price_point.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Full Price Point
nyse_nyseequities_openbook_ultra_v2_1_k.full_price_point.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price Numerator: Binary
  index, price_numerator = nyse_nyseequities_openbook_ultra_v2_1_k.price_numerator.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_nyseequities_openbook_ultra_v2_1_k.volume.dissect(buffer, index, packet, parent)

  -- Num Orders: Binary
  index, num_orders = nyse_nyseequities_openbook_ultra_v2_1_k.num_orders.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_nyseequities_openbook_ultra_v2_1_k.side.dissect(buffer, index, packet, parent)

  -- Filler 1: Binary
  if show.padding then
    index, filler_1 = nyse_nyseequities_openbook_ultra_v2_1_k.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nyseequities_openbook_ultra_v2_1_k.filler_1.size
  end

  return index
end

-- Dissect: Full Price Point
nyse_nyseequities_openbook_ultra_v2_1_k.full_price_point.dissect = function(buffer, offset, packet, parent)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.full_price_point, buffer(offset, 0))
    local index = nyse_nyseequities_openbook_ultra_v2_1_k.full_price_point.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_openbook_ultra_v2_1_k.full_price_point.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_openbook_ultra_v2_1_k.full_price_point.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Full Update Message Body: This message contains the complete order book for a single symbol, with
-- all price points, an aggregated quantity at each price point and symbol mapping information.

nyse_nyseequities_openbook_ultra_v2_1_k.full_update_message_body = {}

-- Display: Full Update Message Body
nyse_nyseequities_openbook_ultra_v2_1_k.full_update_message_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Full Update Message Body
nyse_nyseequities_openbook_ultra_v2_1_k.full_update_message_body.fields = function(buffer, offset, packet, parent, size_of_full_update_message_body)
  local index = offset

  -- Symbol Index: Binary
  index, symbol_index = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index.dissect(buffer, index, packet, parent)

  -- Source Time: Binary
  index, source_time = nyse_nyseequities_openbook_ultra_v2_1_k.source_time.dissect(buffer, index, packet, parent)

  -- Source Time Micro Secs: Binary
  index, source_time_micro_secs = nyse_nyseequities_openbook_ultra_v2_1_k.source_time_micro_secs.dissect(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Source Session Id: Binary
  index, source_session_id = nyse_nyseequities_openbook_ultra_v2_1_k.source_session_id.dissect(buffer, index, packet, parent)

  -- Symbol 11: ASCII
  index, symbol_11 = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_11.dissect(buffer, index, packet, parent)

  -- Price Scale Code: Binary
  index, price_scale_code = nyse_nyseequities_openbook_ultra_v2_1_k.price_scale_code.dissect(buffer, index, packet, parent)

  -- Quote Condition: ASCII
  index, quote_condition = nyse_nyseequities_openbook_ultra_v2_1_k.quote_condition.dissect(buffer, index, packet, parent)

  -- Trading Status: ASCII
  index, trading_status = nyse_nyseequities_openbook_ultra_v2_1_k.trading_status.dissect(buffer, index, packet, parent)

  -- Filler 1: Binary
  if show.padding then
    index, filler_1 = nyse_nyseequities_openbook_ultra_v2_1_k.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nyseequities_openbook_ultra_v2_1_k.filler_1.size
  end

  -- Mpv: Binary
  index, mpv = nyse_nyseequities_openbook_ultra_v2_1_k.mpv.dissect(buffer, index, packet, parent)

  -- Dependency for Full Price Point
  local end_of_payload = offset + size_of_full_update_message_body

  -- Full Price Point: Struct of 5 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, full_price_point = nyse_nyseequities_openbook_ultra_v2_1_k.full_price_point.dissect(buffer, index, packet, parent)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Full Update Message Body
nyse_nyseequities_openbook_ultra_v2_1_k.full_update_message_body.dissect = function(buffer, offset, packet, parent, size_of_full_update_message_body)
  local index = offset + size_of_full_update_message_body

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.full_update_message_body, buffer(offset, 0))
    local decoded, failure = pcall(nyse_nyseequities_openbook_ultra_v2_1_k.full_update_message_body.fields, bounded, offset, packet, parent, size_of_full_update_message_body)
    if not decoded then
      undecoded(failure, parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.experts.undecoded, "Full Update Message Body does not decode within its "..size_of_full_update_message_body.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_nyseequities_openbook_ultra_v2_1_k.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Full Update Message Body reads "..(failure - offset).." of its "..size_of_full_update_message_body.." bytes")
    end
    tree.set_len(parent, size_of_full_update_message_body)
    local display = nyse_nyseequities_openbook_ultra_v2_1_k.full_update_message_body.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nyse_nyseequities_openbook_ultra_v2_1_k.full_update_message_body.fields, bounded, offset, packet, parent, size_of_full_update_message_body)
    if not decoded then
      undecoded(failure, parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.experts.undecoded, "Full Update Message Body does not decode within its "..size_of_full_update_message_body.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_nyseequities_openbook_ultra_v2_1_k.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Full Update Message Body reads "..(failure - offset).." of its "..size_of_full_update_message_body.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Full Update Message: This message contains the complete order book for a single symbol, with all
-- price points, an aggregated quantity at each price point and symbol mapping information.

nyse_nyseequities_openbook_ultra_v2_1_k.full_update_message = {}

-- Calculate size of: Full Update Message
nyse_nyseequities_openbook_ultra_v2_1_k.full_update_message.size = function(buffer, offset)
  local index = 0

  index = index + nyse_nyseequities_openbook_ultra_v2_1_k.update_size.size

  -- Parse runtime size of: Full Update Message Body
  local update_size = buffer(offset + index - 2, 2):int()
  index = index + update_size - 2

  return index
end

-- Display: Full Update Message
nyse_nyseequities_openbook_ultra_v2_1_k.full_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Full Update Message
nyse_nyseequities_openbook_ultra_v2_1_k.full_update_message.fields = function(buffer, offset, packet, parent, full_update_message_index)
  local index = offset

  -- Implicit Full Update Message Index
  if full_update_message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.full_update_message_index, full_update_message_index)
    tree.set_generated(iteration)
  end

  -- Update Size: Binary
  index, update_size = nyse_nyseequities_openbook_ultra_v2_1_k.update_size.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Full Update Message Body
  local size_of_full_update_message_body = update_size - 2

  -- Full Update Message Body: Struct of 12 fields
  index, full_update_message_body = nyse_nyseequities_openbook_ultra_v2_1_k.full_update_message_body.dissect(buffer, index, packet, parent, size_of_full_update_message_body)

  return index
end

-- Dissect: Full Update Message
nyse_nyseequities_openbook_ultra_v2_1_k.full_update_message.dissect = function(buffer, offset, packet, parent, full_update_message_index)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.full_update_message, buffer(offset, 0))
    local index = nyse_nyseequities_openbook_ultra_v2_1_k.full_update_message.fields(buffer, offset, packet, parent, full_update_message_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_openbook_ultra_v2_1_k.full_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_openbook_ultra_v2_1_k.full_update_message.fields(buffer, offset, packet, parent, full_update_message_index)
  end
end

-----------------------------------------------------------------------
-- Full Update Messages: This message contains the complete order book for a single symbol, with all
-- price points, an aggregated quantity at each price point and symbol mapping information.

nyse_nyseequities_openbook_ultra_v2_1_k.full_update_messages = {}

-- Calculate size of: Full Update Messages
nyse_nyseequities_openbook_ultra_v2_1_k.full_update_messages.size = function(buffer, offset)
  local index = 0

  -- Calculate field size from count
  local full_update_message_count = buffer(offset + index - 2, 1):uint()
  for i = 1, full_update_message_count do
    index = index + nyse_nyseequities_openbook_ultra_v2_1_k.full_update_message.size(buffer, offset + index)
  end
  return index
end

-- Display: Full Update Messages
nyse_nyseequities_openbook_ultra_v2_1_k.full_update_messages.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Full Update Messages
nyse_nyseequities_openbook_ultra_v2_1_k.full_update_messages.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Message Count
  local message_count = buffer(offset - 2, 1):uint()

  -- Repeating: Full Update Message
  for full_update_message_index = 1, message_count do
    index, full_update_message = nyse_nyseequities_openbook_ultra_v2_1_k.full_update_message.dissect(buffer, index, packet, parent, full_update_message_index)
  end

  return index
end

-- Dissect: Full Update Messages
nyse_nyseequities_openbook_ultra_v2_1_k.full_update_messages.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.full_update_messages, buffer(offset, 0))
    local index = nyse_nyseequities_openbook_ultra_v2_1_k.full_update_messages.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_openbook_ultra_v2_1_k.full_update_messages.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_openbook_ultra_v2_1_k.full_update_messages.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Index Mapping Request Message: This message is sent by clients requesting a refresh of
-- Symbol Index mapping information only.

nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_request_message = {}

-- Size: Symbol Index Mapping Request Message
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_request_message.size =
  nyse_nyseequities_openbook_ultra_v2_1_k.source_id.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index.size

-- Display: Symbol Index Mapping Request Message
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Index Mapping Request Message
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Id: ASCII
  index, source_id = nyse_nyseequities_openbook_ultra_v2_1_k.source_id.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary
  index, symbol_index = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Index Mapping Request Message
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.symbol_index_mapping_request_message, buffer(offset, 0))
    local index = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Extended Book Refresh Request Message: The Extended Book Refresh Request message allows the
-- client to request a refresh by symbol index as opposed to symbol, and to request a refresh of all
-- symbols in a channel.

nyse_nyseequities_openbook_ultra_v2_1_k.extended_book_refresh_request_message = {}

-- Size: Extended Book Refresh Request Message
nyse_nyseequities_openbook_ultra_v2_1_k.extended_book_refresh_request_message.size =
  nyse_nyseequities_openbook_ultra_v2_1_k.source_id.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.msg_type.size

-- Display: Extended Book Refresh Request Message
nyse_nyseequities_openbook_ultra_v2_1_k.extended_book_refresh_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Extended Book Refresh Request Message
nyse_nyseequities_openbook_ultra_v2_1_k.extended_book_refresh_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Id: ASCII
  index, source_id = nyse_nyseequities_openbook_ultra_v2_1_k.source_id.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary
  index, symbol_index = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index.dissect(buffer, index, packet, parent)

  -- Msg Type: Binary
  index, msg_type = nyse_nyseequities_openbook_ultra_v2_1_k.msg_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Extended Book Refresh Request Message
nyse_nyseequities_openbook_ultra_v2_1_k.extended_book_refresh_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.extended_book_refresh_request_message, buffer(offset, 0))
    local index = nyse_nyseequities_openbook_ultra_v2_1_k.extended_book_refresh_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_openbook_ultra_v2_1_k.extended_book_refresh_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_openbook_ultra_v2_1_k.extended_book_refresh_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Heartbeat Response Message: Clients that remain connected to the Request server intraday must
-- respond within 120 seconds to any heartbeat received with a single message of this type in its
-- own packet.

nyse_nyseequities_openbook_ultra_v2_1_k.heartbeat_response_message = {}

-- Size: Heartbeat Response Message
nyse_nyseequities_openbook_ultra_v2_1_k.heartbeat_response_message.size =
  nyse_nyseequities_openbook_ultra_v2_1_k.source_id.size

-- Display: Heartbeat Response Message
nyse_nyseequities_openbook_ultra_v2_1_k.heartbeat_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Response Message
nyse_nyseequities_openbook_ultra_v2_1_k.heartbeat_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Id: ASCII
  index, source_id = nyse_nyseequities_openbook_ultra_v2_1_k.source_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Response Message
nyse_nyseequities_openbook_ultra_v2_1_k.heartbeat_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.heartbeat_response_message, buffer(offset, 0))
    local index = nyse_nyseequities_openbook_ultra_v2_1_k.heartbeat_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_openbook_ultra_v2_1_k.heartbeat_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_openbook_ultra_v2_1_k.heartbeat_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Book Refresh Request Message: This message is sent by clients requesting a full book refresh.

nyse_nyseequities_openbook_ultra_v2_1_k.book_refresh_request_message = {}

-- Size: Book Refresh Request Message
nyse_nyseequities_openbook_ultra_v2_1_k.book_refresh_request_message.size =
  nyse_nyseequities_openbook_ultra_v2_1_k.symbol_16.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.source_id.size

-- Display: Book Refresh Request Message
nyse_nyseequities_openbook_ultra_v2_1_k.book_refresh_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Book Refresh Request Message
nyse_nyseequities_openbook_ultra_v2_1_k.book_refresh_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol 16: ASCII
  index, symbol_16 = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_16.dissect(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_nyseequities_openbook_ultra_v2_1_k.source_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Book Refresh Request Message
nyse_nyseequities_openbook_ultra_v2_1_k.book_refresh_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.book_refresh_request_message, buffer(offset, 0))
    local index = nyse_nyseequities_openbook_ultra_v2_1_k.book_refresh_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_openbook_ultra_v2_1_k.book_refresh_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_openbook_ultra_v2_1_k.book_refresh_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retransmission Request Message: This message is sent by clients to request a retransmission of
-- missed packets.

nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_request_message = {}

-- Size: Retransmission Request Message
nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_request_message.size =
  nyse_nyseequities_openbook_ultra_v2_1_k.begin_seq_num.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.end_seq_num.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.source_id.size

-- Display: Retransmission Request Message
nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request Message
nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq Num: Binary
  index, begin_seq_num = nyse_nyseequities_openbook_ultra_v2_1_k.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary
  index, end_seq_num = nyse_nyseequities_openbook_ultra_v2_1_k.end_seq_num.dissect(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_nyseequities_openbook_ultra_v2_1_k.source_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request Message
nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.retransmission_request_message, buffer(offset, 0))
    local index = nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Heartbeat Subscription Message: Heartbeat Subscription message.

nyse_nyseequities_openbook_ultra_v2_1_k.heartbeat_subscription_message = {}

-- Display: Heartbeat Subscription Message
nyse_nyseequities_openbook_ultra_v2_1_k.heartbeat_subscription_message.display = function(packet, parent, length)
  return "Heartbeat Subscription Message"
end


-- Dissect: Heartbeat Subscription Message
nyse_nyseequities_openbook_ultra_v2_1_k.heartbeat_subscription_message.dissect = function(buffer, offset, packet, parent)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.heartbeat_subscription_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Request Response Message: This message will be sent immediately via TCP/IP in response to the
-- client's request for a retransmission, refresh, or Symbol Index information.

nyse_nyseequities_openbook_ultra_v2_1_k.request_response_message = {}

-- Size: Request Response Message
nyse_nyseequities_openbook_ultra_v2_1_k.request_response_message.size =
  nyse_nyseequities_openbook_ultra_v2_1_k.source_seq_num.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.source_id.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.status.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.reject_reason.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.filler_2.size

-- Display: Request Response Message
nyse_nyseequities_openbook_ultra_v2_1_k.request_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request Response Message
nyse_nyseequities_openbook_ultra_v2_1_k.request_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Seq Num: Binary
  index, source_seq_num = nyse_nyseequities_openbook_ultra_v2_1_k.source_seq_num.dissect(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_nyseequities_openbook_ultra_v2_1_k.source_id.dissect(buffer, index, packet, parent)

  -- Status: Character
  index, status = nyse_nyseequities_openbook_ultra_v2_1_k.status.dissect(buffer, index, packet, parent)

  -- Reject Reason: Character
  index, reject_reason = nyse_nyseequities_openbook_ultra_v2_1_k.reject_reason.dissect(buffer, index, packet, parent)

  -- Filler 2: ASCII
  if show.padding then
    index, filler_2 = nyse_nyseequities_openbook_ultra_v2_1_k.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nyseequities_openbook_ultra_v2_1_k.filler_2.size
  end

  return index
end

-- Dissect: Request Response Message
nyse_nyseequities_openbook_ultra_v2_1_k.request_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.request_response_message, buffer(offset, 0))
    local index = nyse_nyseequities_openbook_ultra_v2_1_k.request_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_openbook_ultra_v2_1_k.request_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_openbook_ultra_v2_1_k.request_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Unavailable Message: This message will be sent over the Retransmission multicast channels to
-- inform the clients of unavailability of a range of messages for which they have requested a
-- retransmission.

nyse_nyseequities_openbook_ultra_v2_1_k.unavailable_message = {}

-- Size: Unavailable Message
nyse_nyseequities_openbook_ultra_v2_1_k.unavailable_message.size =
  nyse_nyseequities_openbook_ultra_v2_1_k.begin_seq_num.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.end_seq_num.size

-- Display: Unavailable Message
nyse_nyseequities_openbook_ultra_v2_1_k.unavailable_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unavailable Message
nyse_nyseequities_openbook_ultra_v2_1_k.unavailable_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq Num: Binary
  index, begin_seq_num = nyse_nyseequities_openbook_ultra_v2_1_k.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary
  index, end_seq_num = nyse_nyseequities_openbook_ultra_v2_1_k.end_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unavailable Message
nyse_nyseequities_openbook_ultra_v2_1_k.unavailable_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.unavailable_message, buffer(offset, 0))
    local index = nyse_nyseequities_openbook_ultra_v2_1_k.unavailable_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_openbook_ultra_v2_1_k.unavailable_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_openbook_ultra_v2_1_k.unavailable_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Heartbeat Message: Ultra heartbeat message.

nyse_nyseequities_openbook_ultra_v2_1_k.heartbeat_message = {}

-- Display: Heartbeat Message
nyse_nyseequities_openbook_ultra_v2_1_k.heartbeat_message.display = function(packet, parent, length)
  return "Heartbeat Message"
end


-- Dissect: Heartbeat Message
nyse_nyseequities_openbook_ultra_v2_1_k.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  local display = nyse_nyseequities_openbook_ultra_v2_1_k.heartbeat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Sequence Number Reset Message: This message is sent to reset the Packet Sequence Number.

nyse_nyseequities_openbook_ultra_v2_1_k.sequence_number_reset_message = {}

-- Size: Sequence Number Reset Message
nyse_nyseequities_openbook_ultra_v2_1_k.sequence_number_reset_message.size =
  nyse_nyseequities_openbook_ultra_v2_1_k.next_seq_number.size

-- Display: Sequence Number Reset Message
nyse_nyseequities_openbook_ultra_v2_1_k.sequence_number_reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Number Reset Message
nyse_nyseequities_openbook_ultra_v2_1_k.sequence_number_reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Next Seq Number: Binary
  index, next_seq_number = nyse_nyseequities_openbook_ultra_v2_1_k.next_seq_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Number Reset Message
nyse_nyseequities_openbook_ultra_v2_1_k.sequence_number_reset_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.sequence_number_reset_message, buffer(offset, 0))
    local index = nyse_nyseequities_openbook_ultra_v2_1_k.sequence_number_reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_openbook_ultra_v2_1_k.sequence_number_reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_openbook_ultra_v2_1_k.sequence_number_reset_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Index Mapping Response Message: This message is sent by the NYSE in response to a Symbol
-- Index Request.

nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_response_message = {}

-- Size: Symbol Index Mapping Response Message
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_response_message.size =
  nyse_nyseequities_openbook_ultra_v2_1_k.symbol_11.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.filler_1.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index.size

-- Display: Symbol Index Mapping Response Message
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Index Mapping Response Message
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_response_message.fields = function(buffer, offset, packet, parent, symbol_index_mapping_response_message_index)
  local index = offset

  -- Implicit Symbol Index Mapping Response Message Index
  if symbol_index_mapping_response_message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.symbol_index_mapping_response_message_index, symbol_index_mapping_response_message_index)
    tree.set_generated(iteration)
  end

  -- Symbol 11: ASCII
  index, symbol_11 = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_11.dissect(buffer, index, packet, parent)

  -- Filler 1: Binary
  if show.padding then
    index, filler_1 = nyse_nyseequities_openbook_ultra_v2_1_k.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nyseequities_openbook_ultra_v2_1_k.filler_1.size
  end

  -- Symbol Index: Binary
  index, symbol_index = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Index Mapping Response Message
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_response_message.dissect = function(buffer, offset, packet, parent, symbol_index_mapping_response_message_index)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.symbol_index_mapping_response_message, buffer(offset, 0))
    local index = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_response_message.fields(buffer, offset, packet, parent, symbol_index_mapping_response_message_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_response_message.fields(buffer, offset, packet, parent, symbol_index_mapping_response_message_index)
  end
end

-----------------------------------------------------------------------
-- Symbol Index Mapping Response Messages

nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_response_messages = {}

-- Calculate size of: Symbol Index Mapping Response Messages
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_response_messages.size = function(buffer, offset)
  local index = 0

  -- Calculate field size from count
  local symbol_index_mapping_response_message_count = buffer(offset + index - 2, 1):uint()
  index = index + symbol_index_mapping_response_message_count * 16

  return index
end

-- Display: Symbol Index Mapping Response Messages
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_response_messages.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Index Mapping Response Messages
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_response_messages.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Message Count
  local message_count = buffer(offset - 2, 1):uint()

  -- Repeating: Symbol Index Mapping Response Message
  for symbol_index_mapping_response_message_index = 1, message_count do
    index, symbol_index_mapping_response_message = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_response_message.dissect(buffer, index, packet, parent, symbol_index_mapping_response_message_index)
  end

  return index
end

-- Dissect: Symbol Index Mapping Response Messages
nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_response_messages.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.symbol_index_mapping_response_messages, buffer(offset, 0))
    local index = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_response_messages.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_response_messages.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_response_messages.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

nyse_nyseequities_openbook_ultra_v2_1_k.payload = {}

-- Dispatch: Payload
nyse_nyseequities_openbook_ultra_v2_1_k.payload.dispatch = {
  [35] = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_response_messages.dissect,
  [1] = nyse_nyseequities_openbook_ultra_v2_1_k.sequence_number_reset_message.dissect,
  [2] = nyse_nyseequities_openbook_ultra_v2_1_k.heartbeat_message.dissect,
  [5] = nyse_nyseequities_openbook_ultra_v2_1_k.unavailable_message.dissect,
  [10] = nyse_nyseequities_openbook_ultra_v2_1_k.request_response_message.dissect,
  [19] = nyse_nyseequities_openbook_ultra_v2_1_k.heartbeat_subscription_message.dissect,
  [20] = nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_request_message.dissect,
  [22] = nyse_nyseequities_openbook_ultra_v2_1_k.book_refresh_request_message.dissect,
  [24] = nyse_nyseequities_openbook_ultra_v2_1_k.heartbeat_response_message.dissect,
  [27] = nyse_nyseequities_openbook_ultra_v2_1_k.extended_book_refresh_request_message.dissect,
  [34] = nyse_nyseequities_openbook_ultra_v2_1_k.symbol_index_mapping_request_message.dissect,
  [230] = nyse_nyseequities_openbook_ultra_v2_1_k.full_update_messages.dissect,
  [231] = nyse_nyseequities_openbook_ultra_v2_1_k.delta_update_messages.dissect,
}

-- Dissect: Payload
nyse_nyseequities_openbook_ultra_v2_1_k.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nyse_nyseequities_openbook_ultra_v2_1_k.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Packet Header: OpenBook Ultra packet header

nyse_nyseequities_openbook_ultra_v2_1_k.packet_header = {}

-- Size: Packet Header
nyse_nyseequities_openbook_ultra_v2_1_k.packet_header.size =
  nyse_nyseequities_openbook_ultra_v2_1_k.packet_size.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.message_type.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.sequence_number.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.timestamp.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.product_id.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_flag.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.message_count.size + 
  nyse_nyseequities_openbook_ultra_v2_1_k.link_flag.size

-- Display: Packet Header
nyse_nyseequities_openbook_ultra_v2_1_k.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nyse_nyseequities_openbook_ultra_v2_1_k.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Size: 2 Byte Unsigned Fixed Width Integer
  index, packet_size = nyse_nyseequities_openbook_ultra_v2_1_k.packet_size.dissect(buffer, index, packet, parent)

  -- Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 13 values
  index, message_type = nyse_nyseequities_openbook_ultra_v2_1_k.message_type.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = nyse_nyseequities_openbook_ultra_v2_1_k.sequence_number.dissect(buffer, index, packet, parent)

  -- Timestamp: 4 Byte Unsigned Fixed Width Integer
  index, timestamp = nyse_nyseequities_openbook_ultra_v2_1_k.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: 1 Byte Unsigned Fixed Width Integer Enum with 2 values
  index, product_id = nyse_nyseequities_openbook_ultra_v2_1_k.product_id.dissect(buffer, index, packet, parent)

  -- Retransmission Flag: 1 Byte Unsigned Fixed Width Integer Enum with 4 values
  index, retransmission_flag = nyse_nyseequities_openbook_ultra_v2_1_k.retransmission_flag.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = nyse_nyseequities_openbook_ultra_v2_1_k.message_count.dissect(buffer, index, packet, parent)

  -- Link Flag: 1 Byte Unsigned Fixed Width Integer
  index, link_flag = nyse_nyseequities_openbook_ultra_v2_1_k.link_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
nyse_nyseequities_openbook_ultra_v2_1_k.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k.fields.packet_header, buffer(offset, 0))
    local index = nyse_nyseequities_openbook_ultra_v2_1_k.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_openbook_ultra_v2_1_k.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_openbook_ultra_v2_1_k.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Ultra Udp Packet

nyse_nyseequities_openbook_ultra_v2_1_k.packet = {}

-- Verify required size of Udp packet
nyse_nyseequities_openbook_ultra_v2_1_k.packet.requiredsize = function(buffer)
  return buffer:len() >= nyse_nyseequities_openbook_ultra_v2_1_k.packet_header.size
end

-- Dissect Packet
nyse_nyseequities_openbook_ultra_v2_1_k.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 8 fields
  index, packet_header = nyse_nyseequities_openbook_ultra_v2_1_k.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 14, 2):uint()

  -- Payload: Runtime Type with 13 branches
  index = nyse_nyseequities_openbook_ultra_v2_1_k.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nyse_nyseequities_openbook_ultra_v2_1_k.init()
end

-- Dissector for Nyse NyseEquities OpenBook Ultra 2.1.k
function omi_nyse_nyseequities_openbook_ultra_v2_1_k.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nyse_nyseequities_openbook_ultra_v2_1_k.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nyse_nyseequities_openbook_ultra_v2_1_k, buffer(), omi_nyse_nyseequities_openbook_ultra_v2_1_k.description, "("..buffer:len().." Bytes)")
  return nyse_nyseequities_openbook_ultra_v2_1_k.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
nyse_nyseequities_openbook_ultra_v2_1_k.packet.fingerprint = function(buffer)
  if buffer:len() < 4 then
    return false
  end

  local message_type = buffer(2, 2):uint()

  -- Symbol Index Mapping Response Messages
  if message_type == 35 then
    return true
  end

  -- Sequence Number Reset Message
  if message_type == 1 then
    return true
  end

  -- Heartbeat Message
  if message_type == 2 then
    return true
  end

  -- Unavailable Message
  if message_type == 5 then
    return true
  end

  -- Request Response Message
  if message_type == 10 then
    return true
  end

  -- Heartbeat Subscription Message
  if message_type == 19 then
    return true
  end

  -- Retransmission Request Message
  if message_type == 20 then
    return true
  end

  -- Book Refresh Request Message
  if message_type == 22 then
    return true
  end

  -- Heartbeat Response Message
  if message_type == 24 then
    return true
  end

  -- Extended Book Refresh Request Message
  if message_type == 27 then
    return true
  end

  -- Symbol Index Mapping Request Message
  if message_type == 34 then
    return true
  end

  -- Full Update Messages
  if message_type == 230 then
    return true
  end

  -- Delta Update Messages
  if message_type == 231 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Product Id Field
nyse_nyseequities_openbook_ultra_v2_1_k.product_id.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 12 + 1 then
    return false
  end

  -- Attempt to read field
  local value = buffer(12, 1):uint()

  if value == 12 then
    return true
  end

  return false
end

-- Dissector Heuristic for Nyse NyseEquities OpenBook Ultra 2.1.k (Udp)
local function omi_nyse_nyseequities_openbook_ultra_v2_1_k_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nyse_nyseequities_openbook_ultra_v2_1_k.packet.requiredsize(buffer) then return false end

  -- Verify Product Id
  if not nyse_nyseequities_openbook_ultra_v2_1_k.product_id.verify(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not nyse_nyseequities_openbook_ultra_v2_1_k.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nyse_nyseequities_openbook_ultra_v2_1_k
  omi_nyse_nyseequities_openbook_ultra_v2_1_k.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nyse NyseEquities OpenBook Ultra 2.1.k
omi_nyse_nyseequities_openbook_ultra_v2_1_k:register_heuristic("udp", omi_nyse_nyseequities_openbook_ultra_v2_1_k_udp_heuristic)

-- Register Nyse NyseEquities OpenBook Ultra 2.1.k for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nyse_nyseequities_openbook_ultra_v2_1_k)
