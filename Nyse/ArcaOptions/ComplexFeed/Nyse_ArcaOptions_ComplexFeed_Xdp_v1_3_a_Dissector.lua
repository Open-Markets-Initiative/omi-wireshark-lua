-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nyse ArcaOptions ComplexFeed Xdp 1.3.a Protocol
local omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a = Proto("Omi.Nyse.ArcaOptions.ComplexFeed.Xdp.v1.3.a", "Nyse ArcaOptions ComplexFeed Xdp 1.3.a")

-- Protocol table
local nyse_arcaoptions_complexfeed_xdp_v1_3_a = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nyse ArcaOptions ComplexFeed Xdp 1.3.a Fields
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.ask_customer_volume = ProtoField.new("Ask Customer Volume", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.askcustomervolume", ftypes.UINT16, nil, nil, nil, "Total quantity of ‘Customer’ orders available at the above Ask price.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.ask_price = ProtoField.new("Ask Price", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.askprice", ftypes.INT32, nil, nil, nil, "Best Ask price*. Should be used with the Price Scale Code from the Underlying Index Mapping message.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.ask_volume = ProtoField.new("Ask Volume", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.askvolume", ftypes.UINT16, nil, nil, nil, "Total quantity available at the above Ask price.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.bid_customer_volume = ProtoField.new("Bid Customer Volume", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.bidcustomervolume", ftypes.UINT16, nil, nil, nil, "Total quantity of ‘Customer’ orders available at the above Bid price.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.bid_price = ProtoField.new("Bid Price", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.bidprice", ftypes.INT32, nil, nil, nil, "Best Bid price*. Should be used with the Price Scale Code from the Underlying Index Mapping message.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.bid_volume = ProtoField.new("Bid Volume", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.bidvolume", ftypes.UINT16, nil, nil, nil, "Total quantity available at the above Bid price.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.channel_id = ProtoField.new("Channel Id", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.channelid", ftypes.UINT8, nil, nil, nil, "Multicast channel ID of the symbols being provided.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.complex_index = ProtoField.new("Complex Index", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.complexindex", ftypes.UINT32, nil, nil, nil, "The unique ID of the symbol in the Complex Index msg")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.complex_symbol = ProtoField.new("Complex Symbol", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.complexsymbol", ftypes.STRING, nil, nil, nil, "Complex Symbol. This is an alpha numeric symbol which can be used for a unique strategy until one of the legs expire.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.delivery_flag = ProtoField.new("Delivery Flag", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.deliveryflag", ftypes.UINT8, nil, nil, nil, "A flag that indicates whether this is an original, retransmitted, or ‘replayed’ message.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.halt_condition = ProtoField.new("Halt Condition", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.haltcondition", ftypes.STRING, nil, nil, nil, "Not applicable")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.leg_definition = ProtoField.new("Leg Definition", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.legdefinition", ftypes.STRING)
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.leg_ratio_qty = ProtoField.new("Leg Ratio Qty", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.legratioqty", ftypes.UINT16, nil, nil, nil, "Leg ratio")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.leg_security_type = ProtoField.new("Leg Security Type", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.legsecuritytype", ftypes.STRING)
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.market_id = ProtoField.new("Market Id", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.marketid", ftypes.UINT16, nil, nil, nil, "Identifies originating market")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.message_count = ProtoField.new("Message Count", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.messagecount", ftypes.UINT8, nil, nil, nil, "The number of messages in this packet")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.message_size = ProtoField.new("Message Size", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.messagesize", ftypes.UINT16, nil, nil, nil, "Size of the message body in bytes including this field.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.message_type = ProtoField.new("Message Type", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.messagetype", ftypes.UINT16, nil, nil, nil, "The type of this message")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.nanoseconds = ProtoField.new("Nanoseconds", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.nanoseconds", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the Send Time")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.no_of_legs = ProtoField.new("No Of Legs", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.nooflegs", ftypes.UINT16, nil, nil, nil, "Number of legs in complex symbol: 1 – 5")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.packet_size = ProtoField.new("Packet Size", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.packetsize", ftypes.UINT16, nil, nil, nil, "The size of the packet in bytes, including this 16 byte packet header")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.price = ProtoField.new("Price", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.price", ftypes.INT32, nil, nil, nil, "The net amount of money made by the Seller* (the price of the Sell legs minus the price of the Buy legs).")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.product_id = ProtoField.new("Product Id", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.productid", ftypes.UINT8, nil, nil, nil, "The unique ID for this NYSE feed listed in the feed’s client specification.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.quote_condition = ProtoField.new("Quote Condition", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.quotecondition", ftypes.STRING, nil, nil, nil, "QuoteCondition value")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.reserved_1 = ProtoField.new("Reserved 1", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.reserved1", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.reserved_2 = ProtoField.new("Reserved 2", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.reserved2", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.seconds_utc = ProtoField.new("Seconds", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this packet was published to the multicast channel, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.seconds = ProtoField.new("Seconds", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this packet was published to the multicast channel, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.security_status = ProtoField.new("Security Status", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.securitystatus", ftypes.STRING, nil, nil, nil, "SecurityStatus value")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.send_time_utc = ProtoField.new("Send Time", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this packet was published to the multicast channel")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.send_time = ProtoField.new("Send Time", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this packet was published to the multicast channel")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.sequence_number = ProtoField.new("Sequence Number", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.sequencenumber", ftypes.UINT32, nil, nil, nil, "The message sequence number of the first message in this packet")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.side = ProtoField.new("Side", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.side", ftypes.STRING, nil, nil, nil, "Side of the RFQ")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.source_ns = ProtoField.new("Source Ns", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.sourcens", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the SourceTime.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.source_time_utc = ProtoField.new("Source Time", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.sourcetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this msg was generated in the order book, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.source_time = ProtoField.new("Source Time", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.sourcetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this msg was generated in the order book, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.source_time_ns = ProtoField.new("Source Time Ns", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.sourcetimens", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the SourceTime.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.stream_id = ProtoField.new("Stream Id", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.streamid", ftypes.UINT16, nil, nil, nil, "Identifies Stream on which this symbol will be updated")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.symbol_index = ProtoField.new("Symbol Index", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.symbolindex", ftypes.UINT32, nil, nil, nil, "Series index if Security type is Option. Underlying index if Security type is Equity")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.symbol_seq_num = ProtoField.new("Symbol Seq Num", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.symbolseqnum", ftypes.UINT32, nil, nil, nil, "Sequence number of messages for the complex symbol.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.system_id = ProtoField.new("System Id", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.systemid", ftypes.UINT8, nil, nil, nil, "Identifies Trading unit (TU)")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.trade_cond_1 = ProtoField.new("Trade Cond 1", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.tradecond1", ftypes.STRING, nil, nil, nil, "TradeCond1 value")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.trade_cond_2 = ProtoField.new("Trade Cond 2", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.tradecond2", ftypes.STRING, nil, nil, nil, "(blank) n/a for complex symbols")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.trade_id = ProtoField.new("Trade Id", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.tradeid", ftypes.UINT32, nil, nil, nil, "n/a for complex symbols")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.volume_2 = ProtoField.new("Volume 2", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.volume2", ftypes.UINT16, nil, nil, nil, "Total quantity")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.volume_4 = ProtoField.new("Volume 4", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.volume4", ftypes.UINT32, nil, nil, nil, "Volume of the trade in actual number of contracts")

-- Nyse ArcaOptions ComplexFeed Xdp 1.3.a Framing
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.message = ProtoField.new("Message", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.message", ftypes.STRING)
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.message_header = ProtoField.new("Message Header", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.messageheader", ftypes.STRING)
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.packet = ProtoField.new("Packet", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.packet", ftypes.STRING, nil, nil, nil, "Xdp Udp Packet")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.packet_header = ProtoField.new("Packet Header", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.packetheader", ftypes.STRING)

-- Nyse ArcaOptions ComplexFeed 1.3.a Application Messages
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.complex_crossing_rfq_message = ProtoField.new("Complex Crossing Rfq Message", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.complexcrossingrfqmessage", ftypes.STRING, nil, nil, nil, "The Complex Crossing RFQ (Request for Quote) message is sent out in the event of a COA auction on a complex order.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.complex_cube_rfq_message = ProtoField.new("Complex Cube Rfq Message", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.complexcuberfqmessage", ftypes.STRING)
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.complex_quote_message = ProtoField.new("Complex Quote Message", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.complexquotemessage", ftypes.STRING, nil, nil, nil, "The Complex Quote message is a two-sided message providing best bid and offer limits of orders on complex symbols with aggregated volumes at each limit.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.complex_status_message = ProtoField.new("Complex Status Message", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.complexstatusmessage", ftypes.STRING, nil, nil, nil, "The Complex Status message is used to inform the subscribers of changes in symbol status of a complex symbol.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.complex_symbol_definition_message = ProtoField.new("Complex Symbol Definition Message", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.complexsymboldefinitionmessage", ftypes.STRING, nil, nil, nil, "The Complex Symbol Definition message provides a description of the legs in a Complex symbol, and specifies its Complex symbol ID, which is unique for its stream. If the same symbol ID appears in a different stream, it represents a different Complex symbol.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.complex_trade_message = ProtoField.new("Complex Trade Message", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.complextrademessage", ftypes.STRING, nil, nil, nil, "The Complex Trade message is used to publish all complex Last Sales.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.refresh_complex_quote_message = ProtoField.new("Refresh Complex Quote Message", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.refreshcomplexquotemessage", ftypes.STRING, nil, nil, nil, "The Refresh Complex Quote message is sent in the event no quote messages are published for the symbol for 2 consecutive minutes.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.refresh_complex_trade_message = ProtoField.new("Refresh Complex Trade Message", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.refreshcomplextrademessage", ftypes.STRING, nil, nil, nil, "The Refresh Complex Trade message is sent in the event no Complex Trade messages are published for the symbol for 2 consecutive minutes.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.sequence_number_reset_message = ProtoField.new("Sequence Number Reset Message", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.sequencenumberresetmessage", ftypes.STRING, nil, nil, nil, "This message is sent to reset the Message Sequence Number at start of day, or in response to failures.")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.stream_id_message = ProtoField.new("Stream Id Message", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.streamidmessage", ftypes.STRING, nil, nil, nil, "In all multicast channels, a Stream ID Message is sent immediately after each packet header to uniquely identify the source or Stream ID of the data in the packet.")

-- Nyse ArcaOptions ComplexFeed Xdp 1.3.a Generated Fields
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.leg_definition_index = ProtoField.new("Leg Definition Index", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.legdefinitionindex", ftypes.UINT16)
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.message_index = ProtoField.new("Message Index", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.messageindex", ftypes.UINT16)
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.timestamp = ProtoField.new("Timestamp", "nyse.arcaoptions.complexfeed.xdp.v1.3.a.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.experts.undecoded = ProtoExpert.new("nyse.arcaoptions.complexfeed.xdp.v1.3.a.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.experts.trailing_bytes = ProtoExpert.new("nyse.arcaoptions.complexfeed.xdp.v1.3.a.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.experts.message_size_too_small = ProtoExpert.new("nyse.arcaoptions.complexfeed.xdp.v1.3.a.messagesizetoosmall", "Message Size too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.experts.uncounted = ProtoExpert.new("nyse.arcaoptions.complexfeed.xdp.v1.3.a.uncounted", "Bytes remain past the entries the count states", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Nyse ArcaOptions ComplexFeed Xdp 1.3.a Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nyse ArcaOptions ComplexFeed Xdp 1.3.a Element Dissection Options
show.application_messages = true
show.repeating_groups = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Nyse ArcaOptions ComplexFeed Xdp 1.3.a Show Options
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.show_application_messages then
    show.application_messages = omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.show_application_messages
  end
  if show.headers ~= omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.show_headers then
    show.headers = omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.show_headers
  end
  if show.padding ~= omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.show_padding then
    show.padding = omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.show_padding
  end
  if show.repeating_groups ~= omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.show_repeating_groups then
    show.repeating_groups = omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.show_repeating_groups
  end
  if show.structs ~= omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.show_structs then
    show.structs = omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.show_structs
  end
  if show.indexes ~= omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.show_indexes then
    show.indexes = omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.show_indexes
  end
  if nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp_format ~= omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.timestamp_format then
    nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp_format = omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.prefs.timestamp_format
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
nyse_arcaoptions_complexfeed_xdp_v1_3_a.conversation = {}
nyse_arcaoptions_complexfeed_xdp_v1_3_a.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
nyse_arcaoptions_complexfeed_xdp_v1_3_a.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nyse_arcaoptions_complexfeed_xdp_v1_3_a.conversation.data = function(packet)
  local key = nyse_arcaoptions_complexfeed_xdp_v1_3_a.conversation.key(packet)
  local data = nyse_arcaoptions_complexfeed_xdp_v1_3_a.conversation.flows[key]
  if data == nil then
    data = { source_time = { last = nil, frames = {} } }
    nyse_arcaoptions_complexfeed_xdp_v1_3_a.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nyse_arcaoptions_complexfeed_xdp_v1_3_a.conversation.current = nil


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
-- Nyse ArcaOptions ComplexFeed Xdp 1.3.a Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Ask Customer Volume: Total quantity of ‘Customer’ orders available at the above Ask price.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_customer_volume = {}

-- Size: Ask Customer Volume
nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_customer_volume.size = 2

-- Parse: Ask Customer Volume
nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_customer_volume.parse = TvbRange.le_uint

-- Display: Ask Customer Volume
nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_customer_volume.display = function(value)
  return "Ask Customer Volume: "..value
end

-- Dissect: Ask Customer Volume
nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_customer_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_customer_volume.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_customer_volume.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_customer_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.ask_customer_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Price: Best Ask price*. Should be used with the Price Scale Code from the Underlying Index
-- Mapping message.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_price = {}

-- Size: Ask Price
nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_price.size = 4

-- Parse: Ask Price
nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_price.parse = TvbRange.le_int

-- Display: Ask Price
nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_price.display = function(value)
  return "Ask Price: "..value
end

-- Dissect: Ask Price
nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_price.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_price.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.ask_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Volume: Total quantity available at the above Ask price.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_volume = {}

-- Size: Ask Volume
nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_volume.size = 2

-- Parse: Ask Volume
nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_volume.parse = TvbRange.le_uint

-- Display: Ask Volume
nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_volume.display = function(value)
  return "Ask Volume: "..value
end

-- Dissect: Ask Volume
nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_volume.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_volume.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.ask_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Customer Volume: Total quantity of ‘Customer’ orders available at the above Bid price.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_customer_volume = {}

-- Size: Bid Customer Volume
nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_customer_volume.size = 2

-- Parse: Bid Customer Volume
nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_customer_volume.parse = TvbRange.le_uint

-- Display: Bid Customer Volume
nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_customer_volume.display = function(value)
  return "Bid Customer Volume: "..value
end

-- Dissect: Bid Customer Volume
nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_customer_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_customer_volume.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_customer_volume.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_customer_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.bid_customer_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price: Best Bid price*. Should be used with the Price Scale Code from the Underlying Index
-- Mapping message.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_price = {}

-- Size: Bid Price
nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_price.size = 4

-- Parse: Bid Price
nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_price.parse = TvbRange.le_int

-- Display: Bid Price
nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Dissect: Bid Price
nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_price.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_price.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Volume: Total quantity available at the above Bid price.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_volume = {}

-- Size: Bid Volume
nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_volume.size = 2

-- Parse: Bid Volume
nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_volume.parse = TvbRange.le_uint

-- Display: Bid Volume
nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_volume.display = function(value)
  return "Bid Volume: "..value
end

-- Dissect: Bid Volume
nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_volume.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_volume.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.bid_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Channel Id: Multicast channel ID of the symbols being provided.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.channel_id = {}

-- Size: Channel Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.channel_id.size = 1

-- Parse: Channel Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.channel_id.parse = TvbRange.uint

-- Display: Channel Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.channel_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.channel_id.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.channel_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Complex Index: The unique ID of the symbol in the Complex Index msg

nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index = {}

-- Size: Complex Index
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.size = 4

-- Parse: Complex Index
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.parse = TvbRange.le_uint

-- Display: Complex Index
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.display = function(value)
  return "Complex Index: "..value
end

-- Dissect: Complex Index
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.complex_index, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Complex Symbol: Complex Symbol. This is an alpha numeric symbol which can be used for a unique
-- strategy until one of the legs expire.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_symbol = {}

-- Size: Complex Symbol
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_symbol.size = 21

-- Display: Complex Symbol
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Complex Symbol: No Value"
  end

  return "Complex Symbol: "..value
end

-- Dissect: Complex Symbol
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_symbol.size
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

  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.complex_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Delivery Flag: A flag that indicates whether this is an original, retransmitted, or ‘replayed’
-- message.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.delivery_flag = {}

-- Size: Delivery Flag
nyse_arcaoptions_complexfeed_xdp_v1_3_a.delivery_flag.size = 1

-- Parse: Delivery Flag
nyse_arcaoptions_complexfeed_xdp_v1_3_a.delivery_flag.parse = TvbRange.uint

-- Display: Delivery Flag
nyse_arcaoptions_complexfeed_xdp_v1_3_a.delivery_flag.labels = {
  [1] = "Delivery Flag: Heartbeat (1)",
  [2] = "Delivery Flag: Contains Original And Refresh Msgs (2)",
  [3] = "Delivery Flag: Contains Only Refresh Messages (3)",
  [10] = "Delivery Flag: XDP Failover (10)",
  [11] = "Delivery Flag: Contains Only Original Messages (11)",
  [12] = "Delivery Flag: Sequence Number Reset Message (12)",
}

nyse_arcaoptions_complexfeed_xdp_v1_3_a.delivery_flag.display = function(value)
  return nyse_arcaoptions_complexfeed_xdp_v1_3_a.delivery_flag.labels[value] or "Delivery Flag: Unknown("..value..")"
end

-- Dissect: Delivery Flag
nyse_arcaoptions_complexfeed_xdp_v1_3_a.delivery_flag.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.delivery_flag.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.delivery_flag.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.delivery_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.delivery_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Halt Condition: Not applicable

nyse_arcaoptions_complexfeed_xdp_v1_3_a.halt_condition = {}

-- Size: Halt Condition
nyse_arcaoptions_complexfeed_xdp_v1_3_a.halt_condition.size = 1

-- Display: Halt Condition
nyse_arcaoptions_complexfeed_xdp_v1_3_a.halt_condition.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Halt Condition: No Value"
  end

  return "Halt Condition: "..value
end

-- Dissect: Halt Condition
nyse_arcaoptions_complexfeed_xdp_v1_3_a.halt_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.halt_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.halt_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.halt_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio Qty: Leg ratio

nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_ratio_qty = {}

-- Size: Leg Ratio Qty
nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_ratio_qty.size = 2

-- Parse: Leg Ratio Qty
nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_ratio_qty.parse = TvbRange.le_uint

-- Display: Leg Ratio Qty
nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_ratio_qty.display = function(value)
  return "Leg Ratio Qty: "..value
end

-- Dissect: Leg Ratio Qty
nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_ratio_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_ratio_qty.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_ratio_qty.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_ratio_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.leg_ratio_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Security Type

nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_security_type = {}

-- Size: Leg Security Type
nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_security_type.size = 1

-- Display: Leg Security Type
nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_security_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Leg Security Type: No Value"
  end

  if value == "O" then
    return "Leg Security Type: Options Series Leg (O)"
  end
  if value == "E" then
    return "Leg Security Type: Equity Stock Leg (E)"
  end

  return "Leg Security Type: Unknown("..value..")"
end

-- Dissect: Leg Security Type
nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_security_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_security_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.leg_security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Id: Identifies originating market

nyse_arcaoptions_complexfeed_xdp_v1_3_a.market_id = {}

-- Size: Market Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.market_id.size = 2

-- Parse: Market Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.market_id.parse = TvbRange.le_uint

-- Display: Market Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.market_id.labels = {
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

nyse_arcaoptions_complexfeed_xdp_v1_3_a.market_id.display = function(value)
  return nyse_arcaoptions_complexfeed_xdp_v1_3_a.market_id.labels[value] or "Market Id: Unknown("..value..")"
end

-- Dissect: Market Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.market_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.market_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.market_id.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.market_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.market_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: The number of messages in this packet

nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_count = {}

-- Size: Message Count
nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_count.size = 1

-- Parse: Message Count
nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_count.parse = TvbRange.uint

-- Display: Message Count
nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_count.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_count.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Size: Size of the message body in bytes including this field.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_size = {}

-- Size: Message Size
nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_size.size = 2

-- Parse: Message Size
nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_size.parse = TvbRange.le_uint

-- Display: Message Size
nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_size.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_size.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.message_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: The type of this message

nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_type = {}

-- Size: Message Type
nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_type.size = 2

-- Parse: Message Type
nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_type.parse = TvbRange.le_uint

-- Display: Message Type
nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_type.labels = {
  [423] = "Message Type: Complex Quote Message (423)",
  [425] = "Message Type: Complex Trade Message (425)",
  [429] = "Message Type: Complex Crossing Rfq Message (429)",
  [472] = "Message Type: Complex Cube Rfq Message (472)",
  [433] = "Message Type: Complex Status Message (433)",
  [511] = "Message Type: Refresh Complex Quote Message (511)",
  [513] = "Message Type: Refresh Complex Trade Message (513)",
  [439] = "Message Type: Complex Symbol Definition Message (439)",
  [455] = "Message Type: Stream Id Message (455)",
  [1] = "Message Type: Sequence Number Reset Message (1)",
}

nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_type.display = function(value)
  return nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_type.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_type.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: The nanosecond offset from the Send Time

nyse_arcaoptions_complexfeed_xdp_v1_3_a.nanoseconds = {}

-- Size: Nanoseconds
nyse_arcaoptions_complexfeed_xdp_v1_3_a.nanoseconds.size = 4

-- Parse: Nanoseconds
nyse_arcaoptions_complexfeed_xdp_v1_3_a.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
nyse_arcaoptions_complexfeed_xdp_v1_3_a.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
nyse_arcaoptions_complexfeed_xdp_v1_3_a.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.nanoseconds.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.nanoseconds.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Of Legs: Number of legs in complex symbol: 1 – 5

nyse_arcaoptions_complexfeed_xdp_v1_3_a.no_of_legs = {}

-- Size: No Of Legs
nyse_arcaoptions_complexfeed_xdp_v1_3_a.no_of_legs.size = 2

-- Parse: No Of Legs
nyse_arcaoptions_complexfeed_xdp_v1_3_a.no_of_legs.parse = TvbRange.le_uint

-- Display: No Of Legs
nyse_arcaoptions_complexfeed_xdp_v1_3_a.no_of_legs.display = function(value)
  return "No Of Legs: "..value
end

-- Dissect: No Of Legs
nyse_arcaoptions_complexfeed_xdp_v1_3_a.no_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.no_of_legs.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.no_of_legs.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.no_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.no_of_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Size: The size of the packet in bytes, including this 16 byte packet header

nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet_size = {}

-- Size: Packet Size
nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet_size.size = 2

-- Parse: Packet Size
nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet_size.parse = TvbRange.le_uint

-- Display: Packet Size
nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet_size.display = function(value)
  return "Packet Size: "..value
end

-- Dissect: Packet Size
nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet_size.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet_size.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.packet_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: The net amount of money made by the Seller* (the price of the Sell legs minus the price of
-- the Buy legs).

nyse_arcaoptions_complexfeed_xdp_v1_3_a.price = {}

-- Size: Price
nyse_arcaoptions_complexfeed_xdp_v1_3_a.price.size = 4

-- Parse: Price
nyse_arcaoptions_complexfeed_xdp_v1_3_a.price.parse = TvbRange.le_int

-- Display: Price
nyse_arcaoptions_complexfeed_xdp_v1_3_a.price.display = function(value)
  return "Price: "..value
end

-- Dissect: Price
nyse_arcaoptions_complexfeed_xdp_v1_3_a.price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.price.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.price.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Id: The unique ID for this NYSE feed listed in the feed’s client specification.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.product_id = {}

-- Size: Product Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.product_id.size = 1

-- Parse: Product Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.product_id.parse = TvbRange.uint

-- Display: Product Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.product_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.product_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.product_id.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.product_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Condition: QuoteCondition value

nyse_arcaoptions_complexfeed_xdp_v1_3_a.quote_condition = {}

-- Size: Quote Condition
nyse_arcaoptions_complexfeed_xdp_v1_3_a.quote_condition.size = 1

-- Display: Quote Condition
nyse_arcaoptions_complexfeed_xdp_v1_3_a.quote_condition.display = function(value)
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

  return "Quote Condition: Unknown("..value..")"
end

-- Dissect: Quote Condition
nyse_arcaoptions_complexfeed_xdp_v1_3_a.quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.quote_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Filler

nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1 = {}

-- Size: Reserved 1
nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.size = 1

-- Parse: Reserved 1
nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.parse(range):tohex(false, " ")
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 2: Filler

nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2 = {}

-- Size: Reserved 2
nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.size = 2

-- Parse: Reserved 2
nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.parse(range):tohex(false, " ")
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: The time when this packet was published to the multicast channel, in seconds since Jan
-- 1, 1970 00:00:00 UTC.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.seconds = {}

-- Size: Seconds
nyse_arcaoptions_complexfeed_xdp_v1_3_a.seconds.size = 4

-- Parse: Seconds
nyse_arcaoptions_complexfeed_xdp_v1_3_a.seconds.parse = TvbRange.le_uint

-- Dissect: Seconds
nyse_arcaoptions_complexfeed_xdp_v1_3_a.seconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.seconds.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.seconds
  if nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp_format == 3 then field = omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Security Status: SecurityStatus value

nyse_arcaoptions_complexfeed_xdp_v1_3_a.security_status = {}

-- Size: Security Status
nyse_arcaoptions_complexfeed_xdp_v1_3_a.security_status.size = 1

-- Display: Security Status
nyse_arcaoptions_complexfeed_xdp_v1_3_a.security_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Status: No Value"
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
  if value == "Q" then
    return "Security Status: End Of Rfq Auction (Q)"
  end

  return "Security Status: Unknown("..value..")"
end

-- Dissect: Security Status
nyse_arcaoptions_complexfeed_xdp_v1_3_a.security_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.security_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.security_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: The message sequence number of the first message in this packet

nyse_arcaoptions_complexfeed_xdp_v1_3_a.sequence_number = {}

-- Size: Sequence Number
nyse_arcaoptions_complexfeed_xdp_v1_3_a.sequence_number.size = 4

-- Parse: Sequence Number
nyse_arcaoptions_complexfeed_xdp_v1_3_a.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
nyse_arcaoptions_complexfeed_xdp_v1_3_a.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nyse_arcaoptions_complexfeed_xdp_v1_3_a.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.sequence_number.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.sequence_number.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Side of the RFQ

nyse_arcaoptions_complexfeed_xdp_v1_3_a.side = {}

-- Size: Side
nyse_arcaoptions_complexfeed_xdp_v1_3_a.side.size = 1

-- Display: Side
nyse_arcaoptions_complexfeed_xdp_v1_3_a.side.display = function(value)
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
nyse_arcaoptions_complexfeed_xdp_v1_3_a.side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source Ns: The nanosecond offset from the SourceTime.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_ns = {}

-- Size: Source Ns
nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_ns.size = 4

-- Parse: Source Ns
nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_ns.parse = TvbRange.le_uint

-- Display: Source Ns
nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_ns.display = function(value)
  return "Source Ns: "..value
end

-- Dissect: Source Ns
nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_ns.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_ns.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_ns.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_ns.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.source_ns, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source Time: The time when this msg was generated in the order book, in seconds since Jan 1, 1970
-- 00:00:00 UTC.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time = {}

-- Size: Source Time
nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.size = 4

-- Parse: Source Time
nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.parse = TvbRange.le_uint

-- Store: Source Time
nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.current = nil

-- Generated: Source Time
nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.source_time
  if nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp_format == 3 then field = omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.source_time_utc end
  local source_time = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(source_time)
end

-- Dissect: Source Time
nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.source_time
  if nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp_format == 3 then field = omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.source_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Source Time Ns: The nanosecond offset from the SourceTime.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time_ns = {}

-- Size: Source Time Ns
nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time_ns.size = 4

-- Parse: Source Time Ns
nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time_ns.parse = TvbRange.le_uint

-- Display: Source Time Ns
nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time_ns.display = function(value)
  return "Source Time Ns: "..value
end

-- Dissect: Source Time Ns
nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time_ns.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time_ns.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time_ns.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time_ns.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.source_time_ns, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stream Id: Identifies Stream on which this symbol will be updated

nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id = {}

-- Size: Stream Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id.size = 2

-- Parse: Stream Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id.parse = TvbRange.le_uint

-- Display: Stream Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id.display = function(value)
  return "Stream Id: "..value
end

-- Dissect: Stream Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.stream_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Index: Series index if Security type is Option. Underlying index if Security type is
-- Equity

nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_index = {}

-- Size: Symbol Index
nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_index.size = 4

-- Parse: Symbol Index
nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_index.parse = TvbRange.le_uint

-- Display: Symbol Index
nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_index.display = function(value)
  return "Symbol Index: "..value
end

-- Dissect: Symbol Index
nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_index.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_index.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_index.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.symbol_index, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Seq Num: Sequence number of messages for the complex symbol.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num = {}

-- Size: Symbol Seq Num
nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.size = 4

-- Parse: Symbol Seq Num
nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.parse = TvbRange.le_uint

-- Display: Symbol Seq Num
nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.display = function(value)
  return "Symbol Seq Num: "..value
end

-- Dissect: Symbol Seq Num
nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.symbol_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Id: Identifies Trading unit (TU)

nyse_arcaoptions_complexfeed_xdp_v1_3_a.system_id = {}

-- Size: System Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.system_id.size = 1

-- Parse: System Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.system_id.parse = TvbRange.uint

-- Display: System Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.system_id.display = function(value)
  return "System Id: "..value
end

-- Dissect: System Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.system_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.system_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.system_id.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.system_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.system_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Cond 1: TradeCond1 value

nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_cond_1 = {}

-- Size: Trade Cond 1
nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_cond_1.size = 1

-- Display: Trade Cond 1
nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_cond_1.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Cond 1: No Value"
  end

  if value == " " then
    return "Trade Cond 1: Regular Trade (<whitespace>)"
  end
  if value == "I" then
    return "Trade Cond 1: Late Report (I)"
  end
  if value == "R" then
    return "Trade Cond 1: Floor Trade (R)"
  end
  if value == "S" then
    return "Trade Cond 1: ISO Sweep Trade (S)"
  end

  return "Trade Cond 1: Unknown("..value..")"
end

-- Dissect: Trade Cond 1
nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_cond_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_cond_1.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_cond_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.trade_cond_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Cond 2: (blank) n/a for complex symbols

nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_cond_2 = {}

-- Size: Trade Cond 2
nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_cond_2.size = 1

-- Display: Trade Cond 2
nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_cond_2.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Cond 2: No Value"
  end

  return "Trade Cond 2: "..value
end

-- Dissect: Trade Cond 2
nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_cond_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_cond_2.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_cond_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.trade_cond_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: n/a for complex symbols

nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_id = {}

-- Size: Trade Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_id.size = 4

-- Parse: Trade Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_id.parse = TvbRange.le_uint

-- Display: Trade Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_id.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume 2: Total quantity

nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_2 = {}

-- Size: Volume 2
nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_2.size = 2

-- Parse: Volume 2
nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_2.parse = TvbRange.le_uint

-- Display: Volume 2
nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_2.display = function(value)
  return "Volume 2: "..value
end

-- Dissect: Volume 2
nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_2.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_2.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.volume_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume 4: Volume of the trade in actual number of contracts

nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_4 = {}

-- Size: Volume 4
nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_4.size = 4

-- Parse: Volume 4
nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_4.parse = TvbRange.le_uint

-- Display: Volume 4
nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_4.display = function(value)
  return "Volume 4: "..value
end

-- Dissect: Volume 4
nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_4.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_4.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_4.parse(range)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.volume_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp = {}

-- Translate: Timestamp
nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp.translate = function(source_time_ns, stored_source_time)
  return UInt64.new(stored_source_time) * 1000000000 + source_time_ns
end

-- Display: Timestamp
nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp.display = function(source_time_ns, stored_source_time)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_source_time + math.floor(source_time_ns / 1000000000)
  local fraction = source_time_ns % 1000000000

  local format = nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp.composite = function(buffer, offset, stored_source_time, packet, parent)
  local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time_ns.size
  local range = buffer(offset, length)
  local source_time_ns = range:le_uint()
  local value = nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp.translate(source_time_ns, stored_source_time)
  local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp.display(source_time_ns, stored_source_time, packet)
  parent = tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.timestamp, range, value, display)

  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.generated(stored_source_time, range, packet, parent)

  display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time_ns.display(source_time_ns)
  tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.source_time_ns, range, source_time_ns, display)

  return offset + length, value
end

-- Dissect: Timestamp
nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp.dissect = function(buffer, offset, packet, parent)
  if nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp_format ~= 0 then
    local stored_source_time = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.current

    if stored_source_time ~= nil then
      return nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp.composite(buffer, offset, stored_source_time, packet, parent)
    end
  end

  return nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time_ns.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Nyse ArcaOptions ComplexFeed Xdp 1.3.a
-----------------------------------------------------------------------

-- ***********************************************************************
-- Sequence Number Reset Message: This message is sent to reset the Message Sequence Number at start
-- of day, or in response to failures.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.sequence_number_reset_message = {}

-- Size: Sequence Number Reset Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.sequence_number_reset_message.size =
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.product_id.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.channel_id.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.size

-- Display: Sequence Number Reset Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.sequence_number_reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Number Reset Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.sequence_number_reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_arcaoptions_complexfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_arcaoptions_complexfeed_xdp_v1_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_arcaoptions_complexfeed_xdp_v1_3_a.channel_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Sequence Number Reset Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.sequence_number_reset_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.sequence_number_reset_message, buffer(offset, 0))
    local index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.sequence_number_reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.sequence_number_reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_complexfeed_xdp_v1_3_a.sequence_number_reset_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stream Id Message: In all multicast channels, a Stream ID Message is sent immediately after each
-- packet header to uniquely identify the source or Stream ID of the data in the packet.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id_message = {}

-- Size: Stream Id Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id_message.size =
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.size

-- Display: Stream Id Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stream Id Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stream Id: Binary
  index, stream_id = nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Stream Id Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.stream_id_message, buffer(offset, 0))
    local index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Definition

nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_definition = {}

-- Size: Leg Definition
nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_definition.size =
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_index.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_ratio_qty.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.side.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_security_type.size

-- Display: Leg Definition
nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_definition.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Leg Definition
nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_definition.fields = function(buffer, offset, packet, parent, leg_definition_index)
  local index = offset

  -- Implicit Leg Definition Index
  if leg_definition_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.leg_definition_index, leg_definition_index)
    tree.set_generated(iteration)
  end

  -- Symbol Index: Binary
  index, symbol_index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_index.dissect(buffer, index, packet, parent)

  -- Leg Ratio Qty: Binary
  index, leg_ratio_qty = nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_ratio_qty.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_arcaoptions_complexfeed_xdp_v1_3_a.side.dissect(buffer, index, packet, parent)

  -- Leg Security Type: ASCII
  index, leg_security_type = nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_security_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Leg Definition
nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_definition.dissect = function(buffer, offset, packet, parent, leg_definition_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.leg_definition, buffer(offset, 0))
    local index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_definition.fields(buffer, offset, packet, parent, leg_definition_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_definition.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_definition.fields(buffer, offset, packet, parent, leg_definition_index)
  end
end

-- ***********************************************************************
-- Complex Symbol Definition Message: The Complex Symbol Definition message provides a description
-- of the legs in a Complex symbol, and specifies its Complex symbol ID, which is unique for its
-- stream. If the same symbol ID appears in a different stream, it represents a different Complex
-- symbol.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_symbol_definition_message = {}

-- Calculate size of: Complex Symbol Definition Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_symbol_definition_message.size = function(buffer, offset)
  local index = 0

  index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.size

  index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_symbol.size

  index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.channel_id.size

  index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.market_id.size

  index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.system_id.size

  index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.size

  index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id.size

  index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.no_of_legs.size

  index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.size

  -- Calculate field size from count
  local leg_definition_count = buffer(offset + index - 4, 2):le_uint()
  index = index + leg_definition_count * 8

  return index
end

-- Display: Complex Symbol Definition Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_symbol_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Symbol Definition Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_symbol_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Complex Index: Binary
  index, complex_index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.dissect(buffer, index, packet, parent)

  -- Complex Symbol: ASCII
  index, complex_symbol = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_symbol.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_arcaoptions_complexfeed_xdp_v1_3_a.channel_id.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_arcaoptions_complexfeed_xdp_v1_3_a.market_id.dissect(buffer, index, packet, parent)

  -- System Id: Binary
  index, system_id = nyse_arcaoptions_complexfeed_xdp_v1_3_a.system_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: reserved
  if show.padding then
    index, reserved_1 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.size
  end

  -- Stream Id: Binary
  index, stream_id = nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id.dissect(buffer, index, packet, parent)

  -- No Of Legs: Binary
  index, no_of_legs = nyse_arcaoptions_complexfeed_xdp_v1_3_a.no_of_legs.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.size
  end

  -- Repeating: Leg Definition
  for leg_definition_index = 1, no_of_legs do
    index, leg_definition = nyse_arcaoptions_complexfeed_xdp_v1_3_a.leg_definition.dissect(buffer, index, packet, parent, leg_definition_index)
  end

  return index
end

-- Dissect: Complex Symbol Definition Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_symbol_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.complex_symbol_definition_message, buffer(offset, 0))
    local index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_symbol_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_symbol_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_symbol_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Refresh Complex Trade Message: The Refresh Complex Trade message is sent in the event no Complex
-- Trade messages are published for the symbol for 2 consecutive minutes.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.refresh_complex_trade_message = {}

-- Size: Refresh Complex Trade Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.refresh_complex_trade_message.size =
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_id.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.price.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_4.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_cond_1.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_cond_2.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.size

-- Display: Refresh Complex Trade Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.refresh_complex_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Complex Trade Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.refresh_complex_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_arcaoptions_complexfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Complex Index: Binary
  index, complex_index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.dissect(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Signed Binary
  index, price = nyse_arcaoptions_complexfeed_xdp_v1_3_a.price.dissect(buffer, index, packet, parent)

  -- Volume 4: Binary
  index, volume_4 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_4.dissect(buffer, index, packet, parent)

  -- Trade Cond 1: ASCII
  index, trade_cond_1 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_cond_1.dissect(buffer, index, packet, parent)

  -- Trade Cond 2: ASCII
  index, trade_cond_2 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_cond_2.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Refresh Complex Trade Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.refresh_complex_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.refresh_complex_trade_message, buffer(offset, 0))
    local index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.refresh_complex_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.refresh_complex_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_complexfeed_xdp_v1_3_a.refresh_complex_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Refresh Complex Quote Message: The Refresh Complex Quote message is sent in the event no quote
-- messages are published for the symbol for 2 consecutive minutes.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.refresh_complex_quote_message = {}

-- Size: Refresh Complex Quote Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.refresh_complex_quote_message.size =
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_price.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_price.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_volume.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_volume.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_customer_volume.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_customer_volume.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.quote_condition.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.size

-- Display: Refresh Complex Quote Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.refresh_complex_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Complex Quote Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.refresh_complex_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_arcaoptions_complexfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Complex Index: Binary
  index, complex_index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.dissect(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Ask Price: Signed Binary
  index, ask_price = nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_price.dissect(buffer, index, packet, parent)

  -- Bid Price: Signed Binary
  index, bid_price = nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_price.dissect(buffer, index, packet, parent)

  -- Ask Volume: Binary
  index, ask_volume = nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_volume.dissect(buffer, index, packet, parent)

  -- Bid Volume: Binary
  index, bid_volume = nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_volume.dissect(buffer, index, packet, parent)

  -- Ask Customer Volume: Binary
  index, ask_customer_volume = nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_customer_volume.dissect(buffer, index, packet, parent)

  -- Bid Customer Volume: Binary
  index, bid_customer_volume = nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_customer_volume.dissect(buffer, index, packet, parent)

  -- Quote Condition: ASCII
  index, quote_condition = nyse_arcaoptions_complexfeed_xdp_v1_3_a.quote_condition.dissect(buffer, index, packet, parent)

  -- Reserved 1: reserved
  if show.padding then
    index, reserved_1 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.size
  end

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Refresh Complex Quote Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.refresh_complex_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.refresh_complex_quote_message, buffer(offset, 0))
    local index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.refresh_complex_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.refresh_complex_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_complexfeed_xdp_v1_3_a.refresh_complex_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Status Message: The Complex Status message is used to inform the subscribers of changes
-- in symbol status of a complex symbol.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_status_message = {}

-- Size: Complex Status Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_status_message.size =
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.security_status.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.halt_condition.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.size

-- Display: Complex Status Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Status Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_arcaoptions_complexfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Complex Index: Binary
  index, complex_index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.dissect(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Security Status: ASCII
  index, security_status = nyse_arcaoptions_complexfeed_xdp_v1_3_a.security_status.dissect(buffer, index, packet, parent)

  -- Halt Condition: ASCII
  index, halt_condition = nyse_arcaoptions_complexfeed_xdp_v1_3_a.halt_condition.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Complex Status Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.complex_status_message, buffer(offset, 0))
    local index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Cube Rfq Message

nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_cube_rfq_message = {}

-- Size: Complex Cube Rfq Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_cube_rfq_message.size =
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_ns.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.side.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_2.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.price.size

-- Display: Complex Cube Rfq Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_cube_rfq_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Cube Rfq Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_cube_rfq_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_arcaoptions_complexfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Ns: Binary
  index, source_ns = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_ns.dissect(buffer, index, packet, parent)

  -- Complex Index: Binary
  index, complex_index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.dissect(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_arcaoptions_complexfeed_xdp_v1_3_a.side.dissect(buffer, index, packet, parent)

  -- Reserved 1: reserved
  if show.padding then
    index, reserved_1 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.size
  end

  -- Volume 2: Binary
  index, volume_2 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_2.dissect(buffer, index, packet, parent)

  -- Price: Signed Binary
  index, price = nyse_arcaoptions_complexfeed_xdp_v1_3_a.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Cube Rfq Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_cube_rfq_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.complex_cube_rfq_message, buffer(offset, 0))
    local index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_cube_rfq_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_cube_rfq_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_cube_rfq_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Crossing Rfq Message: The Complex Crossing RFQ (Request for Quote) message is sent out in
-- the event of a COA auction on a complex order.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_crossing_rfq_message = {}

-- Size: Complex Crossing Rfq Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_crossing_rfq_message.size =
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_ns.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.side.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_2.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.price.size

-- Display: Complex Crossing Rfq Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_crossing_rfq_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Crossing Rfq Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_crossing_rfq_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_arcaoptions_complexfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Ns: Binary
  index, source_ns = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_ns.dissect(buffer, index, packet, parent)

  -- Complex Index: Binary
  index, complex_index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.dissect(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_arcaoptions_complexfeed_xdp_v1_3_a.side.dissect(buffer, index, packet, parent)

  -- Reserved 1: reserved
  if show.padding then
    index, reserved_1 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.size
  end

  -- Volume 2: Binary
  index, volume_2 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_2.dissect(buffer, index, packet, parent)

  -- Price: Signed Binary
  index, price = nyse_arcaoptions_complexfeed_xdp_v1_3_a.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Crossing Rfq Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_crossing_rfq_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.complex_crossing_rfq_message, buffer(offset, 0))
    local index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_crossing_rfq_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_crossing_rfq_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_crossing_rfq_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Trade Message: The Complex Trade message is used to publish all complex Last Sales.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_trade_message = {}

-- Size: Complex Trade Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_trade_message.size =
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_id.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.price.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_4.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_cond_1.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_cond_2.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.size

-- Display: Complex Trade Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Trade Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_arcaoptions_complexfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Complex Index: Binary
  index, complex_index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.dissect(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Signed Binary
  index, price = nyse_arcaoptions_complexfeed_xdp_v1_3_a.price.dissect(buffer, index, packet, parent)

  -- Volume 4: Binary
  index, volume_4 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.volume_4.dissect(buffer, index, packet, parent)

  -- Trade Cond 1: ASCII
  index, trade_cond_1 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_cond_1.dissect(buffer, index, packet, parent)

  -- Trade Cond 2: ASCII
  index, trade_cond_2 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.trade_cond_2.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Complex Trade Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.complex_trade_message, buffer(offset, 0))
    local index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Quote Message: The Complex Quote message is a two-sided message providing best bid and
-- offer limits of orders on complex symbols with aggregated volumes at each limit.

nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_quote_message = {}

-- Size: Complex Quote Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_quote_message.size =
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_price.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_price.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_volume.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_volume.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_customer_volume.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_customer_volume.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.quote_condition.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.size

-- Display: Complex Quote Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Quote Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_arcaoptions_complexfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Complex Index: Binary
  index, complex_index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_index.dissect(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_arcaoptions_complexfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Ask Price: Signed Binary
  index, ask_price = nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_price.dissect(buffer, index, packet, parent)

  -- Bid Price: Signed Binary
  index, bid_price = nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_price.dissect(buffer, index, packet, parent)

  -- Ask Volume: Binary
  index, ask_volume = nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_volume.dissect(buffer, index, packet, parent)

  -- Bid Volume: Binary
  index, bid_volume = nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_volume.dissect(buffer, index, packet, parent)

  -- Ask Customer Volume: Binary
  index, ask_customer_volume = nyse_arcaoptions_complexfeed_xdp_v1_3_a.ask_customer_volume.dissect(buffer, index, packet, parent)

  -- Bid Customer Volume: Binary
  index, bid_customer_volume = nyse_arcaoptions_complexfeed_xdp_v1_3_a.bid_customer_volume.dissect(buffer, index, packet, parent)

  -- Quote Condition: ASCII
  index, quote_condition = nyse_arcaoptions_complexfeed_xdp_v1_3_a.quote_condition.dissect(buffer, index, packet, parent)

  -- Reserved 1: reserved
  if show.padding then
    index, reserved_1 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_1.size
  end

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_complexfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Complex Quote Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.complex_quote_message, buffer(offset, 0))
    local index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nyse_arcaoptions_complexfeed_xdp_v1_3_a.payload = {}

-- Dispatch: Payload
nyse_arcaoptions_complexfeed_xdp_v1_3_a.payload.dispatch = {
  [423] = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_quote_message.dissect,
  [425] = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_trade_message.dissect,
  [429] = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_crossing_rfq_message.dissect,
  [472] = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_cube_rfq_message.dissect,
  [433] = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_status_message.dissect,
  [511] = nyse_arcaoptions_complexfeed_xdp_v1_3_a.refresh_complex_quote_message.dissect,
  [513] = nyse_arcaoptions_complexfeed_xdp_v1_3_a.refresh_complex_trade_message.dissect,
  [439] = nyse_arcaoptions_complexfeed_xdp_v1_3_a.complex_symbol_definition_message.dissect,
  [455] = nyse_arcaoptions_complexfeed_xdp_v1_3_a.stream_id_message.dissect,
  [1] = nyse_arcaoptions_complexfeed_xdp_v1_3_a.sequence_number_reset_message.dissect,
}

-- Dissect: Payload
nyse_arcaoptions_complexfeed_xdp_v1_3_a.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nyse_arcaoptions_complexfeed_xdp_v1_3_a.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_header = {}

-- Size: Message Header
nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_header.size =
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_size.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_type.size

-- Display: Message Header
nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: 2 Byte Unsigned Fixed Width Integer
  index, message_size = nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_size.dissect(buffer, index, packet, parent)

  -- Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 10 values
  index, message_type = nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.message_header, buffer(offset, 0))
    local index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

nyse_arcaoptions_complexfeed_xdp_v1_3_a.message = {}

-- Display: Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 2, 2):le_uint()

  -- Payload: Runtime Type with 10 branches
  index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nyse_arcaoptions_complexfeed_xdp_v1_3_a.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(nyse_arcaoptions_complexfeed_xdp_v1_3_a.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nyse_arcaoptions_complexfeed_xdp_v1_3_a.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Send Time: The time when this packet was published to the multicast channel

nyse_arcaoptions_complexfeed_xdp_v1_3_a.send_time = {}

-- Size: Send Time
nyse_arcaoptions_complexfeed_xdp_v1_3_a.send_time.size =
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.seconds.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.nanoseconds.size

-- Display: Send Time
nyse_arcaoptions_complexfeed_xdp_v1_3_a.send_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Send Time
nyse_arcaoptions_complexfeed_xdp_v1_3_a.send_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: 4 Byte Unsigned Fixed Width Integer
  index, seconds = nyse_arcaoptions_complexfeed_xdp_v1_3_a.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: 4 Byte Unsigned Fixed Width Integer
  index, nanoseconds = nyse_arcaoptions_complexfeed_xdp_v1_3_a.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local send_time = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, send_time
end

-- Dissect: Send Time
nyse_arcaoptions_complexfeed_xdp_v1_3_a.send_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):le_uint()
    local nanoseconds = buffer(offset + 4, 4):le_uint()
    local length = nyse_arcaoptions_complexfeed_xdp_v1_3_a.send_time.size
    -- The preference picks the field declared in its time base
    local field = omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.send_time_utc
    if nyse_arcaoptions_complexfeed_xdp_v1_3_a.timestamp_format == 2 then field = omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.send_time end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.send_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_complexfeed_xdp_v1_3_a.send_time.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet Header

nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet_header = {}

-- Size: Packet Header
nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet_header.size =
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet_size.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.delivery_flag.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_count.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.sequence_number.size + 
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.send_time.size

-- Display: Packet Header
nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Size: 2 Byte Unsigned Fixed Width Integer
  index, packet_size = nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet_size.dissect(buffer, index, packet, parent)

  -- Delivery Flag: 1 Byte Unsigned Fixed Width Integer Enum with 6 values
  index, delivery_flag = nyse_arcaoptions_complexfeed_xdp_v1_3_a.delivery_flag.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = nyse_arcaoptions_complexfeed_xdp_v1_3_a.message_count.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = nyse_arcaoptions_complexfeed_xdp_v1_3_a.sequence_number.dissect(buffer, index, packet, parent)

  -- Send Time: Struct of 2 fields
  index, send_time = nyse_arcaoptions_complexfeed_xdp_v1_3_a.send_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.fields.packet_header, buffer(offset, 0))
    local index = nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Xdp Udp Packet

nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet = {}

-- Verify required size of Udp packet
nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet.requiredsize = function(buffer)
  return buffer:len() >= nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet_header.size
end

-- Dissect Packet
nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nyse_arcaoptions_complexfeed_xdp_v1_3_a.conversation.data(packet)
  if not packet.visited then
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
  end
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload and message_index < message_count do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.experts.undecoded, "Message Size runs past the end of the payload")
      break
    end

    -- Dependency element: Message Size
    local message_size = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_size < 4 then
      parent:add_proto_expert_info(omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.experts.message_size_too_small, "Message of "..message_size.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = nyse_arcaoptions_complexfeed_xdp_v1_3_a.message.dissect(buffer, index, packet, parent, message_size, message_index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Bytes the count leaves are no entry it states
  if message_index >= message_count and index < end_of_payload then
    parent:add_proto_expert_info(omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.experts.uncounted, "Bytes remain past the "..message_count.." Message the count states")
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.init()
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.source_time.current = nil
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.conversation.current = nil
  nyse_arcaoptions_complexfeed_xdp_v1_3_a.conversation.flows = {}
end

-- Dissector for Nyse ArcaOptions ComplexFeed Xdp 1.3.a
function omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a, buffer(), omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.description, "("..buffer:len().." Bytes)")
  return nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local message_type = buffer(18, 2):le_uint()

  -- Complex Quote Message
  if message_type == 423 then
    return true
  end

  -- Complex Trade Message
  if message_type == 425 then
    return true
  end

  -- Complex Crossing Rfq Message
  if message_type == 429 then
    return true
  end

  -- Complex Cube Rfq Message
  if message_type == 472 then
    return true
  end

  -- Complex Status Message
  if message_type == 433 then
    return true
  end

  -- Refresh Complex Quote Message
  if message_type == 511 then
    return true
  end

  -- Refresh Complex Trade Message
  if message_type == 513 then
    return true
  end

  -- Complex Symbol Definition Message
  if message_type == 439 then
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

-- Dissector Heuristic for Nyse ArcaOptions ComplexFeed Xdp 1.3.a (Udp)
local function omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not nyse_arcaoptions_complexfeed_xdp_v1_3_a.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a
  omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nyse ArcaOptions ComplexFeed Xdp 1.3.a
omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a:register_heuristic("udp", omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a_udp_heuristic)

-- Register Nyse ArcaOptions ComplexFeed Xdp 1.3.a for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nyse_arcaoptions_complexfeed_xdp_v1_3_a)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: New York Stock Exchange
--   Version: 1.3.a
--   Date: Wednesday, February 28, 2018
--   Specification: XDP_Options_Client_Specification_v1.3a.pdf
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
