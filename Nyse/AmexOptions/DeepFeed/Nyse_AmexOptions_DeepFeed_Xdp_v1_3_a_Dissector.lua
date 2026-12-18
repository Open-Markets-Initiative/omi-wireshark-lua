-----------------------------------------------------------------------
-- Nyse AmexOptions DeepFeed Xdp v1.3.a Lua Wireshark Dissector
--
-- Protocol:
--   Organization: New York Stock Exchange
--   Version: 1.3.a
--   Publication: Wednesday, February 28, 2018
--   Model: Nyse.AmexOptions.DeepFeed.Xdp.v1.3.a
--   Specification: XDP_Options_Client_Specification_v1.3a.pdf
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

-- Nyse AmexOptions DeepFeed Xdp 1.3.a Protocol
local omi_nyse_amexoptions_deepfeed_xdp_v1_3_a = Proto("Omi.Nyse.AmexOptions.DeepFeed.Xdp.v1.3.a", "Nyse AmexOptions DeepFeed Xdp 1.3.a")

-- Protocol table
local nyse_amexoptions_deepfeed_xdp_v1_3_a = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nyse AmexOptions DeepFeed Xdp 1.3.a Fields
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.channel_id = ProtoField.new("Channel Id", "nyse.amexoptions.deepfeed.xdp.v1.3.a.channelid", ftypes.UINT8, nil, nil, nil, "Multicast channel ID of the symbols being provided.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.contract_multiplier = ProtoField.new("Contract Multiplier", "nyse.amexoptions.deepfeed.xdp.v1.3.a.contractmultiplier", ftypes.UINT16, nil, nil, nil, "Contract quantity")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.delivery_flag = ProtoField.new("Delivery Flag", "nyse.amexoptions.deepfeed.xdp.v1.3.a.deliveryflag", ftypes.UINT8, nil, nil, nil, "A flag that indicates whether this is an original, retransmitted, or ‘replayed’ message.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.exchange_code = ProtoField.new("Exchange Code", "nyse.amexoptions.deepfeed.xdp.v1.3.a.exchangecode", ftypes.STRING, nil, nil, nil, "Exchanges where it is listed")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.first_level_customer_volume = ProtoField.new("First Level Customer Volume", "nyse.amexoptions.deepfeed.xdp.v1.3.a.firstlevelcustomervolume", ftypes.UINT16, nil, nil, nil, "Total volume of customer orders at the first level")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.first_level_price = ProtoField.new("First Level Price", "nyse.amexoptions.deepfeed.xdp.v1.3.a.firstlevelprice", ftypes.INT32, nil, nil, nil, "Price of first buy level")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.first_level_volume = ProtoField.new("First Level Volume", "nyse.amexoptions.deepfeed.xdp.v1.3.a.firstlevelvolume", ftypes.UINT16, nil, nil, nil, "Total volume at first price level")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.first_volume = ProtoField.new("First Volume", "nyse.amexoptions.deepfeed.xdp.v1.3.a.firstvolume", ftypes.UINT16, nil, nil, nil, "Total volume at First price level")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.group_id = ProtoField.new("Group Id", "nyse.amexoptions.deepfeed.xdp.v1.3.a.groupid", ftypes.UINT32, nil, nil, nil, "Used by Market Makers. Predefined group of series within a given underlying symbol.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.halt_condition = ProtoField.new("Halt Condition", "nyse.amexoptions.deepfeed.xdp.v1.3.a.haltcondition", ftypes.STRING, nil, nil, nil, "Not applicable")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.market_id = ProtoField.new("Market Id", "nyse.amexoptions.deepfeed.xdp.v1.3.a.marketid", ftypes.UINT16, nil, nil, nil, "Identifies originating market")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.maturity_date = ProtoField.new("Maturity Date", "nyse.amexoptions.deepfeed.xdp.v1.3.a.maturitydate", ftypes.STRING, nil, nil, nil, "YY MM DD")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.message_count = ProtoField.new("Message Count", "nyse.amexoptions.deepfeed.xdp.v1.3.a.messagecount", ftypes.UINT8, nil, nil, nil, "The number of messages in this packet")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.message_size = ProtoField.new("Message Size", "nyse.amexoptions.deepfeed.xdp.v1.3.a.messagesize", ftypes.UINT16, nil, nil, nil, "Size of the message body in bytes including this field.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.message_type = ProtoField.new("Message Type", "nyse.amexoptions.deepfeed.xdp.v1.3.a.messagetype", ftypes.UINT16, nil, nil, nil, "The type of this message")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.nanoseconds = ProtoField.new("Nanoseconds", "nyse.amexoptions.deepfeed.xdp.v1.3.a.nanoseconds", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the Send Time")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.option_symbol_root = ProtoField.new("Option Symbol Root", "nyse.amexoptions.deepfeed.xdp.v1.3.a.optionsymbolroot", ftypes.STRING, nil, nil, nil, "OCC root of option symbol")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.packet_size = ProtoField.new("Packet Size", "nyse.amexoptions.deepfeed.xdp.v1.3.a.packetsize", ftypes.UINT16, nil, nil, nil, "The size of the packet in bytes, including this 16 byte packet header")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.price_resolution = ProtoField.new("Price Resolution", "nyse.amexoptions.deepfeed.xdp.v1.3.a.priceresolution", ftypes.UINT8, nil, nil, nil, "Price Resolution value")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.price_scale_code = ProtoField.new("Price Scale Code", "nyse.amexoptions.deepfeed.xdp.v1.3.a.pricescalecode", ftypes.UINT8, nil, nil, nil, "Price Scale Code for price conversion of the symbol. See Price Formats.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.product_id = ProtoField.new("Product Id", "nyse.amexoptions.deepfeed.xdp.v1.3.a.productid", ftypes.UINT8, nil, nil, nil, "The unique ID for this NYSE feed listed in the feed’s client specification.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.put_or_call = ProtoField.new("Put Or Call", "nyse.amexoptions.deepfeed.xdp.v1.3.a.putorcall", ftypes.UINT8)
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.quote_condition = ProtoField.new("Quote Condition", "nyse.amexoptions.deepfeed.xdp.v1.3.a.quotecondition", ftypes.STRING, nil, nil, nil, "QuoteCondition values")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.reserved_1 = ProtoField.new("Reserved 1", "nyse.amexoptions.deepfeed.xdp.v1.3.a.reserved1", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.reserved_2 = ProtoField.new("Reserved 2", "nyse.amexoptions.deepfeed.xdp.v1.3.a.reserved2", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.reserved_a_1 = ProtoField.new("Reserved A 1", "nyse.amexoptions.deepfeed.xdp.v1.3.a.reserveda1", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.reserved_b_1 = ProtoField.new("Reserved B 1", "nyse.amexoptions.deepfeed.xdp.v1.3.a.reservedb1", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.second_level_customer_volume = ProtoField.new("Second Level Customer Volume", "nyse.amexoptions.deepfeed.xdp.v1.3.a.secondlevelcustomervolume", ftypes.UINT16, nil, nil, nil, "Total volume of customer orders at the second level")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.second_level_price = ProtoField.new("Second Level Price", "nyse.amexoptions.deepfeed.xdp.v1.3.a.secondlevelprice", ftypes.INT32, nil, nil, nil, "Price of second buy level")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.second_level_volume = ProtoField.new("Second Level Volume", "nyse.amexoptions.deepfeed.xdp.v1.3.a.secondlevelvolume", ftypes.UINT16, nil, nil, nil, "Total volume at second price level")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.second_volume = ProtoField.new("Second Volume", "nyse.amexoptions.deepfeed.xdp.v1.3.a.secondvolume", ftypes.UINT16, nil, nil, nil, "Total volume at Second price level")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.seconds_utc = ProtoField.new("Seconds", "nyse.amexoptions.deepfeed.xdp.v1.3.a.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this packet was published to the multicast channel, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.seconds = ProtoField.new("Seconds", "nyse.amexoptions.deepfeed.xdp.v1.3.a.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this packet was published to the multicast channel, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.security_status = ProtoField.new("Security Status", "nyse.amexoptions.deepfeed.xdp.v1.3.a.securitystatus", ftypes.STRING, nil, nil, nil, "SecurityStatus value")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.security_type = ProtoField.new("Security Type", "nyse.amexoptions.deepfeed.xdp.v1.3.a.securitytype", ftypes.STRING, nil, nil, nil, "Type of Security")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.send_time_utc = ProtoField.new("Send Time", "nyse.amexoptions.deepfeed.xdp.v1.3.a.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this packet was published to the multicast channel")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.send_time = ProtoField.new("Send Time", "nyse.amexoptions.deepfeed.xdp.v1.3.a.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this packet was published to the multicast channel")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.sequence_number = ProtoField.new("Sequence Number", "nyse.amexoptions.deepfeed.xdp.v1.3.a.sequencenumber", ftypes.UINT32, nil, nil, nil, "The message sequence number of the first message in this packet")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.series_index = ProtoField.new("Series Index", "nyse.amexoptions.deepfeed.xdp.v1.3.a.seriesindex", ftypes.UINT32, nil, nil, nil, "The unique ID of the symbol in the Series Index message")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.source_ns = ProtoField.new("Source Ns", "nyse.amexoptions.deepfeed.xdp.v1.3.a.sourcens", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the SourceTime.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.source_time_utc = ProtoField.new("Source Time", "nyse.amexoptions.deepfeed.xdp.v1.3.a.sourcetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this msg was generated in the order book, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.source_time = ProtoField.new("Source Time", "nyse.amexoptions.deepfeed.xdp.v1.3.a.sourcetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this msg was generated in the order book, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.source_time_ns = ProtoField.new("Source Time Ns", "nyse.amexoptions.deepfeed.xdp.v1.3.a.sourcetimens", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the SourceTime.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.stream_id = ProtoField.new("Stream Id", "nyse.amexoptions.deepfeed.xdp.v1.3.a.streamid", ftypes.UINT16, nil, nil, nil, "Identifies Stream on which this symbol will be updated")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.strike_price = ProtoField.new("Strike Price", "nyse.amexoptions.deepfeed.xdp.v1.3.a.strikeprice", ftypes.STRING, nil, nil, nil, "Strike price. ASCII 0-9 with optional decimal point. EG: 51.75, 123")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.symbol_seq_num = ProtoField.new("Symbol Seq Num", "nyse.amexoptions.deepfeed.xdp.v1.3.a.symbolseqnum", ftypes.UINT32, nil, nil, nil, "Sequence number of messages for the Outright options symbol.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.system_id = ProtoField.new("System Id", "nyse.amexoptions.deepfeed.xdp.v1.3.a.systemid", ftypes.UINT8, nil, nil, nil, "ID of the Originating System")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.third_level_customer_volume = ProtoField.new("Third Level Customer Volume", "nyse.amexoptions.deepfeed.xdp.v1.3.a.thirdlevelcustomervolume", ftypes.UINT16, nil, nil, nil, "Total volume of customer orders at the third level")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.third_level_price = ProtoField.new("Third Level Price", "nyse.amexoptions.deepfeed.xdp.v1.3.a.thirdlevelprice", ftypes.INT32, nil, nil, nil, "Price of third buy level")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.third_level_volume = ProtoField.new("Third Level Volume", "nyse.amexoptions.deepfeed.xdp.v1.3.a.thirdlevelvolume", ftypes.UINT16, nil, nil, nil, "Total volume at third price level")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.third_volume = ProtoField.new("Third Volume", "nyse.amexoptions.deepfeed.xdp.v1.3.a.thirdvolume", ftypes.UINT16, nil, nil, nil, "Total volume at Third price level")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.underlying_index = ProtoField.new("Underlying Index", "nyse.amexoptions.deepfeed.xdp.v1.3.a.underlyingindex", ftypes.UINT32, nil, nil, nil, "The unique ID of the symbol in the Series Index message")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.underlying_seq_num = ProtoField.new("Underlying Seq Num", "nyse.amexoptions.deepfeed.xdp.v1.3.a.underlyingseqnum", ftypes.UINT32, nil, nil, nil, "Sequence number of messages for the underlying symbol.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "nyse.amexoptions.deepfeed.xdp.v1.3.a.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Full symbol in NYSE Symbology.")

-- Nyse AmexOptions DeepFeed Xdp 1.3.a Framing
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.message = ProtoField.new("Message", "nyse.amexoptions.deepfeed.xdp.v1.3.a.message", ftypes.STRING)
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.message_header = ProtoField.new("Message Header", "nyse.amexoptions.deepfeed.xdp.v1.3.a.messageheader", ftypes.STRING)
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.packet = ProtoField.new("Packet", "nyse.amexoptions.deepfeed.xdp.v1.3.a.packet", ftypes.STRING, nil, nil, nil, "Xdp Udp Packet")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.packet_header = ProtoField.new("Packet Header", "nyse.amexoptions.deepfeed.xdp.v1.3.a.packetheader", ftypes.STRING)

-- Nyse AmexOptions DeepFeed 1.3.a Application Messages
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.outright_market_depth_buy_message = ProtoField.new("Outright Market Depth Buy Message", "nyse.amexoptions.deepfeed.xdp.v1.3.a.outrightmarketdepthbuymessage", ftypes.STRING, nil, nil, nil, "The Buy Market Depth message provides prices and aggregated volumes for each of the best three Buy levels.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.outright_market_depth_sell_message = ProtoField.new("Outright Market Depth Sell Message", "nyse.amexoptions.deepfeed.xdp.v1.3.a.outrightmarketdepthsellmessage", ftypes.STRING, nil, nil, nil, "The Sell Market Depth message provides prices and aggregated volumes for each of the best three Sell levels.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.outright_series_status_message = ProtoField.new("Outright Series Status Message", "nyse.amexoptions.deepfeed.xdp.v1.3.a.outrightseriesstatusmessage", ftypes.STRING, nil, nil, nil, "The Series Status message is used to inform the subscribers of changes in symbol status of an outright symbol.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.refresh_outright_market_depth_buy_message = ProtoField.new("Refresh Outright Market Depth Buy Message", "nyse.amexoptions.deepfeed.xdp.v1.3.a.refreshoutrightmarketdepthbuymessage", ftypes.STRING, nil, nil, nil, "The Refresh Market Depth Buy message is sent in the event no Buy Market Depth messages are published for the symbol for 2 consecutive minutes.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.refresh_outright_market_depth_sell_message = ProtoField.new("Refresh Outright Market Depth Sell Message", "nyse.amexoptions.deepfeed.xdp.v1.3.a.refreshoutrightmarketdepthsellmessage", ftypes.STRING, nil, nil, nil, "The Refresh Market Depth Sell message is sent in the event no Sell Market Depth messages are published for the symbol for 2 consecutive minutes.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.sequence_number_reset_message = ProtoField.new("Sequence Number Reset Message", "nyse.amexoptions.deepfeed.xdp.v1.3.a.sequencenumberresetmessage", ftypes.STRING, nil, nil, nil, "This message is sent to reset the Message Sequence Number at start of day, or in response to failures.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.series_index_mapping_message = ProtoField.new("Series Index Mapping Message", "nyse.amexoptions.deepfeed.xdp.v1.3.a.seriesindexmappingmessage", ftypes.STRING, nil, nil, nil, "On system startup, each multicast channel sends all the symbols on its channel. Underlying Index Mapping messages are published first, followed by all Series Index Mapping messages, and for the Complex feed, Complex Symbol Definitions last of all.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.stream_id_message = ProtoField.new("Stream Id Message", "nyse.amexoptions.deepfeed.xdp.v1.3.a.streamidmessage", ftypes.STRING, nil, nil, nil, "In all multicast channels, a Stream ID Message is sent immediately after each packet header to uniquely identify the source or Stream ID of the data in the packet.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.underlying_index_mapping_message = ProtoField.new("Underlying Index Mapping Message", "nyse.amexoptions.deepfeed.xdp.v1.3.a.underlyingindexmappingmessage", ftypes.STRING, nil, nil, nil, "On system startup, each multicast channel sends all the symbols on its channel. Underlying Index Mapping messages are published first, followed by all Series Index Mapping messages, and for the Complex feed, Complex Symbol Definitions last of all.")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.underlying_status_message = ProtoField.new("Underlying Status Message", "nyse.amexoptions.deepfeed.xdp.v1.3.a.underlyingstatusmessage", ftypes.STRING, nil, nil, nil, "The Underlying Status message is used to inform the subscribers of changes in the status of an Underlying symbol.")

-- Nyse AmexOptions DeepFeed Xdp 1.3.a Generated Fields
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.message_index = ProtoField.new("Message Index", "nyse.amexoptions.deepfeed.xdp.v1.3.a.messageindex", ftypes.UINT16)
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.timestamp = ProtoField.new("Timestamp", "nyse.amexoptions.deepfeed.xdp.v1.3.a.timestamp", ftypes.UINT64)
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.first_level_price_calculate = ProtoField.new("First Level Price Calculate", "nyse.amexoptions.deepfeed.xdp.v1.3.a.firstlevelpricecalculate", ftypes.DOUBLE)
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.second_level_price_calculate = ProtoField.new("Second Level Price Calculate", "nyse.amexoptions.deepfeed.xdp.v1.3.a.secondlevelpricecalculate", ftypes.DOUBLE)
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.third_level_price_calculate = ProtoField.new("Third Level Price Calculate", "nyse.amexoptions.deepfeed.xdp.v1.3.a.thirdlevelpricecalculate", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.experts.undecoded = ProtoExpert.new("nyse.amexoptions.deepfeed.xdp.v1.3.a.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.experts.trailing_bytes = ProtoExpert.new("nyse.amexoptions.deepfeed.xdp.v1.3.a.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.experts.message_size_too_small = ProtoExpert.new("nyse.amexoptions.deepfeed.xdp.v1.3.a.messagesizetoosmall", "Message Size too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.experts.uncounted = ProtoExpert.new("nyse.amexoptions.deepfeed.xdp.v1.3.a.uncounted", "Bytes remain past the entries the count states", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Nyse AmexOptions DeepFeed Xdp 1.3.a Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp_format = 3

-- First Level Price Calculate format (true = decimal-scaled, false = raw mantissa)
nyse_amexoptions_deepfeed_xdp_v1_3_a.format_decimals = true


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nyse AmexOptions DeepFeed Xdp 1.3.a Element Dissection Options
show.records = true
show.structs = true
show.headers = true
show.application_messages = true
show.padding = false
show.indexes = true

-- Register Nyse AmexOptions DeepFeed Xdp 1.3.a Show Options
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.resolve_records = Pref.bool("Series Index Mapping Message", show.records, "Cache records and resolve cross-packet lookups")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs_changed()

  -- Check if preferences have changed
  if show.records ~= omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.resolve_records then
    show.records = omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.resolve_records
  end
  if show.application_messages ~= omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.show_application_messages then
    show.application_messages = omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.show_application_messages
  end
  if show.headers ~= omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.show_headers then
    show.headers = omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.show_headers
  end
  if show.padding ~= omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.show_padding then
    show.padding = omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.show_padding
  end
  if show.structs ~= omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.show_structs then
    show.structs = omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.show_structs
  end
  if show.indexes ~= omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.show_indexes then
    show.indexes = omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.show_indexes
  end
  if nyse_amexoptions_deepfeed_xdp_v1_3_a.format_decimals ~= omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.format_decimals then
    nyse_amexoptions_deepfeed_xdp_v1_3_a.format_decimals = omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.format_decimals
  end
  if nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp_format ~= omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.timestamp_format then
    nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp_format = omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.prefs.timestamp_format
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
nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation = {}
nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.data = function(packet)
  local key = nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.key(packet)
  local data = nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.flows[key]
  if data == nil then
    data = { source_time = { last = nil, frames = {} }, series_index_mapping_message = {} }
    nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.current = nil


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
-- Nyse AmexOptions DeepFeed Xdp 1.3.a Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Channel Id: Multicast channel ID of the symbols being provided.

nyse_amexoptions_deepfeed_xdp_v1_3_a.channel_id = {}

-- Size: Channel Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.channel_id.size = 1

-- Parse: Channel Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.channel_id.parse = TvbRange.uint

-- Display: Channel Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.channel_id.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.channel_id.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.channel_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contract Multiplier: Contract quantity

nyse_amexoptions_deepfeed_xdp_v1_3_a.contract_multiplier = {}

-- Size: Contract Multiplier
nyse_amexoptions_deepfeed_xdp_v1_3_a.contract_multiplier.size = 2

-- Parse: Contract Multiplier
nyse_amexoptions_deepfeed_xdp_v1_3_a.contract_multiplier.parse = TvbRange.le_uint

-- Display: Contract Multiplier
nyse_amexoptions_deepfeed_xdp_v1_3_a.contract_multiplier.display = function(value)
  return "Contract Multiplier: "..value
end

-- Dissect: Contract Multiplier
nyse_amexoptions_deepfeed_xdp_v1_3_a.contract_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.contract_multiplier.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.contract_multiplier.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.contract_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.contract_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delivery Flag: A flag that indicates whether this is an original, retransmitted, or ‘replayed’
-- message.

nyse_amexoptions_deepfeed_xdp_v1_3_a.delivery_flag = {}

-- Size: Delivery Flag
nyse_amexoptions_deepfeed_xdp_v1_3_a.delivery_flag.size = 1

-- Parse: Delivery Flag
nyse_amexoptions_deepfeed_xdp_v1_3_a.delivery_flag.parse = TvbRange.uint

-- Display: Delivery Flag
nyse_amexoptions_deepfeed_xdp_v1_3_a.delivery_flag.labels = {
  [1] = "Delivery Flag: Heartbeat (1)",
  [2] = "Delivery Flag: Contains Original And Refresh Msgs (2)",
  [3] = "Delivery Flag: Contains Only Refresh Messages (3)",
  [10] = "Delivery Flag: XDP Failover (10)",
  [11] = "Delivery Flag: Contains Only Original Messages (11)",
  [12] = "Delivery Flag: Sequence Number Reset Message (12)",
}

nyse_amexoptions_deepfeed_xdp_v1_3_a.delivery_flag.display = function(value)
  return nyse_amexoptions_deepfeed_xdp_v1_3_a.delivery_flag.labels[value] or "Delivery Flag: Unknown("..value..")"
end

-- Dissect: Delivery Flag
nyse_amexoptions_deepfeed_xdp_v1_3_a.delivery_flag.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.delivery_flag.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.delivery_flag.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.delivery_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.delivery_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exchange Code: Exchanges where it is listed

nyse_amexoptions_deepfeed_xdp_v1_3_a.exchange_code = {}

-- Size: Exchange Code
nyse_amexoptions_deepfeed_xdp_v1_3_a.exchange_code.size = 1

-- Display: Exchange Code
nyse_amexoptions_deepfeed_xdp_v1_3_a.exchange_code.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Exchange Code: No Value"
  end

  if value == "N" then
    return "Exchange Code: Nyse (N)"
  end
  if value == "P" then
    return "Exchange Code: Nyse Arca (P)"
  end
  if value == "Q" then
    return "Exchange Code: Nasdaq (Q)"
  end
  if value == "A" then
    return "Exchange Code: Nyse Mkt (A)"
  end
  if value == "1" then
    return "Exchange Code: Global Otc (1)"
  end
  if value == "2" then
    return "Exchange Code: Arca Local Non Tape B Index (2)"
  end

  return "Exchange Code: Unknown("..value..")"
end

-- Dissect: Exchange Code
nyse_amexoptions_deepfeed_xdp_v1_3_a.exchange_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.exchange_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.exchange_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.exchange_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- First Level Customer Volume: Total volume of customer orders at the first level

nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_customer_volume = {}

-- Size: First Level Customer Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_customer_volume.size = 2

-- Parse: First Level Customer Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_customer_volume.parse = TvbRange.le_uint

-- Display: First Level Customer Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_customer_volume.display = function(value)
  return "First Level Customer Volume: "..value
end

-- Dissect: First Level Customer Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_customer_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_customer_volume.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_customer_volume.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_customer_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.first_level_customer_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- First Level Price: Price of first buy level

nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price = {}

-- Size: First Level Price
nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price.size = 4

-- Parse: First Level Price
nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price.parse = TvbRange.le_int

-- Display: First Level Price
nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price.display = function(value)
  return "First Level Price: "..value
end

-- Dissect: First Level Price
nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.first_level_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- First Level Volume: Total volume at first price level

nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_volume = {}

-- Size: First Level Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_volume.size = 2

-- Parse: First Level Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_volume.parse = TvbRange.le_uint

-- Display: First Level Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_volume.display = function(value)
  return "First Level Volume: "..value
end

-- Dissect: First Level Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_volume.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_volume.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.first_level_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- First Volume: Total volume at First price level

nyse_amexoptions_deepfeed_xdp_v1_3_a.first_volume = {}

-- Size: First Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.first_volume.size = 2

-- Parse: First Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.first_volume.parse = TvbRange.le_uint

-- Display: First Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.first_volume.display = function(value)
  return "First Volume: "..value
end

-- Dissect: First Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.first_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_volume.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_volume.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.first_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Group Id: Used by Market Makers. Predefined group of series within a given underlying symbol.

nyse_amexoptions_deepfeed_xdp_v1_3_a.group_id = {}

-- Size: Group Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.group_id.size = 4

-- Parse: Group Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.group_id.parse = TvbRange.le_uint

-- Display: Group Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.group_id.display = function(value)
  return "Group Id: "..value
end

-- Dissect: Group Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.group_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.group_id.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.group_id.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Halt Condition: Not applicable

nyse_amexoptions_deepfeed_xdp_v1_3_a.halt_condition = {}

-- Size: Halt Condition
nyse_amexoptions_deepfeed_xdp_v1_3_a.halt_condition.size = 1

-- Display: Halt Condition
nyse_amexoptions_deepfeed_xdp_v1_3_a.halt_condition.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Halt Condition: No Value"
  end

  return "Halt Condition: "..value
end

-- Dissect: Halt Condition
nyse_amexoptions_deepfeed_xdp_v1_3_a.halt_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.halt_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.halt_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.halt_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Id: Identifies originating market

nyse_amexoptions_deepfeed_xdp_v1_3_a.market_id = {}

-- Size: Market Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.market_id.size = 2

-- Parse: Market Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.market_id.parse = TvbRange.le_uint

-- Display: Market Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.market_id.labels = {
  [1] = "Market Id: Nyse Cash (1)",
  [2] = "Market Id: Europe Cash (2)",
  [3] = "Market Id: Nyse Arca Cash (3)",
  [4] = "Market Id: Nyse Arca Options (4)",
  [5] = "Market Id: Nyse Arca Bonds (5)",
  [6] = "Market Id: Arca Edge (6)",
  [7] = "Market Id: Liffe (7)",
  [8] = "Market Id: Nyse American Options (8)",
  [9] = "Market Id: Nyse Mkt Cash (9)",
}

nyse_amexoptions_deepfeed_xdp_v1_3_a.market_id.display = function(value)
  return nyse_amexoptions_deepfeed_xdp_v1_3_a.market_id.labels[value] or "Market Id: Unknown("..value..")"
end

-- Dissect: Market Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.market_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.market_id.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.market_id.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.market_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.market_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maturity Date: YY MM DD

nyse_amexoptions_deepfeed_xdp_v1_3_a.maturity_date = {}

-- Size: Maturity Date
nyse_amexoptions_deepfeed_xdp_v1_3_a.maturity_date.size = 6

-- Display: Maturity Date
nyse_amexoptions_deepfeed_xdp_v1_3_a.maturity_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Maturity Date: No Value"
  end

  return "Maturity Date: "..value
end

-- Dissect: Maturity Date
nyse_amexoptions_deepfeed_xdp_v1_3_a.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.maturity_date.size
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

  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.maturity_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Count: The number of messages in this packet

nyse_amexoptions_deepfeed_xdp_v1_3_a.message_count = {}

-- Size: Message Count
nyse_amexoptions_deepfeed_xdp_v1_3_a.message_count.size = 1

-- Parse: Message Count
nyse_amexoptions_deepfeed_xdp_v1_3_a.message_count.parse = TvbRange.uint

-- Display: Message Count
nyse_amexoptions_deepfeed_xdp_v1_3_a.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nyse_amexoptions_deepfeed_xdp_v1_3_a.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.message_count.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.message_count.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Size: Size of the message body in bytes including this field.

nyse_amexoptions_deepfeed_xdp_v1_3_a.message_size = {}

-- Size: Message Size
nyse_amexoptions_deepfeed_xdp_v1_3_a.message_size.size = 2

-- Parse: Message Size
nyse_amexoptions_deepfeed_xdp_v1_3_a.message_size.parse = TvbRange.le_uint

-- Display: Message Size
nyse_amexoptions_deepfeed_xdp_v1_3_a.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
nyse_amexoptions_deepfeed_xdp_v1_3_a.message_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.message_size.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.message_size.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.message_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: The type of this message

nyse_amexoptions_deepfeed_xdp_v1_3_a.message_type = {}

-- Size: Message Type
nyse_amexoptions_deepfeed_xdp_v1_3_a.message_type.size = 2

-- Parse: Message Type
nyse_amexoptions_deepfeed_xdp_v1_3_a.message_type.parse = TvbRange.le_uint

-- Display: Message Type
nyse_amexoptions_deepfeed_xdp_v1_3_a.message_type.labels = {
  [403] = "Message Type: Outright Market Depth Buy Message (403)",
  [405] = "Message Type: Outright Market Depth Sell Message (405)",
  [419] = "Message Type: Underlying Status Message (419)",
  [421] = "Message Type: Outright Series Status Message (421)",
  [503] = "Message Type: Refresh Outright Market Depth Buy Message (503)",
  [505] = "Message Type: Refresh Outright Market Depth Sell Message (505)",
  [435] = "Message Type: Underlying Index Mapping Message (435)",
  [437] = "Message Type: Series Index Mapping Message (437)",
  [455] = "Message Type: Stream Id Message (455)",
  [1] = "Message Type: Sequence Number Reset Message (1)",
}

nyse_amexoptions_deepfeed_xdp_v1_3_a.message_type.display = function(value)
  return nyse_amexoptions_deepfeed_xdp_v1_3_a.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nyse_amexoptions_deepfeed_xdp_v1_3_a.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.message_type.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.message_type.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nanoseconds: The nanosecond offset from the Send Time

nyse_amexoptions_deepfeed_xdp_v1_3_a.nanoseconds = {}

-- Size: Nanoseconds
nyse_amexoptions_deepfeed_xdp_v1_3_a.nanoseconds.size = 4

-- Parse: Nanoseconds
nyse_amexoptions_deepfeed_xdp_v1_3_a.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
nyse_amexoptions_deepfeed_xdp_v1_3_a.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
nyse_amexoptions_deepfeed_xdp_v1_3_a.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.nanoseconds.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.nanoseconds.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Option Symbol Root: OCC root of option symbol

nyse_amexoptions_deepfeed_xdp_v1_3_a.option_symbol_root = {}

-- Size: Option Symbol Root
nyse_amexoptions_deepfeed_xdp_v1_3_a.option_symbol_root.size = 5

-- Display: Option Symbol Root
nyse_amexoptions_deepfeed_xdp_v1_3_a.option_symbol_root.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Option Symbol Root: No Value"
  end

  return "Option Symbol Root: "..value
end

-- Dissect: Option Symbol Root
nyse_amexoptions_deepfeed_xdp_v1_3_a.option_symbol_root.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.option_symbol_root.size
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

  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.option_symbol_root.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.option_symbol_root, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Size: The size of the packet in bytes, including this 16 byte packet header

nyse_amexoptions_deepfeed_xdp_v1_3_a.packet_size = {}

-- Size: Packet Size
nyse_amexoptions_deepfeed_xdp_v1_3_a.packet_size.size = 2

-- Parse: Packet Size
nyse_amexoptions_deepfeed_xdp_v1_3_a.packet_size.parse = TvbRange.le_uint

-- Display: Packet Size
nyse_amexoptions_deepfeed_xdp_v1_3_a.packet_size.display = function(value)
  return "Packet Size: "..value
end

-- Dissect: Packet Size
nyse_amexoptions_deepfeed_xdp_v1_3_a.packet_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.packet_size.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.packet_size.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.packet_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.packet_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Resolution: Price Resolution value

nyse_amexoptions_deepfeed_xdp_v1_3_a.price_resolution = {}

-- Size: Price Resolution
nyse_amexoptions_deepfeed_xdp_v1_3_a.price_resolution.size = 1

-- Parse: Price Resolution
nyse_amexoptions_deepfeed_xdp_v1_3_a.price_resolution.parse = TvbRange.uint

-- Display: Price Resolution
nyse_amexoptions_deepfeed_xdp_v1_3_a.price_resolution.labels = {
  [0] = "Price Resolution: All Penny (0)",
  [1] = "Price Resolution: Penny Nickel (1)",
  [5] = "Price Resolution: Nickel Dime (5)",
}

nyse_amexoptions_deepfeed_xdp_v1_3_a.price_resolution.display = function(value)
  return nyse_amexoptions_deepfeed_xdp_v1_3_a.price_resolution.labels[value] or "Price Resolution: Unknown("..value..")"
end

-- Dissect: Price Resolution
nyse_amexoptions_deepfeed_xdp_v1_3_a.price_resolution.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.price_resolution.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.price_resolution.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.price_resolution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.price_resolution, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Scale Code: Price Scale Code for price conversion of the symbol. See Price Formats.

nyse_amexoptions_deepfeed_xdp_v1_3_a.price_scale_code = {}

-- Size: Price Scale Code
nyse_amexoptions_deepfeed_xdp_v1_3_a.price_scale_code.size = 1

-- Parse: Price Scale Code
nyse_amexoptions_deepfeed_xdp_v1_3_a.price_scale_code.parse = TvbRange.uint

-- Display: Price Scale Code
nyse_amexoptions_deepfeed_xdp_v1_3_a.price_scale_code.display = function(value)
  return "Price Scale Code: "..value
end

-- Dissect: Price Scale Code
nyse_amexoptions_deepfeed_xdp_v1_3_a.price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.price_scale_code.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.price_scale_code.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.price_scale_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Id: The unique ID for this NYSE feed listed in the feed’s client specification.

nyse_amexoptions_deepfeed_xdp_v1_3_a.product_id = {}

-- Size: Product Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.product_id.size = 1

-- Parse: Product Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.product_id.parse = TvbRange.uint

-- Display: Product Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.product_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.product_id.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.product_id.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.product_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Put Or Call

nyse_amexoptions_deepfeed_xdp_v1_3_a.put_or_call = {}

-- Size: Put Or Call
nyse_amexoptions_deepfeed_xdp_v1_3_a.put_or_call.size = 1

-- Parse: Put Or Call
nyse_amexoptions_deepfeed_xdp_v1_3_a.put_or_call.parse = TvbRange.uint

-- Display: Put Or Call
nyse_amexoptions_deepfeed_xdp_v1_3_a.put_or_call.labels = {
  [0] = "Put Or Call: Put (0)",
  [1] = "Put Or Call: Call (1)",
}

nyse_amexoptions_deepfeed_xdp_v1_3_a.put_or_call.display = function(value)
  return nyse_amexoptions_deepfeed_xdp_v1_3_a.put_or_call.labels[value] or "Put Or Call: Unknown("..value..")"
end

-- Dissect: Put Or Call
nyse_amexoptions_deepfeed_xdp_v1_3_a.put_or_call.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.put_or_call.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.put_or_call.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.put_or_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.put_or_call, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Condition: QuoteCondition values

nyse_amexoptions_deepfeed_xdp_v1_3_a.quote_condition = {}

-- Size: Quote Condition
nyse_amexoptions_deepfeed_xdp_v1_3_a.quote_condition.size = 1

-- Display: Quote Condition
nyse_amexoptions_deepfeed_xdp_v1_3_a.quote_condition.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Quote Condition: No Value"
  end

  if value == "1" then
    return "Quote Condition: Regular Trading (1)"
  end
  if value == "2" then
    return "Quote Condition: Rotation (2)"
  end
  if value == "3" then
    return "Quote Condition: Trading Halted (3)"
  end
  if value == "4" then
    return "Quote Condition: Pre Open (4)"
  end
  if value == "5" then
    return "Quote Condition: Rotation Legal Width Quote Pending (5)"
  end

  return "Quote Condition: Unknown("..value..")"
end

-- Dissect: Quote Condition
nyse_amexoptions_deepfeed_xdp_v1_3_a.quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.quote_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.quote_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: Filler

nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1 = {}

-- Size: Reserved 1
nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.size = 1

-- Parse: Reserved 1
nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.parse(range):tohex(false, " ")
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 2: Filler

nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2 = {}

-- Size: Reserved 2
nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.size = 2

-- Parse: Reserved 2
nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.parse(range):tohex(false, " ")
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved A 1: Filler

nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_a_1 = {}

-- Size: Reserved A 1
nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_a_1.size = 1

-- Parse: Reserved A 1
nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_a_1.parse = TvbRange.bytes

-- Display: Reserved A 1
nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_a_1.display = function(value)
  return "Reserved A 1: "..value
end

-- Dissect: Reserved A 1
nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_a_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_a_1.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_a_1.parse(range):tohex(false, " ")
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_a_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.reserved_a_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved B 1: Filler

nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_b_1 = {}

-- Size: Reserved B 1
nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_b_1.size = 1

-- Parse: Reserved B 1
nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_b_1.parse = TvbRange.bytes

-- Display: Reserved B 1
nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_b_1.display = function(value)
  return "Reserved B 1: "..value
end

-- Dissect: Reserved B 1
nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_b_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_b_1.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_b_1.parse(range):tohex(false, " ")
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_b_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.reserved_b_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Level Customer Volume: Total volume of customer orders at the second level

nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_customer_volume = {}

-- Size: Second Level Customer Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_customer_volume.size = 2

-- Parse: Second Level Customer Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_customer_volume.parse = TvbRange.le_uint

-- Display: Second Level Customer Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_customer_volume.display = function(value)
  return "Second Level Customer Volume: "..value
end

-- Dissect: Second Level Customer Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_customer_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_customer_volume.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_customer_volume.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_customer_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.second_level_customer_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Level Price: Price of second buy level

nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price = {}

-- Size: Second Level Price
nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price.size = 4

-- Parse: Second Level Price
nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price.parse = TvbRange.le_int

-- Display: Second Level Price
nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price.display = function(value)
  return "Second Level Price: "..value
end

-- Dissect: Second Level Price
nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.second_level_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Level Volume: Total volume at second price level

nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_volume = {}

-- Size: Second Level Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_volume.size = 2

-- Parse: Second Level Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_volume.parse = TvbRange.le_uint

-- Display: Second Level Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_volume.display = function(value)
  return "Second Level Volume: "..value
end

-- Dissect: Second Level Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_volume.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_volume.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.second_level_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Volume: Total volume at Second price level

nyse_amexoptions_deepfeed_xdp_v1_3_a.second_volume = {}

-- Size: Second Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.second_volume.size = 2

-- Parse: Second Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.second_volume.parse = TvbRange.le_uint

-- Display: Second Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.second_volume.display = function(value)
  return "Second Volume: "..value
end

-- Dissect: Second Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.second_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_volume.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_volume.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.second_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seconds: The time when this packet was published to the multicast channel, in seconds since Jan
-- 1, 1970 00:00:00 UTC.

nyse_amexoptions_deepfeed_xdp_v1_3_a.seconds = {}

-- Size: Seconds
nyse_amexoptions_deepfeed_xdp_v1_3_a.seconds.size = 4

-- Parse: Seconds
nyse_amexoptions_deepfeed_xdp_v1_3_a.seconds.parse = TvbRange.le_uint

-- Dissect: Seconds
nyse_amexoptions_deepfeed_xdp_v1_3_a.seconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.seconds.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.seconds
  if nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp_format == 3 then field = omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Status: SecurityStatus value

nyse_amexoptions_deepfeed_xdp_v1_3_a.security_status = {}

-- Size: Security Status
nyse_amexoptions_deepfeed_xdp_v1_3_a.security_status.size = 1

-- Display: Security Status
nyse_amexoptions_deepfeed_xdp_v1_3_a.security_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Status: No Value"
  end

  if value == "L" then
    return "Security Status: Light Up A Dark Series (L)"
  end
  if value == "N" then
    return "Security Status: Open A Dark Series (N)"
  end
  if value == "O" then
    return "Security Status: Open (O)"
  end
  if value == "X" then
    return "Security Status: Close (X)"
  end
  if value == "S" then
    return "Security Status: Halt (S)"
  end
  if value == "U" then
    return "Security Status: Unhalt (U)"
  end
  if value == "T" then
    return "Security Status: Unhalt A Dark Series (T)"
  end
  if value == "Q" then
    return "Security Status: End Of Rfq Auction (Q)"
  end

  return "Security Status: Unknown("..value..")"
end

-- Dissect: Security Status
nyse_amexoptions_deepfeed_xdp_v1_3_a.security_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.security_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.security_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Type: Type of Security

nyse_amexoptions_deepfeed_xdp_v1_3_a.security_type = {}

-- Size: Security Type
nyse_amexoptions_deepfeed_xdp_v1_3_a.security_type.size = 1

-- Display: Security Type
nyse_amexoptions_deepfeed_xdp_v1_3_a.security_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Type: No Value"
  end

  if value == "A" then
    return "Security Type: Adr (A)"
  end
  if value == "C" then
    return "Security Type: Common Stock (C)"
  end
  if value == "D" then
    return "Security Type: Debentures (D)"
  end
  if value == "E" then
    return "Security Type: Etf (E)"
  end
  if value == "F" then
    return "Security Type: Foreign (F)"
  end
  if value == "H" then
    return "Security Type: American Depository Shares (H)"
  end
  if value == "I" then
    return "Security Type: Units (I)"
  end
  if value == "M" then
    return "Security Type: Miscliquid Trust (M)"
  end
  if value == "O" then
    return "Security Type: Ordinary Shares (O)"
  end
  if value == "P" then
    return "Security Type: Preferred Stock (P)"
  end
  if value == "R" then
    return "Security Type: Rights (R)"
  end
  if value == "S" then
    return "Security Type: Shares Of Beneficiary Interest (S)"
  end
  if value == "T" then
    return "Security Type: Test (T)"
  end
  if value == "U" then
    return "Security Type: Closed End Fund (U)"
  end
  if value == "W" then
    return "Security Type: Warrant (W)"
  end
  if value == "X" then
    return "Security Type: Index (X)"
  end

  return "Security Type: Unknown("..value..")"
end

-- Dissect: Security Type
nyse_amexoptions_deepfeed_xdp_v1_3_a.security_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.security_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.security_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: The message sequence number of the first message in this packet

nyse_amexoptions_deepfeed_xdp_v1_3_a.sequence_number = {}

-- Size: Sequence Number
nyse_amexoptions_deepfeed_xdp_v1_3_a.sequence_number.size = 4

-- Parse: Sequence Number
nyse_amexoptions_deepfeed_xdp_v1_3_a.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
nyse_amexoptions_deepfeed_xdp_v1_3_a.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nyse_amexoptions_deepfeed_xdp_v1_3_a.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.sequence_number.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.sequence_number.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Series Index: The unique ID of the symbol in the Series Index message

nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index = {}

-- Size: Series Index
nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.size = 4

-- Parse: Series Index
nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.parse = TvbRange.le_uint

-- Lookup: Series Index
nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.lookup = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.display(value, buffer, offset, packet, parent)

  if not show.records then
    nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index_mapping_message.current = nil
    tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.series_index, range, value, display)

    return offset + length, value
  end

  -- Lookup Series Index Mapping Message record
  local record = nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.current.series_index_mapping_message[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index_mapping_message.current = record

  local field_tree = tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.series_index, range, value, display)

  if record ~= nil then
    if record.option_symbol_root ~= nil then
      local entry_option_symbol_root = tree.add(field_tree, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.option_symbol_root, record.option_symbol_root)
      tree.set_generated(entry_option_symbol_root)
    end
    if record.price_scale_code ~= nil then
      local entry_price_scale_code = tree.add(field_tree, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.price_scale_code, record.price_scale_code)
      tree.set_generated(entry_price_scale_code)
    end
  end

  return offset + length, value, record
end

-- Display: Series Index
nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.display = function(value)
  return "Series Index: "..value
end

-- Dissect: Series Index
nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.series_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Ns: The nanosecond offset from the SourceTime.

nyse_amexoptions_deepfeed_xdp_v1_3_a.source_ns = {}

-- Size: Source Ns
nyse_amexoptions_deepfeed_xdp_v1_3_a.source_ns.size = 4

-- Parse: Source Ns
nyse_amexoptions_deepfeed_xdp_v1_3_a.source_ns.parse = TvbRange.le_uint

-- Display: Source Ns
nyse_amexoptions_deepfeed_xdp_v1_3_a.source_ns.display = function(value)
  return "Source Ns: "..value
end

-- Dissect: Source Ns
nyse_amexoptions_deepfeed_xdp_v1_3_a.source_ns.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_ns.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_ns.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_ns.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.source_ns, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Time: The time when this msg was generated in the order book, in seconds since Jan 1, 1970
-- 00:00:00 UTC.

nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time = {}

-- Size: Source Time
nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.size = 4

-- Parse: Source Time
nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.parse = TvbRange.le_uint

-- Store: Source Time
nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.current = nil

-- Generated: Source Time
nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.source_time
  if nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp_format == 3 then field = omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.source_time_utc end
  local source_time = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(source_time)
end

-- Dissect: Source Time
nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.source_time
  if nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp_format == 3 then field = omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.source_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Time Ns: The nanosecond offset from the SourceTime.

nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time_ns = {}

-- Size: Source Time Ns
nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time_ns.size = 4

-- Parse: Source Time Ns
nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time_ns.parse = TvbRange.le_uint

-- Display: Source Time Ns
nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time_ns.display = function(value)
  return "Source Time Ns: "..value
end

-- Dissect: Source Time Ns
nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time_ns.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time_ns.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time_ns.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time_ns.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.source_time_ns, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stream Id: Identifies Stream on which this symbol will be updated

nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id = {}

-- Size: Stream Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id.size = 2

-- Parse: Stream Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id.parse = TvbRange.le_uint

-- Display: Stream Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id.display = function(value)
  return "Stream Id: "..value
end

-- Dissect: Stream Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.stream_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price: Strike price. ASCII 0-9 with optional decimal point. EG: 51.75, 123

nyse_amexoptions_deepfeed_xdp_v1_3_a.strike_price = {}

-- Size: Strike Price
nyse_amexoptions_deepfeed_xdp_v1_3_a.strike_price.size = 10

-- Display: Strike Price
nyse_amexoptions_deepfeed_xdp_v1_3_a.strike_price.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Strike Price: No Value"
  end

  return "Strike Price: "..value
end

-- Dissect: Strike Price
nyse_amexoptions_deepfeed_xdp_v1_3_a.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.strike_price.size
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

  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.strike_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Seq Num: Sequence number of messages for the Outright options symbol.

nyse_amexoptions_deepfeed_xdp_v1_3_a.symbol_seq_num = {}

-- Size: Symbol Seq Num
nyse_amexoptions_deepfeed_xdp_v1_3_a.symbol_seq_num.size = 4

-- Parse: Symbol Seq Num
nyse_amexoptions_deepfeed_xdp_v1_3_a.symbol_seq_num.parse = TvbRange.le_uint

-- Display: Symbol Seq Num
nyse_amexoptions_deepfeed_xdp_v1_3_a.symbol_seq_num.display = function(value)
  return "Symbol Seq Num: "..value
end

-- Dissect: Symbol Seq Num
nyse_amexoptions_deepfeed_xdp_v1_3_a.symbol_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.symbol_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.symbol_seq_num.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.symbol_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.symbol_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- System Id: ID of the Originating System

nyse_amexoptions_deepfeed_xdp_v1_3_a.system_id = {}

-- Size: System Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.system_id.size = 1

-- Parse: System Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.system_id.parse = TvbRange.uint

-- Display: System Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.system_id.display = function(value)
  return "System Id: "..value
end

-- Dissect: System Id
nyse_amexoptions_deepfeed_xdp_v1_3_a.system_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.system_id.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.system_id.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.system_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.system_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Third Level Customer Volume: Total volume of customer orders at the third level

nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_customer_volume = {}

-- Size: Third Level Customer Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_customer_volume.size = 2

-- Parse: Third Level Customer Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_customer_volume.parse = TvbRange.le_uint

-- Display: Third Level Customer Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_customer_volume.display = function(value)
  return "Third Level Customer Volume: "..value
end

-- Dissect: Third Level Customer Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_customer_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_customer_volume.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_customer_volume.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_customer_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.third_level_customer_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Third Level Price: Price of third buy level

nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price = {}

-- Size: Third Level Price
nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price.size = 4

-- Parse: Third Level Price
nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price.parse = TvbRange.le_int

-- Display: Third Level Price
nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price.display = function(value)
  return "Third Level Price: "..value
end

-- Dissect: Third Level Price
nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.third_level_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Third Level Volume: Total volume at third price level

nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_volume = {}

-- Size: Third Level Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_volume.size = 2

-- Parse: Third Level Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_volume.parse = TvbRange.le_uint

-- Display: Third Level Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_volume.display = function(value)
  return "Third Level Volume: "..value
end

-- Dissect: Third Level Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_volume.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_volume.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.third_level_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Third Volume: Total volume at Third price level

nyse_amexoptions_deepfeed_xdp_v1_3_a.third_volume = {}

-- Size: Third Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.third_volume.size = 2

-- Parse: Third Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.third_volume.parse = TvbRange.le_uint

-- Display: Third Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.third_volume.display = function(value)
  return "Third Volume: "..value
end

-- Dissect: Third Volume
nyse_amexoptions_deepfeed_xdp_v1_3_a.third_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_volume.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_volume.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.third_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Index: The unique ID of the symbol in the Series Index message

nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index = {}

-- Size: Underlying Index
nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index.size = 4

-- Parse: Underlying Index
nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index.parse = TvbRange.le_uint

-- Display: Underlying Index
nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index.display = function(value)
  return "Underlying Index: "..value
end

-- Dissect: Underlying Index
nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.underlying_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Seq Num: Sequence number of messages for the underlying symbol.

nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_seq_num = {}

-- Size: Underlying Seq Num
nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_seq_num.size = 4

-- Parse: Underlying Seq Num
nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_seq_num.parse = TvbRange.le_uint

-- Display: Underlying Seq Num
nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_seq_num.display = function(value)
  return "Underlying Seq Num: "..value
end

-- Dissect: Underlying Seq Num
nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_seq_num.parse(range)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.underlying_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Symbol: Full symbol in NYSE Symbology.

nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_symbol = {}

-- Size: Underlying Symbol
nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_symbol.size = 11

-- Display: Underlying Symbol
nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Symbol: No Value"
  end

  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_symbol.size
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

  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- First Level Price Calculate

nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price_calculate = {}

-- Display: First Level Price Calculate
nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price_calculate.display = function(value)
  return "First Level Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: First Level Price Calculate
nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.first_level_price_calculate, range, value, display)
  local mantissa_display = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price.display(mantissa)

  tree.add(field_tree, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.first_level_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: First Level Price Calculate
nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_amexoptions_deepfeed_xdp_v1_3_a.format_decimals then
    local record = nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Second Level Price Calculate

nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price_calculate = {}

-- Display: Second Level Price Calculate
nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price_calculate.display = function(value)
  return "Second Level Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Second Level Price Calculate
nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.second_level_price_calculate, range, value, display)
  local mantissa_display = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price.display(mantissa)

  tree.add(field_tree, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.second_level_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Second Level Price Calculate
nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_amexoptions_deepfeed_xdp_v1_3_a.format_decimals then
    local record = nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Timestamp

nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp = {}

-- Translate: Timestamp
nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp.translate = function(source_time_ns, stored_source_time)
  return UInt64.new(stored_source_time) * 1000000000 + source_time_ns
end

-- Display: Timestamp
nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp.display = function(source_time_ns, stored_source_time)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_source_time + math.floor(source_time_ns / 1000000000)
  local fraction = source_time_ns % 1000000000

  local format = nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp.composite = function(buffer, offset, stored_source_time, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time_ns.size
  local range = buffer(offset, length)
  local source_time_ns = range:le_uint()
  local value = nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp.translate(source_time_ns, stored_source_time)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp.display(source_time_ns, stored_source_time, packet)
  parent = tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.timestamp, range, value, display)

  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.generated(stored_source_time, range, packet, parent)

  display = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time_ns.display(source_time_ns)
  tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.source_time_ns, range, source_time_ns, display)

  return offset + length, value
end

-- Dissect: Timestamp
nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp.dissect = function(buffer, offset, packet, parent)
  if nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp_format ~= 0 then
    local stored_source_time = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.current

    if stored_source_time ~= nil then
      return nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp.composite(buffer, offset, stored_source_time, packet, parent)
    end
  end

  return nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time_ns.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Third Level Price Calculate

nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price_calculate = {}

-- Display: Third Level Price Calculate
nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price_calculate.display = function(value)
  return "Third Level Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Third Level Price Calculate
nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.third_level_price_calculate, range, value, display)
  local mantissa_display = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price.display(mantissa)

  tree.add(field_tree, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.third_level_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Third Level Price Calculate
nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_amexoptions_deepfeed_xdp_v1_3_a.format_decimals then
    local record = nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Nyse AmexOptions DeepFeed Xdp 1.3.a
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Sequence Number Reset Message: This message is sent to reset the Message Sequence Number at start
-- of day, or in response to failures.

nyse_amexoptions_deepfeed_xdp_v1_3_a.sequence_number_reset_message = {}

-- Size: Sequence Number Reset Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.sequence_number_reset_message.size =
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.product_id.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.channel_id.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.size

-- Display: Sequence Number Reset Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.sequence_number_reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Number Reset Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.sequence_number_reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_amexoptions_deepfeed_xdp_v1_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_amexoptions_deepfeed_xdp_v1_3_a.channel_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Sequence Number Reset Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.sequence_number_reset_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.sequence_number_reset_message, buffer(offset, 0))
    local index = nyse_amexoptions_deepfeed_xdp_v1_3_a.sequence_number_reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.sequence_number_reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_deepfeed_xdp_v1_3_a.sequence_number_reset_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Stream Id Message: In all multicast channels, a Stream ID Message is sent immediately after each
-- packet header to uniquely identify the source or Stream ID of the data in the packet.

nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id_message = {}

-- Size: Stream Id Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id_message.size =
  nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.size

-- Display: Stream Id Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stream Id Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stream Id: Binary
  index, stream_id = nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Stream Id Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.stream_id_message, buffer(offset, 0))
    local index = nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Series Index Mapping Message: On system startup, each multicast channel sends all the symbols on
-- its channel. Underlying Index Mapping messages are published first, followed by all Series Index
-- Mapping messages, and for the Complex feed, Complex Symbol Definitions last of all.

nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index_mapping_message = {}

-- Size: Series Index Mapping Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index_mapping_message.size =
  nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.channel_id.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_a_1.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.market_id.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.system_id.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_b_1.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.contract_multiplier.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.maturity_date.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.put_or_call.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.strike_price.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.price_scale_code.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_symbol.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.option_symbol_root.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.group_id.size

-- Display: Series Index Mapping Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Series Index Mapping Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Series Index: Binary
  index, series_index = nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_amexoptions_deepfeed_xdp_v1_3_a.channel_id.dissect(buffer, index, packet, parent)

  -- Reserved A 1: reserved
  if show.padding then
    index, reserved_a_1 = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_a_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_a_1.size
  end

  -- Market Id: Binary
  index, market_id = nyse_amexoptions_deepfeed_xdp_v1_3_a.market_id.dissect(buffer, index, packet, parent)

  -- System Id: Binary
  index, system_id = nyse_amexoptions_deepfeed_xdp_v1_3_a.system_id.dissect(buffer, index, packet, parent)

  -- Reserved B 1: reserved
  if show.padding then
    index, reserved_b_1 = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_b_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_b_1.size
  end

  -- Stream Id: Binary
  index, stream_id = nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id.dissect(buffer, index, packet, parent)

  -- Underlying Index: Binary
  index, underlying_index = nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index.dissect(buffer, index, packet, parent)

  -- Contract Multiplier: Binary
  index, contract_multiplier = nyse_amexoptions_deepfeed_xdp_v1_3_a.contract_multiplier.dissect(buffer, index, packet, parent)

  -- Maturity Date: ASCII
  index, maturity_date = nyse_amexoptions_deepfeed_xdp_v1_3_a.maturity_date.dissect(buffer, index, packet, parent)

  -- Put Or Call: Binary
  index, put_or_call = nyse_amexoptions_deepfeed_xdp_v1_3_a.put_or_call.dissect(buffer, index, packet, parent)

  -- Strike Price: ASCII
  index, strike_price = nyse_amexoptions_deepfeed_xdp_v1_3_a.strike_price.dissect(buffer, index, packet, parent)

  -- Price Scale Code: Binary
  index, price_scale_code = nyse_amexoptions_deepfeed_xdp_v1_3_a.price_scale_code.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: ASCII
  index, underlying_symbol = nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Option Symbol Root: ASCII
  index, option_symbol_root = nyse_amexoptions_deepfeed_xdp_v1_3_a.option_symbol_root.dissect(buffer, index, packet, parent)

  -- Group Id: Binary
  index, group_id = nyse_amexoptions_deepfeed_xdp_v1_3_a.group_id.dissect(buffer, index, packet, parent)

  -- Cache Series Index Mapping Message record by series_index
  if show.records and not packet.visited then
    nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.current.series_index_mapping_message[series_index] = {
      record_frame = packet.number,
      record_previous = nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.current.series_index_mapping_message[series_index],
      series_index = series_index,
      series_index = series_index,
      option_symbol_root = option_symbol_root,
      price_scale_code = price_scale_code,
    }
  end

  return index
end

-- Dissect: Series Index Mapping Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.series_index_mapping_message, buffer(offset, 0))
    local index = nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Underlying Index Mapping Message: On system startup, each multicast channel sends all the symbols
-- on its channel. Underlying Index Mapping messages are published first, followed by all Series
-- Index Mapping messages, and for the Complex feed, Complex Symbol Definitions last of all.

nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index_mapping_message = {}

-- Size: Underlying Index Mapping Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index_mapping_message.size =
  nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_symbol.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.channel_id.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.market_id.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.system_id.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.exchange_code.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.price_scale_code.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.security_type.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.price_resolution.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.size

-- Display: Underlying Index Mapping Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Index Mapping Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Underlying Index: Binary
  index, underlying_index = nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: ASCII
  index, underlying_symbol = nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_amexoptions_deepfeed_xdp_v1_3_a.channel_id.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_amexoptions_deepfeed_xdp_v1_3_a.market_id.dissect(buffer, index, packet, parent)

  -- System Id: Binary
  index, system_id = nyse_amexoptions_deepfeed_xdp_v1_3_a.system_id.dissect(buffer, index, packet, parent)

  -- Exchange Code: ASCII
  index, exchange_code = nyse_amexoptions_deepfeed_xdp_v1_3_a.exchange_code.dissect(buffer, index, packet, parent)

  -- Price Scale Code: Binary
  index, price_scale_code = nyse_amexoptions_deepfeed_xdp_v1_3_a.price_scale_code.dissect(buffer, index, packet, parent)

  -- Security Type: ASCII
  index, security_type = nyse_amexoptions_deepfeed_xdp_v1_3_a.security_type.dissect(buffer, index, packet, parent)

  -- Price Resolution: Binary
  index, price_resolution = nyse_amexoptions_deepfeed_xdp_v1_3_a.price_resolution.dissect(buffer, index, packet, parent)

  -- Reserved 1: reserved
  if show.padding then
    index, reserved_1 = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.size
  end

  return index
end

-- Dissect: Underlying Index Mapping Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.underlying_index_mapping_message, buffer(offset, 0))
    local index = nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Outright Market Depth Sell Message: The Refresh Market Depth Sell message is sent in the
-- event no Sell Market Depth messages are published for the symbol for 2 consecutive minutes.

nyse_amexoptions_deepfeed_xdp_v1_3_a.refresh_outright_market_depth_sell_message = {}

-- Size: Refresh Outright Market Depth Sell Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.refresh_outright_market_depth_sell_message.size =
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.first_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.second_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.third_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.quote_condition.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_customer_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_customer_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_customer_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.size

-- Display: Refresh Outright Market Depth Sell Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.refresh_outright_market_depth_sell_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Outright Market Depth Sell Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.refresh_outright_market_depth_sell_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_amexoptions_deepfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- First Level Price: Signed Binary
  index, first_level_price = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price_calculate.dissect(buffer, index, packet, parent)

  -- Second Level Price: Signed Binary
  index, second_level_price = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price_calculate.dissect(buffer, index, packet, parent)

  -- Third Level Price: Signed Binary
  index, third_level_price = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price_calculate.dissect(buffer, index, packet, parent)

  -- First Volume: Binary
  index, first_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_volume.dissect(buffer, index, packet, parent)

  -- Second Volume: Binary
  index, second_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_volume.dissect(buffer, index, packet, parent)

  -- Third Volume: Binary
  index, third_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_volume.dissect(buffer, index, packet, parent)

  -- Quote Condition: ASCII
  index, quote_condition = nyse_amexoptions_deepfeed_xdp_v1_3_a.quote_condition.dissect(buffer, index, packet, parent)

  -- Reserved 1: reserved
  if show.padding then
    index, reserved_1 = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.size
  end

  -- First Level Customer Volume: Binary
  index, first_level_customer_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_customer_volume.dissect(buffer, index, packet, parent)

  -- Second Level Customer Volume: Binary
  index, second_level_customer_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_customer_volume.dissect(buffer, index, packet, parent)

  -- Third Level Customer Volume: Binary
  index, third_level_customer_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_customer_volume.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Refresh Outright Market Depth Sell Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.refresh_outright_market_depth_sell_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.refresh_outright_market_depth_sell_message, buffer(offset, 0))
    local index = nyse_amexoptions_deepfeed_xdp_v1_3_a.refresh_outright_market_depth_sell_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.refresh_outright_market_depth_sell_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_deepfeed_xdp_v1_3_a.refresh_outright_market_depth_sell_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Outright Market Depth Buy Message: The Refresh Market Depth Buy message is sent in the
-- event no Buy Market Depth messages are published for the symbol for 2 consecutive minutes.

nyse_amexoptions_deepfeed_xdp_v1_3_a.refresh_outright_market_depth_buy_message = {}

-- Size: Refresh Outright Market Depth Buy Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.refresh_outright_market_depth_buy_message.size =
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_ns.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.first_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.second_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.third_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.quote_condition.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_customer_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_customer_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_customer_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.size

-- Display: Refresh Outright Market Depth Buy Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.refresh_outright_market_depth_buy_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Outright Market Depth Buy Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.refresh_outright_market_depth_buy_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Ns: Binary
  index, source_ns = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_ns.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_amexoptions_deepfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- First Level Price: Signed Binary
  index, first_level_price = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price_calculate.dissect(buffer, index, packet, parent)

  -- Second Level Price: Signed Binary
  index, second_level_price = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price_calculate.dissect(buffer, index, packet, parent)

  -- Third Level Price: Signed Binary
  index, third_level_price = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price_calculate.dissect(buffer, index, packet, parent)

  -- First Volume: Binary
  index, first_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_volume.dissect(buffer, index, packet, parent)

  -- Second Volume: Binary
  index, second_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_volume.dissect(buffer, index, packet, parent)

  -- Third Volume: Binary
  index, third_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_volume.dissect(buffer, index, packet, parent)

  -- Quote Condition: ASCII
  index, quote_condition = nyse_amexoptions_deepfeed_xdp_v1_3_a.quote_condition.dissect(buffer, index, packet, parent)

  -- Reserved 1: reserved
  if show.padding then
    index, reserved_1 = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.size
  end

  -- First Level Customer Volume: Binary
  index, first_level_customer_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_customer_volume.dissect(buffer, index, packet, parent)

  -- Second Level Customer Volume: Binary
  index, second_level_customer_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_customer_volume.dissect(buffer, index, packet, parent)

  -- Third Level Customer Volume: Binary
  index, third_level_customer_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_customer_volume.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Refresh Outright Market Depth Buy Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.refresh_outright_market_depth_buy_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.refresh_outright_market_depth_buy_message, buffer(offset, 0))
    local index = nyse_amexoptions_deepfeed_xdp_v1_3_a.refresh_outright_market_depth_buy_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.refresh_outright_market_depth_buy_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_deepfeed_xdp_v1_3_a.refresh_outright_market_depth_buy_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Outright Series Status Message: The Series Status message is used to inform the subscribers of
-- changes in symbol status of an outright symbol.

nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_series_status_message = {}

-- Size: Outright Series Status Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_series_status_message.size =
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.security_status.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.halt_condition.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.size

-- Display: Outright Series Status Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_series_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Outright Series Status Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_series_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_amexoptions_deepfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Security Status: ASCII
  index, security_status = nyse_amexoptions_deepfeed_xdp_v1_3_a.security_status.dissect(buffer, index, packet, parent)

  -- Halt Condition: ASCII
  index, halt_condition = nyse_amexoptions_deepfeed_xdp_v1_3_a.halt_condition.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Outright Series Status Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_series_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.outright_series_status_message, buffer(offset, 0))
    local index = nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_series_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_series_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_series_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Underlying Status Message: The Underlying Status message is used to inform the subscribers of
-- changes in the status of an Underlying symbol.

nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_status_message = {}

-- Size: Underlying Status Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_status_message.size =
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_seq_num.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.security_status.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.halt_condition.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.size

-- Display: Underlying Status Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Status Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Underlying Index: Binary
  index, underlying_index = nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index.dissect(buffer, index, packet, parent)

  -- Underlying Seq Num: Binary
  index, underlying_seq_num = nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_seq_num.dissect(buffer, index, packet, parent)

  -- Security Status: ASCII
  index, security_status = nyse_amexoptions_deepfeed_xdp_v1_3_a.security_status.dissect(buffer, index, packet, parent)

  -- Halt Condition: ASCII
  index, halt_condition = nyse_amexoptions_deepfeed_xdp_v1_3_a.halt_condition.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Underlying Status Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.underlying_status_message, buffer(offset, 0))
    local index = nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Outright Market Depth Sell Message: The Sell Market Depth message provides prices and aggregated
-- volumes for each of the best three Sell levels.

nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_market_depth_sell_message = {}

-- Size: Outright Market Depth Sell Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_market_depth_sell_message.size =
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_ns.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.first_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.second_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.third_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.quote_condition.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_customer_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_customer_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_customer_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.size

-- Display: Outright Market Depth Sell Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_market_depth_sell_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Outright Market Depth Sell Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_market_depth_sell_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Ns: Binary
  index, source_ns = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_ns.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_amexoptions_deepfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- First Level Price: Signed Binary
  index, first_level_price = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price_calculate.dissect(buffer, index, packet, parent)

  -- Second Level Price: Signed Binary
  index, second_level_price = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price_calculate.dissect(buffer, index, packet, parent)

  -- Third Level Price: Signed Binary
  index, third_level_price = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price_calculate.dissect(buffer, index, packet, parent)

  -- First Volume: Binary
  index, first_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_volume.dissect(buffer, index, packet, parent)

  -- Second Volume: Binary
  index, second_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_volume.dissect(buffer, index, packet, parent)

  -- Third Volume: Binary
  index, third_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_volume.dissect(buffer, index, packet, parent)

  -- Quote Condition: ASCII
  index, quote_condition = nyse_amexoptions_deepfeed_xdp_v1_3_a.quote_condition.dissect(buffer, index, packet, parent)

  -- Reserved 1: reserved
  if show.padding then
    index, reserved_1 = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.size
  end

  -- First Level Customer Volume: Binary
  index, first_level_customer_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_customer_volume.dissect(buffer, index, packet, parent)

  -- Second Level Customer Volume: Binary
  index, second_level_customer_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_customer_volume.dissect(buffer, index, packet, parent)

  -- Third Level Customer Volume: Binary
  index, third_level_customer_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_customer_volume.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Outright Market Depth Sell Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_market_depth_sell_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.outright_market_depth_sell_message, buffer(offset, 0))
    local index = nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_market_depth_sell_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_market_depth_sell_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_market_depth_sell_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Outright Market Depth Buy Message: The Buy Market Depth message provides prices and aggregated
-- volumes for each of the best three Buy levels.

nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_market_depth_buy_message = {}

-- Size: Outright Market Depth Buy Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_market_depth_buy_message.size =
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_ns.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.quote_condition.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_customer_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_customer_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_customer_volume.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.size

-- Display: Outright Market Depth Buy Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_market_depth_buy_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Outright Market Depth Buy Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_market_depth_buy_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Ns: Binary
  index, source_ns = nyse_amexoptions_deepfeed_xdp_v1_3_a.source_ns.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_amexoptions_deepfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- First Level Price: Signed Binary
  index, first_level_price = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_price_calculate.dissect(buffer, index, packet, parent)

  -- Second Level Price: Signed Binary
  index, second_level_price = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_price_calculate.dissect(buffer, index, packet, parent)

  -- Third Level Price: Signed Binary
  index, third_level_price = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_price_calculate.dissect(buffer, index, packet, parent)

  -- First Level Volume: Binary
  index, first_level_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_volume.dissect(buffer, index, packet, parent)

  -- Second Level Volume: Binary
  index, second_level_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_volume.dissect(buffer, index, packet, parent)

  -- Third Level Volume: Binary
  index, third_level_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_volume.dissect(buffer, index, packet, parent)

  -- Quote Condition: ASCII
  index, quote_condition = nyse_amexoptions_deepfeed_xdp_v1_3_a.quote_condition.dissect(buffer, index, packet, parent)

  -- Reserved 1: reserved
  if show.padding then
    index, reserved_1 = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_1.size
  end

  -- First Level Customer Volume: Binary
  index, first_level_customer_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.first_level_customer_volume.dissect(buffer, index, packet, parent)

  -- Second Level Customer Volume: Binary
  index, second_level_customer_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.second_level_customer_volume.dissect(buffer, index, packet, parent)

  -- Third Level Customer Volume: Binary
  index, third_level_customer_volume = nyse_amexoptions_deepfeed_xdp_v1_3_a.third_level_customer_volume.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_deepfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Outright Market Depth Buy Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_market_depth_buy_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.outright_market_depth_buy_message, buffer(offset, 0))
    local index = nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_market_depth_buy_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_market_depth_buy_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_market_depth_buy_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

nyse_amexoptions_deepfeed_xdp_v1_3_a.payload = {}

-- Dispatch: Payload
nyse_amexoptions_deepfeed_xdp_v1_3_a.payload.dispatch = {
  [403] = nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_market_depth_buy_message.dissect,
  [405] = nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_market_depth_sell_message.dissect,
  [419] = nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_status_message.dissect,
  [421] = nyse_amexoptions_deepfeed_xdp_v1_3_a.outright_series_status_message.dissect,
  [503] = nyse_amexoptions_deepfeed_xdp_v1_3_a.refresh_outright_market_depth_buy_message.dissect,
  [505] = nyse_amexoptions_deepfeed_xdp_v1_3_a.refresh_outright_market_depth_sell_message.dissect,
  [435] = nyse_amexoptions_deepfeed_xdp_v1_3_a.underlying_index_mapping_message.dissect,
  [437] = nyse_amexoptions_deepfeed_xdp_v1_3_a.series_index_mapping_message.dissect,
  [455] = nyse_amexoptions_deepfeed_xdp_v1_3_a.stream_id_message.dissect,
  [1] = nyse_amexoptions_deepfeed_xdp_v1_3_a.sequence_number_reset_message.dissect,
}

-- Dissect: Payload
nyse_amexoptions_deepfeed_xdp_v1_3_a.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nyse_amexoptions_deepfeed_xdp_v1_3_a.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header

nyse_amexoptions_deepfeed_xdp_v1_3_a.message_header = {}

-- Size: Message Header
nyse_amexoptions_deepfeed_xdp_v1_3_a.message_header.size =
  nyse_amexoptions_deepfeed_xdp_v1_3_a.message_size.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.message_type.size

-- Display: Message Header
nyse_amexoptions_deepfeed_xdp_v1_3_a.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nyse_amexoptions_deepfeed_xdp_v1_3_a.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: 2 Byte Unsigned Fixed Width Integer
  index, message_size = nyse_amexoptions_deepfeed_xdp_v1_3_a.message_size.dissect(buffer, index, packet, parent)

  -- Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 10 values
  index, message_type = nyse_amexoptions_deepfeed_xdp_v1_3_a.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nyse_amexoptions_deepfeed_xdp_v1_3_a.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.message_header, buffer(offset, 0))
    local index = nyse_amexoptions_deepfeed_xdp_v1_3_a.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_deepfeed_xdp_v1_3_a.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message

nyse_amexoptions_deepfeed_xdp_v1_3_a.message = {}

-- Display: Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nyse_amexoptions_deepfeed_xdp_v1_3_a.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 2, 2):le_uint()

  -- Payload: Runtime Type with 10 branches
  index = nyse_amexoptions_deepfeed_xdp_v1_3_a.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nyse_amexoptions_deepfeed_xdp_v1_3_a.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(nyse_amexoptions_deepfeed_xdp_v1_3_a.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nyse_amexoptions_deepfeed_xdp_v1_3_a.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Send Time: The time when this packet was published to the multicast channel

nyse_amexoptions_deepfeed_xdp_v1_3_a.send_time = {}

-- Size: Send Time
nyse_amexoptions_deepfeed_xdp_v1_3_a.send_time.size =
  nyse_amexoptions_deepfeed_xdp_v1_3_a.seconds.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.nanoseconds.size

-- Display: Send Time
nyse_amexoptions_deepfeed_xdp_v1_3_a.send_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Send Time
nyse_amexoptions_deepfeed_xdp_v1_3_a.send_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: 4 Byte Unsigned Fixed Width Integer
  index, seconds = nyse_amexoptions_deepfeed_xdp_v1_3_a.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: 4 Byte Unsigned Fixed Width Integer
  index, nanoseconds = nyse_amexoptions_deepfeed_xdp_v1_3_a.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local send_time = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, send_time
end

-- Dissect: Send Time
nyse_amexoptions_deepfeed_xdp_v1_3_a.send_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):le_uint()
    local nanoseconds = buffer(offset + 4, 4):le_uint()
    local length = nyse_amexoptions_deepfeed_xdp_v1_3_a.send_time.size
    -- The preference picks the field declared in its time base
    local field = omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.send_time_utc
    if nyse_amexoptions_deepfeed_xdp_v1_3_a.timestamp_format == 2 then field = omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.send_time end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = nyse_amexoptions_deepfeed_xdp_v1_3_a.send_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_deepfeed_xdp_v1_3_a.send_time.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet Header

nyse_amexoptions_deepfeed_xdp_v1_3_a.packet_header = {}

-- Size: Packet Header
nyse_amexoptions_deepfeed_xdp_v1_3_a.packet_header.size =
  nyse_amexoptions_deepfeed_xdp_v1_3_a.packet_size.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.delivery_flag.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.message_count.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.sequence_number.size + 
  nyse_amexoptions_deepfeed_xdp_v1_3_a.send_time.size

-- Display: Packet Header
nyse_amexoptions_deepfeed_xdp_v1_3_a.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nyse_amexoptions_deepfeed_xdp_v1_3_a.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Size: 2 Byte Unsigned Fixed Width Integer
  index, packet_size = nyse_amexoptions_deepfeed_xdp_v1_3_a.packet_size.dissect(buffer, index, packet, parent)

  -- Delivery Flag: 1 Byte Unsigned Fixed Width Integer Enum with 6 values
  index, delivery_flag = nyse_amexoptions_deepfeed_xdp_v1_3_a.delivery_flag.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = nyse_amexoptions_deepfeed_xdp_v1_3_a.message_count.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = nyse_amexoptions_deepfeed_xdp_v1_3_a.sequence_number.dissect(buffer, index, packet, parent)

  -- Send Time: Struct of 2 fields
  index, send_time = nyse_amexoptions_deepfeed_xdp_v1_3_a.send_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
nyse_amexoptions_deepfeed_xdp_v1_3_a.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.fields.packet_header, buffer(offset, 0))
    local index = nyse_amexoptions_deepfeed_xdp_v1_3_a.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_deepfeed_xdp_v1_3_a.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_deepfeed_xdp_v1_3_a.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Xdp Udp Packet

nyse_amexoptions_deepfeed_xdp_v1_3_a.packet = {}

-- Verify required size of Udp packet
nyse_amexoptions_deepfeed_xdp_v1_3_a.packet.requiredsize = function(buffer)
  return buffer:len() >= nyse_amexoptions_deepfeed_xdp_v1_3_a.packet_header.size
end

-- Dissect Packet
nyse_amexoptions_deepfeed_xdp_v1_3_a.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.data(packet)
  if not packet.visited then
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
  end
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = nyse_amexoptions_deepfeed_xdp_v1_3_a.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload and message_index < message_count do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.experts.undecoded, "Message Size runs past the end of the payload")
      break
    end

    -- Dependency element: Message Size
    local message_size = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_size < 4 then
      parent:add_proto_expert_info(omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.experts.message_size_too_small, "Message of "..message_size.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = nyse_amexoptions_deepfeed_xdp_v1_3_a.message.dissect(buffer, index, packet, parent, message_size, message_index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Bytes the count leaves are no entry it states
  if message_index >= message_count and index < end_of_payload then
    parent:add_proto_expert_info(omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.experts.uncounted, "Bytes remain past the "..message_count.." Message the count states")
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.init()
  nyse_amexoptions_deepfeed_xdp_v1_3_a.source_time.current = nil
  nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.current = nil
  nyse_amexoptions_deepfeed_xdp_v1_3_a.conversation.flows = {}
end

-- Dissector for Nyse AmexOptions DeepFeed Xdp 1.3.a
function omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nyse_amexoptions_deepfeed_xdp_v1_3_a, buffer(), omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.description, "("..buffer:len().." Bytes)")
  return nyse_amexoptions_deepfeed_xdp_v1_3_a.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
nyse_amexoptions_deepfeed_xdp_v1_3_a.packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local message_type = buffer(18, 2):le_uint()

  -- Outright Market Depth Buy Message
  if message_type == 403 then
    return true
  end

  -- Outright Market Depth Sell Message
  if message_type == 405 then
    return true
  end

  -- Underlying Status Message
  if message_type == 419 then
    return true
  end

  -- Outright Series Status Message
  if message_type == 421 then
    return true
  end

  -- Refresh Outright Market Depth Buy Message
  if message_type == 503 then
    return true
  end

  -- Refresh Outright Market Depth Sell Message
  if message_type == 505 then
    return true
  end

  -- Underlying Index Mapping Message
  if message_type == 435 then
    return true
  end

  -- Series Index Mapping Message
  if message_type == 437 then
    return true
  end

  -- Stream Id Message
  if message_type == 455 then
    return true
  end

  -- Sequence Number Reset Message
  if message_type == 1 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nyse AmexOptions DeepFeed Xdp 1.3.a (Udp)
local function omi_nyse_amexoptions_deepfeed_xdp_v1_3_a_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nyse_amexoptions_deepfeed_xdp_v1_3_a.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not nyse_amexoptions_deepfeed_xdp_v1_3_a.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nyse_amexoptions_deepfeed_xdp_v1_3_a
  omi_nyse_amexoptions_deepfeed_xdp_v1_3_a.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nyse AmexOptions DeepFeed Xdp 1.3.a
omi_nyse_amexoptions_deepfeed_xdp_v1_3_a:register_heuristic("udp", omi_nyse_amexoptions_deepfeed_xdp_v1_3_a_udp_heuristic)

-- Register Nyse AmexOptions DeepFeed Xdp 1.3.a for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nyse_amexoptions_deepfeed_xdp_v1_3_a)
