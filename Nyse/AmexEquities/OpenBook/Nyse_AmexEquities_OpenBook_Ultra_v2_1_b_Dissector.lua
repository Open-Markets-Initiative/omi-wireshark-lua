-----------------------------------------------------------------------
-- Nyse AmexEquities OpenBook Ultra v2.1.b Lua Wireshark Dissector
--
-- Protocol:
--   Organization: New York Stock Exchange
--   Version: 2.1.b
--   Since: 2.1
--   Publication: Friday, March 9, 2018
--   Model: Nyse.AmexEquities.OpenBook.Ultra.v2.1.b
--   Specification: OpenBook_Ultra_Client_Spec_v2.1b.pdf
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

-- Nyse AmexEquities OpenBook Ultra 2.1.b Protocol
local omi_nyse_amexequities_openbook_ultra_v2_1_b = Proto("Omi.Nyse.AmexEquities.OpenBook.Ultra.v2.1.b", "Nyse AmexEquities OpenBook Ultra 2.1.b")

-- Protocol table
local nyse_amexequities_openbook_ultra_v2_1_b = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nyse AmexEquities OpenBook Ultra 2.1.b Fields
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.begin_seq_num = ProtoField.new("Begin Seq Num", "nyse.amexequities.openbook.ultra.v2.1.b.beginseqnum", ftypes.INT32, nil, nil, nil, "The beginning sequence number of the requested range of packets to be retransmitted.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.chg_qty = ProtoField.new("Chg Qty", "nyse.amexequities.openbook.ultra.v2.1.b.chgqty", ftypes.INT32, nil, nil, nil, "The volume of the event taking place (i.e. size of the order, cancel or execution).")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.delta_price_point = ProtoField.new("Delta Price Point", "nyse.amexequities.openbook.ultra.v2.1.b.deltapricepoint", ftypes.STRING, nil, nil, nil, "Delta Message Price Point")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.delta_size = ProtoField.new("Delta Size", "nyse.amexequities.openbook.ultra.v2.1.b.deltasize", ftypes.INT16, nil, nil, nil, "The number of bytes in this message including this field.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.end_seq_num = ProtoField.new("End Seq Num", "nyse.amexequities.openbook.ultra.v2.1.b.endseqnum", ftypes.INT32, nil, nil, nil, "The ending sequence number of the requested range of packets to be retransmitted.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.filler_1 = ProtoField.new("Filler 1", "nyse.amexequities.openbook.ultra.v2.1.b.filler1", ftypes.BYTES, nil, nil, nil, "Ignore any content.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.filler_2 = ProtoField.new("Filler 2", "nyse.amexequities.openbook.ultra.v2.1.b.filler2", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.full_price_point = ProtoField.new("Full Price Point", "nyse.amexequities.openbook.ultra.v2.1.b.fullpricepoint", ftypes.STRING, nil, nil, nil, "Full Message Price Point")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.link_flag = ProtoField.new("Link Flag", "nyse.amexequities.openbook.ultra.v2.1.b.linkflag", ftypes.UINT8, nil, nil, nil, "The sequence number of this packet in a refresh sequence. If RetransFlag is not 5 or 6, this field is set to 0.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.link_id_1 = ProtoField.new("Link Id 1", "nyse.amexequities.openbook.ultra.v2.1.b.linkid1", ftypes.INT32, nil, nil, nil, "Unique ID for an execution. Correlates to the Deal ID in the gateway Execution Report msg.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.link_id_2 = ProtoField.new("Link Id 2", "nyse.amexequities.openbook.ultra.v2.1.b.linkid2", ftypes.INT32, nil, nil, nil, "Unused. Ignore any content.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.link_id_3 = ProtoField.new("Link Id 3", "nyse.amexequities.openbook.ultra.v2.1.b.linkid3", ftypes.INT32, nil, nil, nil, "Unused. Ignore any content.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.message_count = ProtoField.new("Message Count", "nyse.amexequities.openbook.ultra.v2.1.b.messagecount", ftypes.UINT8, nil, nil, nil, "The number of messages following this header in the packet")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.message_type = ProtoField.new("Message Type", "nyse.amexequities.openbook.ultra.v2.1.b.messagetype", ftypes.UINT16, nil, nil, nil, "This field identifies the type of message")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.mpv = ProtoField.new("Mpv", "nyse.amexequities.openbook.ultra.v2.1.b.mpv", ftypes.INT16, nil, nil, nil, "The minimum price variation, also known as Tick, the minimum amount by which prices can differ.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.msg_type = ProtoField.new("Msg Type", "nyse.amexequities.openbook.ultra.v2.1.b.msgtype", ftypes.INT16, nil, nil, nil, "Unused. Any content will be ignored.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.next_sequence_number = ProtoField.new("Next Sequence Number", "nyse.amexequities.openbook.ultra.v2.1.b.nextsequencenumber", ftypes.INT32, nil, nil, nil, "The sequence number that will follow in the next packet. Always = 2.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.num_orders = ProtoField.new("Num Orders", "nyse.amexequities.openbook.ultra.v2.1.b.numorders", ftypes.INT16, nil, nil, nil, "The number of orders at this price point.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.packet_size = ProtoField.new("Packet Size", "nyse.amexequities.openbook.ultra.v2.1.b.packetsize", ftypes.UINT16, nil, nil, nil, "The size of the packet in bytes, excluding these two bytes")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.price_numerator = ProtoField.new("Price Numerator", "nyse.amexequities.openbook.ultra.v2.1.b.pricenumerator", ftypes.INT32, nil, nil, nil, "The price (numerator) of this price point. Use the PriceScaleCode to determine the true dollar value of the price point.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.price_scale_code = ProtoField.new("Price Scale Code", "nyse.amexequities.openbook.ultra.v2.1.b.pricescalecode", ftypes.INT8, nil, nil, nil, "The number of digits after the decimal place in all prices for this symbol.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.product_id = ProtoField.new("Product Id", "nyse.amexequities.openbook.ultra.v2.1.b.productid", ftypes.UINT8, nil, nil, nil, "Product identifier: 12 NYSE OpenBook Ultra, 62 NYSE American OpenBook Ultra")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.quote_condition = ProtoField.new("Quote Condition", "nyse.amexequities.openbook.ultra.v2.1.b.quotecondition", ftypes.STRING, nil, nil, nil, "The current quote condition for the symbol.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.reason_code = ProtoField.new("Reason Code", "nyse.amexequities.openbook.ultra.v2.1.b.reasoncode", ftypes.STRING, nil, nil, nil, "This field identifies why the volume at the price point was modified.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.reject_reason = ProtoField.new("Reject Reason", "nyse.amexequities.openbook.ultra.v2.1.b.rejectreason", ftypes.STRING, nil, nil, nil, "The reason why the request was rejected.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.reserved_1 = ProtoField.new("Reserved 1", "nyse.amexequities.openbook.ultra.v2.1.b.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.retransmission_flag = ProtoField.new("Retransmission Flag", "nyse.amexequities.openbook.ultra.v2.1.b.retransmissionflag", ftypes.UINT8, nil, nil, nil, "Indicates whether this packet contains original, retransmitted, or refresh message")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.sequence_number = ProtoField.new("Sequence Number", "nyse.amexequities.openbook.ultra.v2.1.b.sequencenumber", ftypes.UINT32, nil, nil, nil, "The packet sequence number. Incremented by 1 for each packet published in this channel except heartbeat packets.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.side = ProtoField.new("Side", "nyse.amexequities.openbook.ultra.v2.1.b.side", ftypes.STRING, nil, nil, nil, "The side of the order, Buy vs Sell.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.source_id = ProtoField.new("Source Id", "nyse.amexequities.openbook.ultra.v2.1.b.sourceid", ftypes.STRING, nil, nil, nil, "The ID of the client that sent the request, left justified and null padded.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.source_seq_num = ProtoField.new("Source Seq Num", "nyse.amexequities.openbook.ultra.v2.1.b.sourceseqnum", ftypes.INT32, nil, nil, nil, "The sequence number assigned by the client to the original request. It is returned by NYSE in this message for the client's identification purposes.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.source_session_id = ProtoField.new("Source Session Id", "nyse.amexequities.openbook.ultra.v2.1.b.sourcesessionid", ftypes.INT8, nil, nil, nil, "Unused. Ignore any content.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.source_time = ProtoField.new("Source Time", "nyse.amexequities.openbook.ultra.v2.1.b.sourcetime", ftypes.INT32, nil, nil, nil, "The time the event occurred in the matching engine, in milliseconds since midnight.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.source_time_micro_secs = ProtoField.new("Source Time Micro Secs", "nyse.amexequities.openbook.ultra.v2.1.b.sourcetimemicrosecs", ftypes.INT16, nil, nil, nil, "The number of microseconds that have elapsed within the millisecond published in the SourceTime field. If the ME event occurred at 13:12:56, 170 millisecs and 30 microsecs, this field will contain 30.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.status = ProtoField.new("Status", "nyse.amexequities.openbook.ultra.v2.1.b.status", ftypes.STRING, nil, nil, nil, "Status of the request.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.symbol_11 = ProtoField.new("Symbol 11", "nyse.amexequities.openbook.ultra.v2.1.b.symbol11", ftypes.STRING, nil, nil, nil, "The stock symbol in NYSE Symbology (the root, optionally followed by a space and a suffix), right-padded with NULLs.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.symbol_16 = ProtoField.new("Symbol 16", "nyse.amexequities.openbook.ultra.v2.1.b.symbol16", ftypes.STRING, nil, nil, nil, "A sequence of characters representing the symbol, padded with NULLs. The symbol contains the root, optionally followed by a space and an optional suffix in host format, for example \"IBM PRA\".")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.symbol_index = ProtoField.new("Symbol Index", "nyse.amexequities.openbook.ultra.v2.1.b.symbolindex", ftypes.INT32, nil, nil, nil, "The ID (from the last Full Refresh Update) of the symbol for which information is requested. 0 = Requesting all symbols in this channel.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.symbol_index_mapping_response_messages = ProtoField.new("Symbol Index Mapping Response Messages", "nyse.amexequities.openbook.ultra.v2.1.b.symbolindexmappingresponsemessages", ftypes.STRING)
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.symbol_seq_num = ProtoField.new("Symbol Seq Num", "nyse.amexequities.openbook.ultra.v2.1.b.symbolseqnum", ftypes.INT32, nil, nil, nil, "The sequence number of this message in the set of all messages for this symbol.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.timestamp = ProtoField.new("Timestamp", "nyse.amexequities.openbook.ultra.v2.1.b.timestamp", ftypes.UINT32, nil, nil, nil, "The time this packet was published, in milliseconds since midnight")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.trading_status = ProtoField.new("Trading Status", "nyse.amexequities.openbook.ultra.v2.1.b.tradingstatus", ftypes.STRING, nil, nil, nil, "The current trading status of the equity.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.update_size = ProtoField.new("Update Size", "nyse.amexequities.openbook.ultra.v2.1.b.updatesize", ftypes.INT16, nil, nil, nil, "The number of bytes in this message including this field.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.volume = ProtoField.new("Volume", "nyse.amexequities.openbook.ultra.v2.1.b.volume", ftypes.INT32, nil, nil, nil, "The total interest quantity at this price point.")

-- Nyse AmexEquities OpenBook Ultra 2.1.b Framing
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.packet = ProtoField.new("Packet", "nyse.amexequities.openbook.ultra.v2.1.b.packet", ftypes.STRING, nil, nil, nil, "Xdp Udp Packet")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.packet_header = ProtoField.new("Packet Header", "nyse.amexequities.openbook.ultra.v2.1.b.packetheader", ftypes.STRING)

-- Nyse AmexEquities OpenBook 2.1.b Application Messages
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.book_refresh_request_message = ProtoField.new("Book Refresh Request Message", "nyse.amexequities.openbook.ultra.v2.1.b.bookrefreshrequestmessage", ftypes.STRING, nil, nil, nil, "This message is sent by clients requesting a full book refresh.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.delta_update_message = ProtoField.new("Delta Update Message", "nyse.amexequities.openbook.ultra.v2.1.b.deltaupdatemessage", ftypes.STRING, nil, nil, nil, "A Delta Update message is published in response to events that occur in the book such as interest being added, executions, cancellations and interest routed to a different market.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.delta_update_message_body = ProtoField.new("Delta Update Message Body", "nyse.amexequities.openbook.ultra.v2.1.b.deltaupdatemessagebody", ftypes.STRING, nil, nil, nil, "A Delta Update message is published in response to events that occur in the book such as interest being added, executions, cancellations and interest routed to a different market.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.delta_update_messages = ProtoField.new("Delta Update Messages", "nyse.amexequities.openbook.ultra.v2.1.b.deltaupdatemessages", ftypes.STRING, nil, nil, nil, "A Delta Update message is published in response to events that occur in the book such as interest being added, executions, cancellations and interest routed to a different market.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.extended_book_refresh_request_message = ProtoField.new("Extended Book Refresh Request Message", "nyse.amexequities.openbook.ultra.v2.1.b.extendedbookrefreshrequestmessage", ftypes.STRING, nil, nil, nil, "The Extended Book Refresh Request message allows the client to request a refresh by symbol index as opposed to symbol, and to request a refresh of all symbols in a channel.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.full_update_message = ProtoField.new("Full Update Message", "nyse.amexequities.openbook.ultra.v2.1.b.fullupdatemessage", ftypes.STRING, nil, nil, nil, "This message contains the complete order book for a single symbol, with all price points, an aggregated quantity at each price point and symbol mapping information.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.full_update_message_body = ProtoField.new("Full Update Message Body", "nyse.amexequities.openbook.ultra.v2.1.b.fullupdatemessagebody", ftypes.STRING, nil, nil, nil, "This message contains the complete order book for a single symbol, with all price points, an aggregated quantity at each price point and symbol mapping information.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.full_update_messages = ProtoField.new("Full Update Messages", "nyse.amexequities.openbook.ultra.v2.1.b.fullupdatemessages", ftypes.STRING, nil, nil, nil, "This message contains the complete order book for a single symbol, with all price points, an aggregated quantity at each price point and symbol mapping information.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "nyse.amexequities.openbook.ultra.v2.1.b.heartbeatmessage", ftypes.BYTES, nil, nil, nil, "Ultra heartbeat message.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.heartbeat_response_message = ProtoField.new("Heartbeat Response Message", "nyse.amexequities.openbook.ultra.v2.1.b.heartbeatresponsemessage", ftypes.STRING, nil, nil, nil, "Clients that remain connected to the Request server intraday must respond within 120 seconds to any heartbeat received with a single message of this type in its own packet. This response demonstrates that the TCP connection is still alive and prevents the Request Server from closing the connection.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.heartbeat_subscription_message = ProtoField.new("Heartbeat Subscription Message", "nyse.amexequities.openbook.ultra.v2.1.b.heartbeatsubscriptionmessage", ftypes.BYTES, nil, nil, nil, "Heartbeat Subscription message.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.request_response_message = ProtoField.new("Request Response Message", "nyse.amexequities.openbook.ultra.v2.1.b.requestresponsemessage", ftypes.STRING, nil, nil, nil, "This message will be sent immediately via TCP/IP in response to the client's request for a retransmission, refresh, or Symbol Index information. The requested information will follow in the appropriate retransmission or refresh channel.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.retransmission_request_message = ProtoField.new("Retransmission Request Message", "nyse.amexequities.openbook.ultra.v2.1.b.retransmissionrequestmessage", ftypes.STRING, nil, nil, nil, "This message is sent by clients to request a retransmission of missed packets. In response, a Request Response message (type 10) will be sent back over the Request TCP connection, and the retransmitted packets will be delivered over the Retransmission channels.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.sequence_number_reset_message = ProtoField.new("Sequence Number Reset Message", "nyse.amexequities.openbook.ultra.v2.1.b.sequencenumberresetmessage", ftypes.STRING, nil, nil, nil, "This message is sent to reset the Packet Sequence Number.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.symbol_index_mapping_request_message = ProtoField.new("Symbol Index Mapping Request Message", "nyse.amexequities.openbook.ultra.v2.1.b.symbolindexmappingrequestmessage", ftypes.STRING, nil, nil, nil, "This message is sent by clients requesting a refresh of Symbol Index mapping information only.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.symbol_index_mapping_response_message = ProtoField.new("Symbol Index Mapping Response Message", "nyse.amexequities.openbook.ultra.v2.1.b.symbolindexmappingresponsemessage", ftypes.STRING, nil, nil, nil, "This message is sent by the NYSE in response to a Symbol Index Request. When requesting Symbol Index Mapping, the request must be sent to the symbol's corresponding channel, otherwise it will not be honored.")
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.unavailable_message = ProtoField.new("Unavailable Message", "nyse.amexequities.openbook.ultra.v2.1.b.unavailablemessage", ftypes.STRING, nil, nil, nil, "This message will be sent over the Retransmission multicast channels to inform the clients of unavailability of a range of messages for which they have requested a retransmission.")

-- Nyse AmexEquities OpenBook Ultra 2.1.b Generated Fields
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.delta_update_message_index = ProtoField.new("Delta Update Message Index", "nyse.amexequities.openbook.ultra.v2.1.b.deltaupdatemessageindex", ftypes.UINT16)
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.full_update_message_index = ProtoField.new("Full Update Message Index", "nyse.amexequities.openbook.ultra.v2.1.b.fullupdatemessageindex", ftypes.UINT16)
omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.symbol_index_mapping_response_message_index = ProtoField.new("Symbol Index Mapping Response Message Index", "nyse.amexequities.openbook.ultra.v2.1.b.symbolindexmappingresponsemessageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nyse_amexequities_openbook_ultra_v2_1_b.experts.undecoded = ProtoExpert.new("nyse.amexequities.openbook.ultra.v2.1.b.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nyse_amexequities_openbook_ultra_v2_1_b.experts.trailing_bytes = ProtoExpert.new("nyse.amexequities.openbook.ultra.v2.1.b.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Nyse AmexEquities OpenBook Ultra 2.1.b Formatting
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
nyse_amexequities_openbook_ultra_v2_1_b.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nyse AmexEquities OpenBook Ultra 2.1.b Element Dissection Options
show.application_messages = true
show.repeating_groups = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Nyse AmexEquities OpenBook Ultra 2.1.b Show Options
omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.show_application_messages then
    show.application_messages = omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.show_application_messages
  end
  if show.headers ~= omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.show_headers then
    show.headers = omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.show_headers
  end
  if show.padding ~= omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.show_padding then
    show.padding = omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.show_padding
  end
  if show.repeating_groups ~= omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.show_repeating_groups then
    show.repeating_groups = omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.show_repeating_groups
  end
  if show.structs ~= omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.show_structs then
    show.structs = omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.show_structs
  end
  if show.indexes ~= omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.show_indexes then
    show.indexes = omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.show_indexes
  end
  if nyse_amexequities_openbook_ultra_v2_1_b.timestamp_format ~= omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.timestamp_format then
    nyse_amexequities_openbook_ultra_v2_1_b.timestamp_format = omi_nyse_amexequities_openbook_ultra_v2_1_b.prefs.timestamp_format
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
-- Nyse AmexEquities OpenBook Ultra 2.1.b Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Begin Seq Num: The beginning sequence number of the requested range of packets to be
-- retransmitted.

nyse_amexequities_openbook_ultra_v2_1_b.begin_seq_num = {}

-- Size: Begin Seq Num
nyse_amexequities_openbook_ultra_v2_1_b.begin_seq_num.size = 4

-- Parse: Begin Seq Num
nyse_amexequities_openbook_ultra_v2_1_b.begin_seq_num.parse = TvbRange.int

-- Display: Begin Seq Num
nyse_amexequities_openbook_ultra_v2_1_b.begin_seq_num.display = function(value)
  return "Begin Seq Num: "..value
end

-- Dissect: Begin Seq Num
nyse_amexequities_openbook_ultra_v2_1_b.begin_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.begin_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.begin_seq_num.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.begin_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.begin_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Chg Qty: The volume of the event taking place (i.e. size of the order, cancel or execution).

nyse_amexequities_openbook_ultra_v2_1_b.chg_qty = {}

-- Size: Chg Qty
nyse_amexequities_openbook_ultra_v2_1_b.chg_qty.size = 4

-- Parse: Chg Qty
nyse_amexequities_openbook_ultra_v2_1_b.chg_qty.parse = TvbRange.int

-- Display: Chg Qty
nyse_amexequities_openbook_ultra_v2_1_b.chg_qty.display = function(value)
  return "Chg Qty: "..value
end

-- Dissect: Chg Qty
nyse_amexequities_openbook_ultra_v2_1_b.chg_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.chg_qty.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.chg_qty.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.chg_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.chg_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delta Size: The number of bytes in this message including this field.

nyse_amexequities_openbook_ultra_v2_1_b.delta_size = {}

-- Size: Delta Size
nyse_amexequities_openbook_ultra_v2_1_b.delta_size.size = 2

-- Parse: Delta Size
nyse_amexequities_openbook_ultra_v2_1_b.delta_size.parse = TvbRange.int

-- Display: Delta Size
nyse_amexequities_openbook_ultra_v2_1_b.delta_size.display = function(value)
  return "Delta Size: "..value
end

-- Dissect: Delta Size
nyse_amexequities_openbook_ultra_v2_1_b.delta_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.delta_size.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.delta_size.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.delta_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.delta_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Seq Num: The ending sequence number of the requested range of packets to be retransmitted.

nyse_amexequities_openbook_ultra_v2_1_b.end_seq_num = {}

-- Size: End Seq Num
nyse_amexequities_openbook_ultra_v2_1_b.end_seq_num.size = 4

-- Parse: End Seq Num
nyse_amexequities_openbook_ultra_v2_1_b.end_seq_num.parse = TvbRange.int

-- Display: End Seq Num
nyse_amexequities_openbook_ultra_v2_1_b.end_seq_num.display = function(value)
  return "End Seq Num: "..value
end

-- Dissect: End Seq Num
nyse_amexequities_openbook_ultra_v2_1_b.end_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.end_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.end_seq_num.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.end_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.end_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 1: Ignore any content.

nyse_amexequities_openbook_ultra_v2_1_b.filler_1 = {}

-- Size: Filler 1
nyse_amexequities_openbook_ultra_v2_1_b.filler_1.size = 1

-- Parse: Filler 1
nyse_amexequities_openbook_ultra_v2_1_b.filler_1.parse = TvbRange.bytes

-- Display: Filler 1
nyse_amexequities_openbook_ultra_v2_1_b.filler_1.display = function(value)
  return "Filler 1: "..value
end

-- Dissect: Filler 1
nyse_amexequities_openbook_ultra_v2_1_b.filler_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.filler_1.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.filler_1.parse(range):tohex(false, " ")
  local display = nyse_amexequities_openbook_ultra_v2_1_b.filler_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.filler_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 2: Reserved for future use.

nyse_amexequities_openbook_ultra_v2_1_b.filler_2 = {}

-- Size: Filler 2
nyse_amexequities_openbook_ultra_v2_1_b.filler_2.size = 2

-- Parse: Filler 2
nyse_amexequities_openbook_ultra_v2_1_b.filler_2.parse = TvbRange.bytes

-- Display: Filler 2
nyse_amexequities_openbook_ultra_v2_1_b.filler_2.display = function(value)
  return "Filler 2: "..value
end

-- Dissect: Filler 2
nyse_amexequities_openbook_ultra_v2_1_b.filler_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.filler_2.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.filler_2.parse(range):tohex(false, " ")
  local display = nyse_amexequities_openbook_ultra_v2_1_b.filler_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.filler_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Link Flag: The sequence number of this packet in a refresh sequence. If RetransFlag is not 5 or
-- 6, this field is set to 0.

nyse_amexequities_openbook_ultra_v2_1_b.link_flag = {}

-- Size: Link Flag
nyse_amexequities_openbook_ultra_v2_1_b.link_flag.size = 1

-- Parse: Link Flag
nyse_amexequities_openbook_ultra_v2_1_b.link_flag.parse = TvbRange.uint

-- Display: Link Flag
nyse_amexequities_openbook_ultra_v2_1_b.link_flag.display = function(value)
  return "Link Flag: "..value
end

-- Dissect: Link Flag
nyse_amexequities_openbook_ultra_v2_1_b.link_flag.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.link_flag.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.link_flag.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.link_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.link_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Link Id 1: Unique ID for an execution. Correlates to the Deal ID in the gateway Execution Report
-- msg.

nyse_amexequities_openbook_ultra_v2_1_b.link_id_1 = {}

-- Size: Link Id 1
nyse_amexequities_openbook_ultra_v2_1_b.link_id_1.size = 4

-- Parse: Link Id 1
nyse_amexequities_openbook_ultra_v2_1_b.link_id_1.parse = TvbRange.int

-- Display: Link Id 1
nyse_amexequities_openbook_ultra_v2_1_b.link_id_1.display = function(value)
  return "Link Id 1: "..value
end

-- Dissect: Link Id 1
nyse_amexequities_openbook_ultra_v2_1_b.link_id_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.link_id_1.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.link_id_1.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.link_id_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.link_id_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Link Id 2: Unused. Ignore any content.

nyse_amexequities_openbook_ultra_v2_1_b.link_id_2 = {}

-- Size: Link Id 2
nyse_amexequities_openbook_ultra_v2_1_b.link_id_2.size = 4

-- Parse: Link Id 2
nyse_amexequities_openbook_ultra_v2_1_b.link_id_2.parse = TvbRange.int

-- Display: Link Id 2
nyse_amexequities_openbook_ultra_v2_1_b.link_id_2.display = function(value)
  return "Link Id 2: "..value
end

-- Dissect: Link Id 2
nyse_amexequities_openbook_ultra_v2_1_b.link_id_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.link_id_2.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.link_id_2.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.link_id_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.link_id_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Link Id 3: Unused. Ignore any content.

nyse_amexequities_openbook_ultra_v2_1_b.link_id_3 = {}

-- Size: Link Id 3
nyse_amexequities_openbook_ultra_v2_1_b.link_id_3.size = 4

-- Parse: Link Id 3
nyse_amexequities_openbook_ultra_v2_1_b.link_id_3.parse = TvbRange.int

-- Display: Link Id 3
nyse_amexequities_openbook_ultra_v2_1_b.link_id_3.display = function(value)
  return "Link Id 3: "..value
end

-- Dissect: Link Id 3
nyse_amexequities_openbook_ultra_v2_1_b.link_id_3.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.link_id_3.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.link_id_3.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.link_id_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.link_id_3, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Count: The number of messages following this header in the packet

nyse_amexequities_openbook_ultra_v2_1_b.message_count = {}

-- Size: Message Count
nyse_amexequities_openbook_ultra_v2_1_b.message_count.size = 1

-- Parse: Message Count
nyse_amexequities_openbook_ultra_v2_1_b.message_count.parse = TvbRange.uint

-- Display: Message Count
nyse_amexequities_openbook_ultra_v2_1_b.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nyse_amexequities_openbook_ultra_v2_1_b.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.message_count.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.message_count.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: This field identifies the type of message

nyse_amexequities_openbook_ultra_v2_1_b.message_type = {}

-- Size: Message Type
nyse_amexequities_openbook_ultra_v2_1_b.message_type.size = 2

-- Parse: Message Type
nyse_amexequities_openbook_ultra_v2_1_b.message_type.parse = TvbRange.uint

-- Display: Message Type
nyse_amexequities_openbook_ultra_v2_1_b.message_type.labels = {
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

nyse_amexequities_openbook_ultra_v2_1_b.message_type.display = function(value)
  return nyse_amexequities_openbook_ultra_v2_1_b.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nyse_amexequities_openbook_ultra_v2_1_b.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.message_type.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.message_type.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mpv: The minimum price variation, also known as Tick, the minimum amount by which prices can
-- differ.

nyse_amexequities_openbook_ultra_v2_1_b.mpv = {}

-- Size: Mpv
nyse_amexequities_openbook_ultra_v2_1_b.mpv.size = 2

-- Parse: Mpv
nyse_amexequities_openbook_ultra_v2_1_b.mpv.parse = TvbRange.int

-- Display: Mpv
nyse_amexequities_openbook_ultra_v2_1_b.mpv.display = function(value)
  return "Mpv: "..value
end

-- Dissect: Mpv
nyse_amexequities_openbook_ultra_v2_1_b.mpv.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.mpv.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.mpv.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.mpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.mpv, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Type: Unused. Any content will be ignored.

nyse_amexequities_openbook_ultra_v2_1_b.msg_type = {}

-- Size: Msg Type
nyse_amexequities_openbook_ultra_v2_1_b.msg_type.size = 2

-- Parse: Msg Type
nyse_amexequities_openbook_ultra_v2_1_b.msg_type.parse = TvbRange.int

-- Display: Msg Type
nyse_amexequities_openbook_ultra_v2_1_b.msg_type.display = function(value)
  return "Msg Type: "..value
end

-- Dissect: Msg Type
nyse_amexequities_openbook_ultra_v2_1_b.msg_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.msg_type.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.msg_type.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.msg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.msg_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Next Sequence Number: The sequence number that will follow in the next packet. Always = 2.

nyse_amexequities_openbook_ultra_v2_1_b.next_sequence_number = {}

-- Size: Next Sequence Number
nyse_amexequities_openbook_ultra_v2_1_b.next_sequence_number.size = 4

-- Parse: Next Sequence Number
nyse_amexequities_openbook_ultra_v2_1_b.next_sequence_number.parse = TvbRange.int

-- Display: Next Sequence Number
nyse_amexequities_openbook_ultra_v2_1_b.next_sequence_number.display = function(value)
  return "Next Sequence Number: "..value
end

-- Dissect: Next Sequence Number
nyse_amexequities_openbook_ultra_v2_1_b.next_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.next_sequence_number.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.next_sequence_number.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.next_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.next_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Num Orders: The number of orders at this price point.

nyse_amexequities_openbook_ultra_v2_1_b.num_orders = {}

-- Size: Num Orders
nyse_amexequities_openbook_ultra_v2_1_b.num_orders.size = 2

-- Parse: Num Orders
nyse_amexequities_openbook_ultra_v2_1_b.num_orders.parse = TvbRange.int

-- Display: Num Orders
nyse_amexequities_openbook_ultra_v2_1_b.num_orders.display = function(value)
  return "Num Orders: "..value
end

-- Dissect: Num Orders
nyse_amexequities_openbook_ultra_v2_1_b.num_orders.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.num_orders.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.num_orders.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.num_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.num_orders, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Size: The size of the packet in bytes, excluding these two bytes

nyse_amexequities_openbook_ultra_v2_1_b.packet_size = {}

-- Size: Packet Size
nyse_amexequities_openbook_ultra_v2_1_b.packet_size.size = 2

-- Parse: Packet Size
nyse_amexequities_openbook_ultra_v2_1_b.packet_size.parse = TvbRange.uint

-- Display: Packet Size
nyse_amexequities_openbook_ultra_v2_1_b.packet_size.display = function(value)
  return "Packet Size: "..value
end

-- Dissect: Packet Size
nyse_amexequities_openbook_ultra_v2_1_b.packet_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.packet_size.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.packet_size.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.packet_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.packet_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Numerator: The price (numerator) of this price point. Use the PriceScaleCode to determine
-- the true dollar value of the price point.

nyse_amexequities_openbook_ultra_v2_1_b.price_numerator = {}

-- Size: Price Numerator
nyse_amexequities_openbook_ultra_v2_1_b.price_numerator.size = 4

-- Parse: Price Numerator
nyse_amexequities_openbook_ultra_v2_1_b.price_numerator.parse = TvbRange.int

-- Display: Price Numerator
nyse_amexequities_openbook_ultra_v2_1_b.price_numerator.display = function(value)
  return "Price Numerator: "..value
end

-- Dissect: Price Numerator
nyse_amexequities_openbook_ultra_v2_1_b.price_numerator.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.price_numerator.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.price_numerator.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.price_numerator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.price_numerator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Scale Code: The number of digits after the decimal place in all prices for this symbol.

nyse_amexequities_openbook_ultra_v2_1_b.price_scale_code = {}

-- Size: Price Scale Code
nyse_amexequities_openbook_ultra_v2_1_b.price_scale_code.size = 1

-- Parse: Price Scale Code
nyse_amexequities_openbook_ultra_v2_1_b.price_scale_code.parse = TvbRange.int

-- Display: Price Scale Code
nyse_amexequities_openbook_ultra_v2_1_b.price_scale_code.display = function(value)
  return "Price Scale Code: "..value
end

-- Dissect: Price Scale Code
nyse_amexequities_openbook_ultra_v2_1_b.price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.price_scale_code.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.price_scale_code.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.price_scale_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Id: Product identifier: 12 NYSE OpenBook Ultra, 62 NYSE American OpenBook Ultra

nyse_amexequities_openbook_ultra_v2_1_b.product_id = {}

-- Size: Product Id
nyse_amexequities_openbook_ultra_v2_1_b.product_id.size = 1

-- Parse: Product Id
nyse_amexequities_openbook_ultra_v2_1_b.product_id.parse = TvbRange.uint

-- Display: Product Id
nyse_amexequities_openbook_ultra_v2_1_b.product_id.display = function(value)
  if value == 62 then
    return "Product Id: Amex OpenBook Ultra (62)"
  end

  return "Product Id: Unknown("..value..")"
end

-- Dissect: Product Id
nyse_amexequities_openbook_ultra_v2_1_b.product_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.product_id.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.product_id.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.product_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Condition: The current quote condition for the symbol.

nyse_amexequities_openbook_ultra_v2_1_b.quote_condition = {}

-- Size: Quote Condition
nyse_amexequities_openbook_ultra_v2_1_b.quote_condition.size = 1

-- Display: Quote Condition
nyse_amexequities_openbook_ultra_v2_1_b.quote_condition.display = function(value)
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
nyse_amexequities_openbook_ultra_v2_1_b.quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.quote_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexequities_openbook_ultra_v2_1_b.quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.quote_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reason Code: This field identifies why the volume at the price point was modified.

nyse_amexequities_openbook_ultra_v2_1_b.reason_code = {}

-- Size: Reason Code
nyse_amexequities_openbook_ultra_v2_1_b.reason_code.size = 1

-- Display: Reason Code
nyse_amexequities_openbook_ultra_v2_1_b.reason_code.display = function(value)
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
nyse_amexequities_openbook_ultra_v2_1_b.reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.reason_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexequities_openbook_ultra_v2_1_b.reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.reason_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reject Reason: The reason why the request was rejected.

nyse_amexequities_openbook_ultra_v2_1_b.reject_reason = {}

-- Size: Reject Reason
nyse_amexequities_openbook_ultra_v2_1_b.reject_reason.size = 1

-- Display: Reject Reason
nyse_amexequities_openbook_ultra_v2_1_b.reject_reason.display = function(value)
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
nyse_amexequities_openbook_ultra_v2_1_b.reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexequities_openbook_ultra_v2_1_b.reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: Reserved for future use.

nyse_amexequities_openbook_ultra_v2_1_b.reserved_1 = {}

-- Size: Reserved 1
nyse_amexequities_openbook_ultra_v2_1_b.reserved_1.size = 1

-- Parse: Reserved 1
nyse_amexequities_openbook_ultra_v2_1_b.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nyse_amexequities_openbook_ultra_v2_1_b.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nyse_amexequities_openbook_ultra_v2_1_b.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.reserved_1.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.reserved_1.parse(range):tohex(false, " ")
  local display = nyse_amexequities_openbook_ultra_v2_1_b.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Retransmission Flag: Indicates whether this packet contains original, retransmitted, or refresh
-- message

nyse_amexequities_openbook_ultra_v2_1_b.retransmission_flag = {}

-- Size: Retransmission Flag
nyse_amexequities_openbook_ultra_v2_1_b.retransmission_flag.size = 1

-- Parse: Retransmission Flag
nyse_amexequities_openbook_ultra_v2_1_b.retransmission_flag.parse = TvbRange.uint

-- Display: Retransmission Flag
nyse_amexequities_openbook_ultra_v2_1_b.retransmission_flag.display = function(value)
  return "Retransmission Flag: "..value
end

-- Dissect: Retransmission Flag
nyse_amexequities_openbook_ultra_v2_1_b.retransmission_flag.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.retransmission_flag.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.retransmission_flag.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.retransmission_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.retransmission_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: The packet sequence number. Incremented by 1 for each packet published in this
-- channel except heartbeat packets.

nyse_amexequities_openbook_ultra_v2_1_b.sequence_number = {}

-- Size: Sequence Number
nyse_amexequities_openbook_ultra_v2_1_b.sequence_number.size = 4

-- Parse: Sequence Number
nyse_amexequities_openbook_ultra_v2_1_b.sequence_number.parse = TvbRange.uint

-- Display: Sequence Number
nyse_amexequities_openbook_ultra_v2_1_b.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nyse_amexequities_openbook_ultra_v2_1_b.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.sequence_number.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.sequence_number.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: The side of the order, Buy vs Sell.

nyse_amexequities_openbook_ultra_v2_1_b.side = {}

-- Size: Side
nyse_amexequities_openbook_ultra_v2_1_b.side.size = 1

-- Display: Side
nyse_amexequities_openbook_ultra_v2_1_b.side.display = function(value)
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
nyse_amexequities_openbook_ultra_v2_1_b.side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexequities_openbook_ultra_v2_1_b.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Id: The ID of the client that sent the request, left justified and null padded.

nyse_amexequities_openbook_ultra_v2_1_b.source_id = {}

-- Size: Source Id
nyse_amexequities_openbook_ultra_v2_1_b.source_id.size = 20

-- Display: Source Id
nyse_amexequities_openbook_ultra_v2_1_b.source_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Source Id: No Value"
  end

  return "Source Id: "..value
end

-- Dissect: Source Id
nyse_amexequities_openbook_ultra_v2_1_b.source_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.source_id.size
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

  local display = nyse_amexequities_openbook_ultra_v2_1_b.source_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.source_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Seq Num: The sequence number assigned by the client to the original request. It is
-- returned by NYSE in this message for the client's identification purposes.

nyse_amexequities_openbook_ultra_v2_1_b.source_seq_num = {}

-- Size: Source Seq Num
nyse_amexequities_openbook_ultra_v2_1_b.source_seq_num.size = 4

-- Parse: Source Seq Num
nyse_amexequities_openbook_ultra_v2_1_b.source_seq_num.parse = TvbRange.int

-- Display: Source Seq Num
nyse_amexequities_openbook_ultra_v2_1_b.source_seq_num.display = function(value)
  return "Source Seq Num: "..value
end

-- Dissect: Source Seq Num
nyse_amexequities_openbook_ultra_v2_1_b.source_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.source_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.source_seq_num.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.source_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.source_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Session Id: Unused. Ignore any content.

nyse_amexequities_openbook_ultra_v2_1_b.source_session_id = {}

-- Size: Source Session Id
nyse_amexequities_openbook_ultra_v2_1_b.source_session_id.size = 1

-- Parse: Source Session Id
nyse_amexequities_openbook_ultra_v2_1_b.source_session_id.parse = TvbRange.int

-- Display: Source Session Id
nyse_amexequities_openbook_ultra_v2_1_b.source_session_id.display = function(value)
  return "Source Session Id: "..value
end

-- Dissect: Source Session Id
nyse_amexequities_openbook_ultra_v2_1_b.source_session_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.source_session_id.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.source_session_id.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.source_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.source_session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Time: The time the event occurred in the matching engine, in milliseconds since midnight.

nyse_amexequities_openbook_ultra_v2_1_b.source_time = {}

-- Size: Source Time
nyse_amexequities_openbook_ultra_v2_1_b.source_time.size = 4

-- Parse: Source Time
nyse_amexequities_openbook_ultra_v2_1_b.source_time.parse = TvbRange.int

-- Display: Source Time
nyse_amexequities_openbook_ultra_v2_1_b.source_time.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nyse_amexequities_openbook_ultra_v2_1_b.timestamp_format == 0 then
    return "Source Time: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(value / 1000)
  local milliseconds = value % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if nyse_amexequities_openbook_ultra_v2_1_b.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nyse_amexequities_openbook_ultra_v2_1_b.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Source Time: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%03d", milliseconds).." America/New York"
      end

      local format = nyse_amexequities_openbook_ultra_v2_1_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Source Time: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Source Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Source Time
nyse_amexequities_openbook_ultra_v2_1_b.source_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.source_time.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.source_time.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.source_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.source_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Time Micro Secs: The number of microseconds that have elapsed within the millisecond
-- published in the SourceTime field. If the ME event occurred at 13:12:56, 170 millisecs and 30
-- microsecs, this field will contain 30.

nyse_amexequities_openbook_ultra_v2_1_b.source_time_micro_secs = {}

-- Size: Source Time Micro Secs
nyse_amexequities_openbook_ultra_v2_1_b.source_time_micro_secs.size = 2

-- Parse: Source Time Micro Secs
nyse_amexequities_openbook_ultra_v2_1_b.source_time_micro_secs.parse = TvbRange.int

-- Display: Source Time Micro Secs
nyse_amexequities_openbook_ultra_v2_1_b.source_time_micro_secs.display = function(value)
  return "Source Time Micro Secs: "..value
end

-- Dissect: Source Time Micro Secs
nyse_amexequities_openbook_ultra_v2_1_b.source_time_micro_secs.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.source_time_micro_secs.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.source_time_micro_secs.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.source_time_micro_secs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.source_time_micro_secs, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status: Status of the request.

nyse_amexequities_openbook_ultra_v2_1_b.status = {}

-- Size: Status
nyse_amexequities_openbook_ultra_v2_1_b.status.size = 1

-- Display: Status
nyse_amexequities_openbook_ultra_v2_1_b.status.display = function(value)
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
nyse_amexequities_openbook_ultra_v2_1_b.status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexequities_openbook_ultra_v2_1_b.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol 11: The stock symbol in NYSE Symbology (the root, optionally followed by a space and a
-- suffix), right-padded with NULLs.

nyse_amexequities_openbook_ultra_v2_1_b.symbol_11 = {}

-- Size: Symbol 11
nyse_amexequities_openbook_ultra_v2_1_b.symbol_11.size = 11

-- Display: Symbol 11
nyse_amexequities_openbook_ultra_v2_1_b.symbol_11.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol 11: No Value"
  end

  return "Symbol 11: "..value
end

-- Dissect: Symbol 11
nyse_amexequities_openbook_ultra_v2_1_b.symbol_11.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.symbol_11.size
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

  local display = nyse_amexequities_openbook_ultra_v2_1_b.symbol_11.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.symbol_11, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol 16: A sequence of characters representing the symbol, padded with NULLs. The symbol
-- contains the root, optionally followed by a space and an optional suffix in host format, for
-- example "IBM PRA".

nyse_amexequities_openbook_ultra_v2_1_b.symbol_16 = {}

-- Size: Symbol 16
nyse_amexequities_openbook_ultra_v2_1_b.symbol_16.size = 16

-- Display: Symbol 16
nyse_amexequities_openbook_ultra_v2_1_b.symbol_16.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol 16: No Value"
  end

  return "Symbol 16: "..value
end

-- Dissect: Symbol 16
nyse_amexequities_openbook_ultra_v2_1_b.symbol_16.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.symbol_16.size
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

  local display = nyse_amexequities_openbook_ultra_v2_1_b.symbol_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.symbol_16, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Index: The ID (from the last Full Refresh Update) of the symbol for which information is
-- requested. 0 = Requesting all symbols in this channel.

nyse_amexequities_openbook_ultra_v2_1_b.symbol_index = {}

-- Size: Symbol Index
nyse_amexequities_openbook_ultra_v2_1_b.symbol_index.size = 4

-- Parse: Symbol Index
nyse_amexequities_openbook_ultra_v2_1_b.symbol_index.parse = TvbRange.int

-- Display: Symbol Index
nyse_amexequities_openbook_ultra_v2_1_b.symbol_index.display = function(value)
  return "Symbol Index: "..value
end

-- Dissect: Symbol Index
nyse_amexequities_openbook_ultra_v2_1_b.symbol_index.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.symbol_index.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.symbol_index.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.symbol_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.symbol_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Seq Num: The sequence number of this message in the set of all messages for this symbol.

nyse_amexequities_openbook_ultra_v2_1_b.symbol_seq_num = {}

-- Size: Symbol Seq Num
nyse_amexequities_openbook_ultra_v2_1_b.symbol_seq_num.size = 4

-- Parse: Symbol Seq Num
nyse_amexequities_openbook_ultra_v2_1_b.symbol_seq_num.parse = TvbRange.int

-- Display: Symbol Seq Num
nyse_amexequities_openbook_ultra_v2_1_b.symbol_seq_num.display = function(value)
  return "Symbol Seq Num: "..value
end

-- Dissect: Symbol Seq Num
nyse_amexequities_openbook_ultra_v2_1_b.symbol_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.symbol_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.symbol_seq_num.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.symbol_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.symbol_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp: The time this packet was published, in milliseconds since midnight

nyse_amexequities_openbook_ultra_v2_1_b.timestamp = {}

-- Size: Timestamp
nyse_amexequities_openbook_ultra_v2_1_b.timestamp.size = 4

-- Parse: Timestamp
nyse_amexequities_openbook_ultra_v2_1_b.timestamp.parse = TvbRange.uint

-- Display: Timestamp
nyse_amexequities_openbook_ultra_v2_1_b.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nyse_amexequities_openbook_ultra_v2_1_b.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(value / 1000)
  local milliseconds = value % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if nyse_amexequities_openbook_ultra_v2_1_b.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nyse_amexequities_openbook_ultra_v2_1_b.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%03d", milliseconds).." America/New York"
      end

      local format = nyse_amexequities_openbook_ultra_v2_1_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Timestamp
nyse_amexequities_openbook_ultra_v2_1_b.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.timestamp.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.timestamp.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.timestamp, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Status: The current trading status of the equity.

nyse_amexequities_openbook_ultra_v2_1_b.trading_status = {}

-- Size: Trading Status
nyse_amexequities_openbook_ultra_v2_1_b.trading_status.size = 1

-- Display: Trading Status
nyse_amexequities_openbook_ultra_v2_1_b.trading_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trading Status: No Value"
  end

  if value == "P" then
    return "Trading Status: Pre Opening (P)"
  end
  if value == "E" then
    return "Trading Status: Early Session (E)"
  end
  if value == "B" then
    return "Trading Status: Begin Accepting Orders (B)"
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
nyse_amexequities_openbook_ultra_v2_1_b.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.trading_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexequities_openbook_ultra_v2_1_b.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.trading_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Update Size: The number of bytes in this message including this field.

nyse_amexequities_openbook_ultra_v2_1_b.update_size = {}

-- Size: Update Size
nyse_amexequities_openbook_ultra_v2_1_b.update_size.size = 2

-- Parse: Update Size
nyse_amexequities_openbook_ultra_v2_1_b.update_size.parse = TvbRange.int

-- Display: Update Size
nyse_amexequities_openbook_ultra_v2_1_b.update_size.display = function(value)
  return "Update Size: "..value
end

-- Dissect: Update Size
nyse_amexequities_openbook_ultra_v2_1_b.update_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.update_size.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.update_size.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.update_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.update_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume: The total interest quantity at this price point.

nyse_amexequities_openbook_ultra_v2_1_b.volume = {}

-- Size: Volume
nyse_amexequities_openbook_ultra_v2_1_b.volume.size = 4

-- Parse: Volume
nyse_amexequities_openbook_ultra_v2_1_b.volume.parse = TvbRange.int

-- Display: Volume
nyse_amexequities_openbook_ultra_v2_1_b.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nyse_amexequities_openbook_ultra_v2_1_b.volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_openbook_ultra_v2_1_b.volume.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_openbook_ultra_v2_1_b.volume.parse(range)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.volume, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nyse AmexEquities OpenBook Ultra 2.1.b
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Delta Price Point: Delta Message Price Point

nyse_amexequities_openbook_ultra_v2_1_b.delta_price_point = {}

-- Size: Delta Price Point
nyse_amexequities_openbook_ultra_v2_1_b.delta_price_point.size =
  nyse_amexequities_openbook_ultra_v2_1_b.price_numerator.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.volume.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.chg_qty.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.num_orders.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.side.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.reason_code.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.link_id_1.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.link_id_2.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.link_id_3.size

-- Display: Delta Price Point
nyse_amexequities_openbook_ultra_v2_1_b.delta_price_point.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delta Price Point
nyse_amexequities_openbook_ultra_v2_1_b.delta_price_point.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price Numerator: Binary
  index, price_numerator = nyse_amexequities_openbook_ultra_v2_1_b.price_numerator.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_amexequities_openbook_ultra_v2_1_b.volume.dissect(buffer, index, packet, parent)

  -- Chg Qty: Binary
  index, chg_qty = nyse_amexequities_openbook_ultra_v2_1_b.chg_qty.dissect(buffer, index, packet, parent)

  -- Num Orders: Binary
  index, num_orders = nyse_amexequities_openbook_ultra_v2_1_b.num_orders.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_amexequities_openbook_ultra_v2_1_b.side.dissect(buffer, index, packet, parent)

  -- Reason Code: ASCII
  index, reason_code = nyse_amexequities_openbook_ultra_v2_1_b.reason_code.dissect(buffer, index, packet, parent)

  -- Link Id 1: Binary
  index, link_id_1 = nyse_amexequities_openbook_ultra_v2_1_b.link_id_1.dissect(buffer, index, packet, parent)

  -- Link Id 2: Binary
  index, link_id_2 = nyse_amexequities_openbook_ultra_v2_1_b.link_id_2.dissect(buffer, index, packet, parent)

  -- Link Id 3: Binary
  index, link_id_3 = nyse_amexequities_openbook_ultra_v2_1_b.link_id_3.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delta Price Point
nyse_amexequities_openbook_ultra_v2_1_b.delta_price_point.dissect = function(buffer, offset, packet, parent)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.delta_price_point, buffer(offset, 0))
    local index = nyse_amexequities_openbook_ultra_v2_1_b.delta_price_point.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_openbook_ultra_v2_1_b.delta_price_point.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_openbook_ultra_v2_1_b.delta_price_point.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Delta Update Message Body: A Delta Update message is published in response to events that occur
-- in the book such as interest being added, executions, cancellations and interest routed to a
-- different market.

nyse_amexequities_openbook_ultra_v2_1_b.delta_update_message_body = {}

-- Display: Delta Update Message Body
nyse_amexequities_openbook_ultra_v2_1_b.delta_update_message_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delta Update Message Body
nyse_amexequities_openbook_ultra_v2_1_b.delta_update_message_body.fields = function(buffer, offset, packet, parent, size_of_delta_update_message_body)
  local index = offset

  -- Symbol Index: Binary
  index, symbol_index = nyse_amexequities_openbook_ultra_v2_1_b.symbol_index.dissect(buffer, index, packet, parent)

  -- Source Time: Binary
  index, source_time = nyse_amexequities_openbook_ultra_v2_1_b.source_time.dissect(buffer, index, packet, parent)

  -- Source Time Micro Secs: Binary
  index, source_time_micro_secs = nyse_amexequities_openbook_ultra_v2_1_b.source_time_micro_secs.dissect(buffer, index, packet, parent)

  -- Source Seq Num: Binary
  index, source_seq_num = nyse_amexequities_openbook_ultra_v2_1_b.source_seq_num.dissect(buffer, index, packet, parent)

  -- Source Session Id: Binary
  index, source_session_id = nyse_amexequities_openbook_ultra_v2_1_b.source_session_id.dissect(buffer, index, packet, parent)

  -- Quote Condition: ASCII
  index, quote_condition = nyse_amexequities_openbook_ultra_v2_1_b.quote_condition.dissect(buffer, index, packet, parent)

  -- Trading Status: ASCII
  index, trading_status = nyse_amexequities_openbook_ultra_v2_1_b.trading_status.dissect(buffer, index, packet, parent)

  -- Price Scale Code: Binary
  index, price_scale_code = nyse_amexequities_openbook_ultra_v2_1_b.price_scale_code.dissect(buffer, index, packet, parent)

  -- Dependency for Delta Price Point
  local end_of_payload = offset + size_of_delta_update_message_body

  -- Delta Price Point: Struct of 9 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, delta_price_point = nyse_amexequities_openbook_ultra_v2_1_b.delta_price_point.dissect(buffer, index, packet, parent)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Delta Update Message Body
nyse_amexequities_openbook_ultra_v2_1_b.delta_update_message_body.dissect = function(buffer, offset, packet, parent, size_of_delta_update_message_body)
  local index = offset + size_of_delta_update_message_body

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.delta_update_message_body, buffer(offset, 0))
    local decoded, failure = pcall(nyse_amexequities_openbook_ultra_v2_1_b.delta_update_message_body.fields, bounded, offset, packet, parent, size_of_delta_update_message_body)
    if not decoded then
      undecoded(failure, parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.experts.undecoded, "Delta Update Message Body does not decode within its "..size_of_delta_update_message_body.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_amexequities_openbook_ultra_v2_1_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Delta Update Message Body reads "..(failure - offset).." of its "..size_of_delta_update_message_body.." bytes")
    end
    tree.set_len(parent, size_of_delta_update_message_body)
    local display = nyse_amexequities_openbook_ultra_v2_1_b.delta_update_message_body.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nyse_amexequities_openbook_ultra_v2_1_b.delta_update_message_body.fields, bounded, offset, packet, parent, size_of_delta_update_message_body)
    if not decoded then
      undecoded(failure, parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.experts.undecoded, "Delta Update Message Body does not decode within its "..size_of_delta_update_message_body.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_amexequities_openbook_ultra_v2_1_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Delta Update Message Body reads "..(failure - offset).." of its "..size_of_delta_update_message_body.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Delta Update Message: A Delta Update message is published in response to events that occur in the
-- book such as interest being added, executions, cancellations and interest routed to a different
-- market.

nyse_amexequities_openbook_ultra_v2_1_b.delta_update_message = {}

-- Calculate size of: Delta Update Message
nyse_amexequities_openbook_ultra_v2_1_b.delta_update_message.size = function(buffer, offset)
  local index = 0

  index = index + nyse_amexequities_openbook_ultra_v2_1_b.delta_size.size

  -- Parse runtime size of: Delta Update Message Body
  local delta_size = buffer(offset + index - 2, 2):int()
  index = index + delta_size - 2

  return index
end

-- Display: Delta Update Message
nyse_amexequities_openbook_ultra_v2_1_b.delta_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delta Update Message
nyse_amexequities_openbook_ultra_v2_1_b.delta_update_message.fields = function(buffer, offset, packet, parent, delta_update_message_index)
  local index = offset

  -- Implicit Delta Update Message Index
  if delta_update_message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.delta_update_message_index, delta_update_message_index)
    tree.set_generated(iteration)
  end

  -- Delta Size: Binary
  index, delta_size = nyse_amexequities_openbook_ultra_v2_1_b.delta_size.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Delta Update Message Body
  local size_of_delta_update_message_body = delta_size - 2

  -- Delta Update Message Body: Struct of 9 fields
  index, delta_update_message_body = nyse_amexequities_openbook_ultra_v2_1_b.delta_update_message_body.dissect(buffer, index, packet, parent, size_of_delta_update_message_body)

  return index
end

-- Dissect: Delta Update Message
nyse_amexequities_openbook_ultra_v2_1_b.delta_update_message.dissect = function(buffer, offset, packet, parent, delta_update_message_index)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.delta_update_message, buffer(offset, 0))
    local index = nyse_amexequities_openbook_ultra_v2_1_b.delta_update_message.fields(buffer, offset, packet, parent, delta_update_message_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_openbook_ultra_v2_1_b.delta_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_openbook_ultra_v2_1_b.delta_update_message.fields(buffer, offset, packet, parent, delta_update_message_index)
  end
end

-----------------------------------------------------------------------
-- Delta Update Messages: A Delta Update message is published in response to events that occur in
-- the book such as interest being added, executions, cancellations and interest routed to a
-- different market.

nyse_amexequities_openbook_ultra_v2_1_b.delta_update_messages = {}

-- Calculate size of: Delta Update Messages
nyse_amexequities_openbook_ultra_v2_1_b.delta_update_messages.size = function(buffer, offset)
  local index = 0

  -- Calculate field size from count
  local delta_update_message_count = buffer(offset + index - 2, 1):uint()
  for i = 1, delta_update_message_count do
    index = index + nyse_amexequities_openbook_ultra_v2_1_b.delta_update_message.size(buffer, offset + index)
  end
  return index
end

-- Display: Delta Update Messages
nyse_amexequities_openbook_ultra_v2_1_b.delta_update_messages.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delta Update Messages
nyse_amexequities_openbook_ultra_v2_1_b.delta_update_messages.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Message Count
  local message_count = buffer(offset - 2, 1):uint()

  -- Repeating: Delta Update Message
  for delta_update_message_index = 1, message_count do
    index, delta_update_message = nyse_amexequities_openbook_ultra_v2_1_b.delta_update_message.dissect(buffer, index, packet, parent, delta_update_message_index)
  end

  return index
end

-- Dissect: Delta Update Messages
nyse_amexequities_openbook_ultra_v2_1_b.delta_update_messages.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.delta_update_messages, buffer(offset, 0))
    local index = nyse_amexequities_openbook_ultra_v2_1_b.delta_update_messages.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_openbook_ultra_v2_1_b.delta_update_messages.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_openbook_ultra_v2_1_b.delta_update_messages.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Full Price Point: Full Message Price Point

nyse_amexequities_openbook_ultra_v2_1_b.full_price_point = {}

-- Size: Full Price Point
nyse_amexequities_openbook_ultra_v2_1_b.full_price_point.size =
  nyse_amexequities_openbook_ultra_v2_1_b.price_numerator.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.volume.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.num_orders.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.side.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.reserved_1.size

-- Display: Full Price Point
nyse_amexequities_openbook_ultra_v2_1_b.full_price_point.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Full Price Point
nyse_amexequities_openbook_ultra_v2_1_b.full_price_point.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price Numerator: Binary
  index, price_numerator = nyse_amexequities_openbook_ultra_v2_1_b.price_numerator.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_amexequities_openbook_ultra_v2_1_b.volume.dissect(buffer, index, packet, parent)

  -- Num Orders: Binary
  index, num_orders = nyse_amexequities_openbook_ultra_v2_1_b.num_orders.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_amexequities_openbook_ultra_v2_1_b.side.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  if show.padding then
    index, reserved_1 = nyse_amexequities_openbook_ultra_v2_1_b.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexequities_openbook_ultra_v2_1_b.reserved_1.size
  end

  return index
end

-- Dissect: Full Price Point
nyse_amexequities_openbook_ultra_v2_1_b.full_price_point.dissect = function(buffer, offset, packet, parent)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.full_price_point, buffer(offset, 0))
    local index = nyse_amexequities_openbook_ultra_v2_1_b.full_price_point.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_openbook_ultra_v2_1_b.full_price_point.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_openbook_ultra_v2_1_b.full_price_point.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Full Update Message Body: This message contains the complete order book for a single symbol, with
-- all price points, an aggregated quantity at each price point and symbol mapping information.

nyse_amexequities_openbook_ultra_v2_1_b.full_update_message_body = {}

-- Display: Full Update Message Body
nyse_amexequities_openbook_ultra_v2_1_b.full_update_message_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Full Update Message Body
nyse_amexequities_openbook_ultra_v2_1_b.full_update_message_body.fields = function(buffer, offset, packet, parent, size_of_full_update_message_body)
  local index = offset

  -- Symbol Index: Binary
  index, symbol_index = nyse_amexequities_openbook_ultra_v2_1_b.symbol_index.dissect(buffer, index, packet, parent)

  -- Source Time: Binary
  index, source_time = nyse_amexequities_openbook_ultra_v2_1_b.source_time.dissect(buffer, index, packet, parent)

  -- Source Time Micro Secs: Binary
  index, source_time_micro_secs = nyse_amexequities_openbook_ultra_v2_1_b.source_time_micro_secs.dissect(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_amexequities_openbook_ultra_v2_1_b.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Source Session Id: Binary
  index, source_session_id = nyse_amexequities_openbook_ultra_v2_1_b.source_session_id.dissect(buffer, index, packet, parent)

  -- Symbol 11: ASCII
  index, symbol_11 = nyse_amexequities_openbook_ultra_v2_1_b.symbol_11.dissect(buffer, index, packet, parent)

  -- Price Scale Code: Binary
  index, price_scale_code = nyse_amexequities_openbook_ultra_v2_1_b.price_scale_code.dissect(buffer, index, packet, parent)

  -- Quote Condition: ASCII
  index, quote_condition = nyse_amexequities_openbook_ultra_v2_1_b.quote_condition.dissect(buffer, index, packet, parent)

  -- Trading Status: ASCII
  index, trading_status = nyse_amexequities_openbook_ultra_v2_1_b.trading_status.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  if show.padding then
    index, reserved_1 = nyse_amexequities_openbook_ultra_v2_1_b.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexequities_openbook_ultra_v2_1_b.reserved_1.size
  end

  -- Mpv: Binary
  index, mpv = nyse_amexequities_openbook_ultra_v2_1_b.mpv.dissect(buffer, index, packet, parent)

  -- Dependency for Full Price Point
  local end_of_payload = offset + size_of_full_update_message_body

  -- Full Price Point: Struct of 5 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, full_price_point = nyse_amexequities_openbook_ultra_v2_1_b.full_price_point.dissect(buffer, index, packet, parent)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Full Update Message Body
nyse_amexequities_openbook_ultra_v2_1_b.full_update_message_body.dissect = function(buffer, offset, packet, parent, size_of_full_update_message_body)
  local index = offset + size_of_full_update_message_body

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.full_update_message_body, buffer(offset, 0))
    local decoded, failure = pcall(nyse_amexequities_openbook_ultra_v2_1_b.full_update_message_body.fields, bounded, offset, packet, parent, size_of_full_update_message_body)
    if not decoded then
      undecoded(failure, parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.experts.undecoded, "Full Update Message Body does not decode within its "..size_of_full_update_message_body.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_amexequities_openbook_ultra_v2_1_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Full Update Message Body reads "..(failure - offset).." of its "..size_of_full_update_message_body.." bytes")
    end
    tree.set_len(parent, size_of_full_update_message_body)
    local display = nyse_amexequities_openbook_ultra_v2_1_b.full_update_message_body.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nyse_amexequities_openbook_ultra_v2_1_b.full_update_message_body.fields, bounded, offset, packet, parent, size_of_full_update_message_body)
    if not decoded then
      undecoded(failure, parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.experts.undecoded, "Full Update Message Body does not decode within its "..size_of_full_update_message_body.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_amexequities_openbook_ultra_v2_1_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Full Update Message Body reads "..(failure - offset).." of its "..size_of_full_update_message_body.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Full Update Message: This message contains the complete order book for a single symbol, with all
-- price points, an aggregated quantity at each price point and symbol mapping information.

nyse_amexequities_openbook_ultra_v2_1_b.full_update_message = {}

-- Calculate size of: Full Update Message
nyse_amexequities_openbook_ultra_v2_1_b.full_update_message.size = function(buffer, offset)
  local index = 0

  index = index + nyse_amexequities_openbook_ultra_v2_1_b.update_size.size

  -- Parse runtime size of: Full Update Message Body
  local update_size = buffer(offset + index - 2, 2):int()
  index = index + update_size - 2

  return index
end

-- Display: Full Update Message
nyse_amexequities_openbook_ultra_v2_1_b.full_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Full Update Message
nyse_amexequities_openbook_ultra_v2_1_b.full_update_message.fields = function(buffer, offset, packet, parent, full_update_message_index)
  local index = offset

  -- Implicit Full Update Message Index
  if full_update_message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.full_update_message_index, full_update_message_index)
    tree.set_generated(iteration)
  end

  -- Update Size: Binary
  index, update_size = nyse_amexequities_openbook_ultra_v2_1_b.update_size.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Full Update Message Body
  local size_of_full_update_message_body = update_size - 2

  -- Full Update Message Body: Struct of 12 fields
  index, full_update_message_body = nyse_amexequities_openbook_ultra_v2_1_b.full_update_message_body.dissect(buffer, index, packet, parent, size_of_full_update_message_body)

  return index
end

-- Dissect: Full Update Message
nyse_amexequities_openbook_ultra_v2_1_b.full_update_message.dissect = function(buffer, offset, packet, parent, full_update_message_index)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.full_update_message, buffer(offset, 0))
    local index = nyse_amexequities_openbook_ultra_v2_1_b.full_update_message.fields(buffer, offset, packet, parent, full_update_message_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_openbook_ultra_v2_1_b.full_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_openbook_ultra_v2_1_b.full_update_message.fields(buffer, offset, packet, parent, full_update_message_index)
  end
end

-----------------------------------------------------------------------
-- Full Update Messages: This message contains the complete order book for a single symbol, with all
-- price points, an aggregated quantity at each price point and symbol mapping information.

nyse_amexequities_openbook_ultra_v2_1_b.full_update_messages = {}

-- Calculate size of: Full Update Messages
nyse_amexequities_openbook_ultra_v2_1_b.full_update_messages.size = function(buffer, offset)
  local index = 0

  -- Calculate field size from count
  local full_update_message_count = buffer(offset + index - 2, 1):uint()
  for i = 1, full_update_message_count do
    index = index + nyse_amexequities_openbook_ultra_v2_1_b.full_update_message.size(buffer, offset + index)
  end
  return index
end

-- Display: Full Update Messages
nyse_amexequities_openbook_ultra_v2_1_b.full_update_messages.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Full Update Messages
nyse_amexequities_openbook_ultra_v2_1_b.full_update_messages.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Message Count
  local message_count = buffer(offset - 2, 1):uint()

  -- Repeating: Full Update Message
  for full_update_message_index = 1, message_count do
    index, full_update_message = nyse_amexequities_openbook_ultra_v2_1_b.full_update_message.dissect(buffer, index, packet, parent, full_update_message_index)
  end

  return index
end

-- Dissect: Full Update Messages
nyse_amexequities_openbook_ultra_v2_1_b.full_update_messages.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.full_update_messages, buffer(offset, 0))
    local index = nyse_amexequities_openbook_ultra_v2_1_b.full_update_messages.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_openbook_ultra_v2_1_b.full_update_messages.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_openbook_ultra_v2_1_b.full_update_messages.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Index Mapping Request Message: This message is sent by clients requesting a refresh of
-- Symbol Index mapping information only.

nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_request_message = {}

-- Size: Symbol Index Mapping Request Message
nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_request_message.size =
  nyse_amexequities_openbook_ultra_v2_1_b.source_id.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.symbol_index.size

-- Display: Symbol Index Mapping Request Message
nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Index Mapping Request Message
nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Id: ASCII
  index, source_id = nyse_amexequities_openbook_ultra_v2_1_b.source_id.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary
  index, symbol_index = nyse_amexequities_openbook_ultra_v2_1_b.symbol_index.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Index Mapping Request Message
nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.symbol_index_mapping_request_message, buffer(offset, 0))
    local index = nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Extended Book Refresh Request Message: The Extended Book Refresh Request message allows the
-- client to request a refresh by symbol index as opposed to symbol, and to request a refresh of all
-- symbols in a channel.

nyse_amexequities_openbook_ultra_v2_1_b.extended_book_refresh_request_message = {}

-- Size: Extended Book Refresh Request Message
nyse_amexequities_openbook_ultra_v2_1_b.extended_book_refresh_request_message.size =
  nyse_amexequities_openbook_ultra_v2_1_b.source_id.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.symbol_index.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.msg_type.size

-- Display: Extended Book Refresh Request Message
nyse_amexequities_openbook_ultra_v2_1_b.extended_book_refresh_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Extended Book Refresh Request Message
nyse_amexequities_openbook_ultra_v2_1_b.extended_book_refresh_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Id: ASCII
  index, source_id = nyse_amexequities_openbook_ultra_v2_1_b.source_id.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary
  index, symbol_index = nyse_amexequities_openbook_ultra_v2_1_b.symbol_index.dissect(buffer, index, packet, parent)

  -- Msg Type: Binary
  index, msg_type = nyse_amexequities_openbook_ultra_v2_1_b.msg_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Extended Book Refresh Request Message
nyse_amexequities_openbook_ultra_v2_1_b.extended_book_refresh_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.extended_book_refresh_request_message, buffer(offset, 0))
    local index = nyse_amexequities_openbook_ultra_v2_1_b.extended_book_refresh_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_openbook_ultra_v2_1_b.extended_book_refresh_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_openbook_ultra_v2_1_b.extended_book_refresh_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Heartbeat Response Message: Clients that remain connected to the Request server intraday must
-- respond within 120 seconds to any heartbeat received with a single message of this type in its
-- own packet. This response demonstrates that the TCP connection is still alive and prevents the
-- Request Server from closing the connection.

nyse_amexequities_openbook_ultra_v2_1_b.heartbeat_response_message = {}

-- Size: Heartbeat Response Message
nyse_amexequities_openbook_ultra_v2_1_b.heartbeat_response_message.size =
  nyse_amexequities_openbook_ultra_v2_1_b.source_id.size

-- Display: Heartbeat Response Message
nyse_amexequities_openbook_ultra_v2_1_b.heartbeat_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Response Message
nyse_amexequities_openbook_ultra_v2_1_b.heartbeat_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Id: ASCII
  index, source_id = nyse_amexequities_openbook_ultra_v2_1_b.source_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Response Message
nyse_amexequities_openbook_ultra_v2_1_b.heartbeat_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.heartbeat_response_message, buffer(offset, 0))
    local index = nyse_amexequities_openbook_ultra_v2_1_b.heartbeat_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_openbook_ultra_v2_1_b.heartbeat_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_openbook_ultra_v2_1_b.heartbeat_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Book Refresh Request Message: This message is sent by clients requesting a full book refresh.

nyse_amexequities_openbook_ultra_v2_1_b.book_refresh_request_message = {}

-- Size: Book Refresh Request Message
nyse_amexequities_openbook_ultra_v2_1_b.book_refresh_request_message.size =
  nyse_amexequities_openbook_ultra_v2_1_b.symbol_16.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.source_id.size

-- Display: Book Refresh Request Message
nyse_amexequities_openbook_ultra_v2_1_b.book_refresh_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Book Refresh Request Message
nyse_amexequities_openbook_ultra_v2_1_b.book_refresh_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol 16: ASCII
  index, symbol_16 = nyse_amexequities_openbook_ultra_v2_1_b.symbol_16.dissect(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_amexequities_openbook_ultra_v2_1_b.source_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Book Refresh Request Message
nyse_amexequities_openbook_ultra_v2_1_b.book_refresh_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.book_refresh_request_message, buffer(offset, 0))
    local index = nyse_amexequities_openbook_ultra_v2_1_b.book_refresh_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_openbook_ultra_v2_1_b.book_refresh_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_openbook_ultra_v2_1_b.book_refresh_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retransmission Request Message: This message is sent by clients to request a retransmission of
-- missed packets. In response, a Request Response message (type 10) will be sent back over the
-- Request TCP connection, and the retransmitted packets will be delivered over the Retransmission
-- channels.

nyse_amexequities_openbook_ultra_v2_1_b.retransmission_request_message = {}

-- Size: Retransmission Request Message
nyse_amexequities_openbook_ultra_v2_1_b.retransmission_request_message.size =
  nyse_amexequities_openbook_ultra_v2_1_b.begin_seq_num.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.end_seq_num.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.source_id.size

-- Display: Retransmission Request Message
nyse_amexequities_openbook_ultra_v2_1_b.retransmission_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request Message
nyse_amexequities_openbook_ultra_v2_1_b.retransmission_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq Num: Binary
  index, begin_seq_num = nyse_amexequities_openbook_ultra_v2_1_b.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary
  index, end_seq_num = nyse_amexequities_openbook_ultra_v2_1_b.end_seq_num.dissect(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_amexequities_openbook_ultra_v2_1_b.source_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request Message
nyse_amexequities_openbook_ultra_v2_1_b.retransmission_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.retransmission_request_message, buffer(offset, 0))
    local index = nyse_amexequities_openbook_ultra_v2_1_b.retransmission_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_openbook_ultra_v2_1_b.retransmission_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_openbook_ultra_v2_1_b.retransmission_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Heartbeat Subscription Message: Heartbeat Subscription message.

nyse_amexequities_openbook_ultra_v2_1_b.heartbeat_subscription_message = {}

-- Display: Heartbeat Subscription Message
nyse_amexequities_openbook_ultra_v2_1_b.heartbeat_subscription_message.display = function(packet, parent, length)
  return "Heartbeat Subscription Message"
end


-- Dissect: Heartbeat Subscription Message
nyse_amexequities_openbook_ultra_v2_1_b.heartbeat_subscription_message.dissect = function(buffer, offset, packet, parent)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.heartbeat_subscription_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Request Response Message: This message will be sent immediately via TCP/IP in response to the
-- client's request for a retransmission, refresh, or Symbol Index information. The requested
-- information will follow in the appropriate retransmission or refresh channel.

nyse_amexequities_openbook_ultra_v2_1_b.request_response_message = {}

-- Size: Request Response Message
nyse_amexequities_openbook_ultra_v2_1_b.request_response_message.size =
  nyse_amexequities_openbook_ultra_v2_1_b.source_seq_num.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.source_id.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.status.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.reject_reason.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.filler_2.size

-- Display: Request Response Message
nyse_amexequities_openbook_ultra_v2_1_b.request_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request Response Message
nyse_amexequities_openbook_ultra_v2_1_b.request_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Seq Num: Binary
  index, source_seq_num = nyse_amexequities_openbook_ultra_v2_1_b.source_seq_num.dissect(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_amexequities_openbook_ultra_v2_1_b.source_id.dissect(buffer, index, packet, parent)

  -- Status: Character
  index, status = nyse_amexequities_openbook_ultra_v2_1_b.status.dissect(buffer, index, packet, parent)

  -- Reject Reason: Character
  index, reject_reason = nyse_amexequities_openbook_ultra_v2_1_b.reject_reason.dissect(buffer, index, packet, parent)

  -- Filler 2: ASCII
  if show.padding then
    index, filler_2 = nyse_amexequities_openbook_ultra_v2_1_b.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexequities_openbook_ultra_v2_1_b.filler_2.size
  end

  return index
end

-- Dissect: Request Response Message
nyse_amexequities_openbook_ultra_v2_1_b.request_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.request_response_message, buffer(offset, 0))
    local index = nyse_amexequities_openbook_ultra_v2_1_b.request_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_openbook_ultra_v2_1_b.request_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_openbook_ultra_v2_1_b.request_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Unavailable Message: This message will be sent over the Retransmission multicast channels to
-- inform the clients of unavailability of a range of messages for which they have requested a
-- retransmission.

nyse_amexequities_openbook_ultra_v2_1_b.unavailable_message = {}

-- Size: Unavailable Message
nyse_amexequities_openbook_ultra_v2_1_b.unavailable_message.size =
  nyse_amexequities_openbook_ultra_v2_1_b.begin_seq_num.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.end_seq_num.size

-- Display: Unavailable Message
nyse_amexequities_openbook_ultra_v2_1_b.unavailable_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unavailable Message
nyse_amexequities_openbook_ultra_v2_1_b.unavailable_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq Num: Binary
  index, begin_seq_num = nyse_amexequities_openbook_ultra_v2_1_b.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary
  index, end_seq_num = nyse_amexequities_openbook_ultra_v2_1_b.end_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unavailable Message
nyse_amexequities_openbook_ultra_v2_1_b.unavailable_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.unavailable_message, buffer(offset, 0))
    local index = nyse_amexequities_openbook_ultra_v2_1_b.unavailable_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_openbook_ultra_v2_1_b.unavailable_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_openbook_ultra_v2_1_b.unavailable_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Heartbeat Message: Ultra heartbeat message.

nyse_amexequities_openbook_ultra_v2_1_b.heartbeat_message = {}

-- Display: Heartbeat Message
nyse_amexequities_openbook_ultra_v2_1_b.heartbeat_message.display = function(packet, parent, length)
  return "Heartbeat Message"
end


-- Dissect: Heartbeat Message
nyse_amexequities_openbook_ultra_v2_1_b.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  local display = nyse_amexequities_openbook_ultra_v2_1_b.heartbeat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Sequence Number Reset Message: This message is sent to reset the Packet Sequence Number.

nyse_amexequities_openbook_ultra_v2_1_b.sequence_number_reset_message = {}

-- Size: Sequence Number Reset Message
nyse_amexequities_openbook_ultra_v2_1_b.sequence_number_reset_message.size =
  nyse_amexequities_openbook_ultra_v2_1_b.next_sequence_number.size

-- Display: Sequence Number Reset Message
nyse_amexequities_openbook_ultra_v2_1_b.sequence_number_reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Number Reset Message
nyse_amexequities_openbook_ultra_v2_1_b.sequence_number_reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Next Sequence Number: Binary
  index, next_sequence_number = nyse_amexequities_openbook_ultra_v2_1_b.next_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Number Reset Message
nyse_amexequities_openbook_ultra_v2_1_b.sequence_number_reset_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.sequence_number_reset_message, buffer(offset, 0))
    local index = nyse_amexequities_openbook_ultra_v2_1_b.sequence_number_reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_openbook_ultra_v2_1_b.sequence_number_reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_openbook_ultra_v2_1_b.sequence_number_reset_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Index Mapping Response Message: This message is sent by the NYSE in response to a Symbol
-- Index Request. When requesting Symbol Index Mapping, the request must be sent to the symbol's
-- corresponding channel, otherwise it will not be honored.

nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_response_message = {}

-- Size: Symbol Index Mapping Response Message
nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_response_message.size =
  nyse_amexequities_openbook_ultra_v2_1_b.symbol_11.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.filler_1.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.symbol_index.size

-- Display: Symbol Index Mapping Response Message
nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Index Mapping Response Message
nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_response_message.fields = function(buffer, offset, packet, parent, symbol_index_mapping_response_message_index)
  local index = offset

  -- Implicit Symbol Index Mapping Response Message Index
  if symbol_index_mapping_response_message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.symbol_index_mapping_response_message_index, symbol_index_mapping_response_message_index)
    tree.set_generated(iteration)
  end

  -- Symbol 11: ASCII
  index, symbol_11 = nyse_amexequities_openbook_ultra_v2_1_b.symbol_11.dissect(buffer, index, packet, parent)

  -- Filler 1: Binary
  if show.padding then
    index, filler_1 = nyse_amexequities_openbook_ultra_v2_1_b.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexequities_openbook_ultra_v2_1_b.filler_1.size
  end

  -- Symbol Index: Binary
  index, symbol_index = nyse_amexequities_openbook_ultra_v2_1_b.symbol_index.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Index Mapping Response Message
nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_response_message.dissect = function(buffer, offset, packet, parent, symbol_index_mapping_response_message_index)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.symbol_index_mapping_response_message, buffer(offset, 0))
    local index = nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_response_message.fields(buffer, offset, packet, parent, symbol_index_mapping_response_message_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_response_message.fields(buffer, offset, packet, parent, symbol_index_mapping_response_message_index)
  end
end

-----------------------------------------------------------------------
-- Symbol Index Mapping Response Messages

nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_response_messages = {}

-- Calculate size of: Symbol Index Mapping Response Messages
nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_response_messages.size = function(buffer, offset)
  local index = 0

  -- Calculate field size from count
  local symbol_index_mapping_response_message_count = buffer(offset + index - 2, 1):uint()
  index = index + symbol_index_mapping_response_message_count * 16

  return index
end

-- Display: Symbol Index Mapping Response Messages
nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_response_messages.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Index Mapping Response Messages
nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_response_messages.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Message Count
  local message_count = buffer(offset - 2, 1):uint()

  -- Repeating: Symbol Index Mapping Response Message
  for symbol_index_mapping_response_message_index = 1, message_count do
    index, symbol_index_mapping_response_message = nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_response_message.dissect(buffer, index, packet, parent, symbol_index_mapping_response_message_index)
  end

  return index
end

-- Dissect: Symbol Index Mapping Response Messages
nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_response_messages.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.symbol_index_mapping_response_messages, buffer(offset, 0))
    local index = nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_response_messages.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_response_messages.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_response_messages.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

nyse_amexequities_openbook_ultra_v2_1_b.payload = {}

-- Dispatch: Payload
nyse_amexequities_openbook_ultra_v2_1_b.payload.dispatch = {
  [35] = nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_response_messages.dissect,
  [1] = nyse_amexequities_openbook_ultra_v2_1_b.sequence_number_reset_message.dissect,
  [2] = nyse_amexequities_openbook_ultra_v2_1_b.heartbeat_message.dissect,
  [5] = nyse_amexequities_openbook_ultra_v2_1_b.unavailable_message.dissect,
  [10] = nyse_amexequities_openbook_ultra_v2_1_b.request_response_message.dissect,
  [19] = nyse_amexequities_openbook_ultra_v2_1_b.heartbeat_subscription_message.dissect,
  [20] = nyse_amexequities_openbook_ultra_v2_1_b.retransmission_request_message.dissect,
  [22] = nyse_amexequities_openbook_ultra_v2_1_b.book_refresh_request_message.dissect,
  [24] = nyse_amexequities_openbook_ultra_v2_1_b.heartbeat_response_message.dissect,
  [27] = nyse_amexequities_openbook_ultra_v2_1_b.extended_book_refresh_request_message.dissect,
  [34] = nyse_amexequities_openbook_ultra_v2_1_b.symbol_index_mapping_request_message.dissect,
  [230] = nyse_amexequities_openbook_ultra_v2_1_b.full_update_messages.dissect,
  [231] = nyse_amexequities_openbook_ultra_v2_1_b.delta_update_messages.dissect,
}

-- Dissect: Payload
nyse_amexequities_openbook_ultra_v2_1_b.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nyse_amexequities_openbook_ultra_v2_1_b.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Packet Header

nyse_amexequities_openbook_ultra_v2_1_b.packet_header = {}

-- Size: Packet Header
nyse_amexequities_openbook_ultra_v2_1_b.packet_header.size =
  nyse_amexequities_openbook_ultra_v2_1_b.packet_size.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.message_type.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.sequence_number.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.timestamp.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.product_id.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.retransmission_flag.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.message_count.size + 
  nyse_amexequities_openbook_ultra_v2_1_b.link_flag.size

-- Display: Packet Header
nyse_amexequities_openbook_ultra_v2_1_b.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nyse_amexequities_openbook_ultra_v2_1_b.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Size: 2 Byte Unsigned Fixed Width Integer
  index, packet_size = nyse_amexequities_openbook_ultra_v2_1_b.packet_size.dissect(buffer, index, packet, parent)

  -- Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 13 values
  index, message_type = nyse_amexequities_openbook_ultra_v2_1_b.message_type.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = nyse_amexequities_openbook_ultra_v2_1_b.sequence_number.dissect(buffer, index, packet, parent)

  -- Timestamp: 4 Byte Unsigned Fixed Width Integer
  index, timestamp = nyse_amexequities_openbook_ultra_v2_1_b.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: 1 Byte Unsigned Fixed Width Integer Static
  index, product_id = nyse_amexequities_openbook_ultra_v2_1_b.product_id.dissect(buffer, index, packet, parent)

  -- Retransmission Flag: 1 Byte Unsigned Fixed Width Integer
  index, retransmission_flag = nyse_amexequities_openbook_ultra_v2_1_b.retransmission_flag.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = nyse_amexequities_openbook_ultra_v2_1_b.message_count.dissect(buffer, index, packet, parent)

  -- Link Flag: 1 Byte Unsigned Fixed Width Integer
  index, link_flag = nyse_amexequities_openbook_ultra_v2_1_b.link_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
nyse_amexequities_openbook_ultra_v2_1_b.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b.fields.packet_header, buffer(offset, 0))
    local index = nyse_amexequities_openbook_ultra_v2_1_b.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_openbook_ultra_v2_1_b.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_openbook_ultra_v2_1_b.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Xdp Udp Packet

nyse_amexequities_openbook_ultra_v2_1_b.packet = {}

-- Verify required size of Udp packet
nyse_amexequities_openbook_ultra_v2_1_b.packet.requiredsize = function(buffer)
  return buffer:len() >= nyse_amexequities_openbook_ultra_v2_1_b.packet_header.size
end

-- Dissect Packet
nyse_amexequities_openbook_ultra_v2_1_b.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 8 fields
  index, packet_header = nyse_amexequities_openbook_ultra_v2_1_b.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 14, 2):uint()

  -- Payload: Runtime Type with 13 branches
  index = nyse_amexequities_openbook_ultra_v2_1_b.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nyse_amexequities_openbook_ultra_v2_1_b.init()
end

-- Dissector for Nyse AmexEquities OpenBook Ultra 2.1.b
function omi_nyse_amexequities_openbook_ultra_v2_1_b.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nyse_amexequities_openbook_ultra_v2_1_b.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nyse_amexequities_openbook_ultra_v2_1_b, buffer(), omi_nyse_amexequities_openbook_ultra_v2_1_b.description, "("..buffer:len().." Bytes)")
  return nyse_amexequities_openbook_ultra_v2_1_b.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
nyse_amexequities_openbook_ultra_v2_1_b.packet.fingerprint = function(buffer)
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
nyse_amexequities_openbook_ultra_v2_1_b.product_id.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 12 + 1 then
    return false
  end

  -- Attempt to read field
  local value = buffer(12, 1):uint()

  if value == 62 then
    return true
  end

  return false
end

-- Dissector Heuristic for Nyse AmexEquities OpenBook Ultra 2.1.b (Udp)
local function omi_nyse_amexequities_openbook_ultra_v2_1_b_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nyse_amexequities_openbook_ultra_v2_1_b.packet.requiredsize(buffer) then return false end

  -- Verify Product Id
  if not nyse_amexequities_openbook_ultra_v2_1_b.product_id.verify(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not nyse_amexequities_openbook_ultra_v2_1_b.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nyse_amexequities_openbook_ultra_v2_1_b
  omi_nyse_amexequities_openbook_ultra_v2_1_b.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nyse AmexEquities OpenBook Ultra 2.1.b
omi_nyse_amexequities_openbook_ultra_v2_1_b:register_heuristic("udp", omi_nyse_amexequities_openbook_ultra_v2_1_b_udp_heuristic)

-- Register Nyse AmexEquities OpenBook Ultra 2.1.b for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nyse_amexequities_openbook_ultra_v2_1_b)
