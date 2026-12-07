-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NasdaqCanada Chixmd AsciiItch 3.4.1.23 Protocol
local omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23 = Proto("Omi.Nasdaq.NasdaqCanada.Chixmd.AsciiItch.v3.4.1.23", "Nasdaq NasdaqCanada Chixmd AsciiItch 3.4.1.23")

-- Protocol table
local nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NasdaqCanada Chixmd AsciiItch 3.4.1.23 Fields
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.acceptedsequencenumber", ftypes.STRING, nil, nil, nil, "The next sequence number you can expect to receive")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.accepted_session = ProtoField.new("Accepted Session", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.acceptedsession", ftypes.STRING, nil, nil, nil, "The session currently logged into")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.board_lot_size = ProtoField.new("Board Lot Size", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.boardlotsize", ftypes.UINT16, nil, nil, nil, "Board Lot Size in Shares")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.broker = ProtoField.new("Broker", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.broker", ftypes.UINT16, nil, nil, nil, "The three digit numeric TSX Broker Number or 001 for anonymous.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.buy_sell_indicator = ProtoField.new("Buy Sell Indicator", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.buysellindicator", ftypes.STRING, nil, nil, nil, "B = Buy Order; S = Sell Order")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.canceled_shares = ProtoField.new("Canceled Shares", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.canceledshares", ftypes.UINT24, nil, nil, nil, "Number of shares cancelled")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.client_packet_type = ProtoField.new("Client Packet Type", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.comma = ProtoField.new("Comma", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.comma", ftypes.STRING, nil, nil, nil, "Separator")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.contra_broker = ProtoField.new("Contra Broker", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.contrabroker", ftypes.UINT16, nil, nil, nil, "The three digit numeric TSX Broker Number of the contra order or 001 for anonymous.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.contra_order_reference = ProtoField.new("Contra Order Reference", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.contraorderreference", ftypes.UINT32, nil, nil, nil, "The reference key of the contra-order that was executed.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.cross_type = ProtoField.new("Cross Type", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.crosstype", ftypes.STRING, nil, nil, nil, "I = Internal; B = Basis; C = Contingent; V = VWAP; X = Intentional Cross; D = Derivative Related; N = Net Asset Value")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.currency = ProtoField.new("Currency", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.currency", ftypes.STRING, nil, nil, nil, "CAD = Canadian Dollars, USD = US Dollars")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.event_code = ProtoField.new("Event Code", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.eventcode", ftypes.STRING, nil, nil, nil, "System event code, see Event Code values")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.executed_shares = ProtoField.new("Executed Shares", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.executedshares", ftypes.UINT24, nil, nil, nil, "The number of shares executed on this trade")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.gef_eligible = ProtoField.new("Gef Eligible", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.gefeligible", ftypes.STRING, nil, nil, nil, "Y = GEF Eligible, N = Not GEF Eligible")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.listing_market = ProtoField.new("Listing Market", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.listingmarket", ftypes.STRING, nil, nil, nil, "T = TSX, V = Venture, C = CSE, N = Neo")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_canceled_shares = ProtoField.new("Long Canceled Shares", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.longcanceledshares", ftypes.UINT64, nil, nil, nil, "Number of shares cancelled")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_executed_shares = ProtoField.new("Long Executed Shares", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.longexecutedshares", ftypes.UINT64, nil, nil, nil, "The number of shares executed on this trade")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_price = ProtoField.new("Long Price", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.longprice", ftypes.DOUBLE, nil, nil, nil, "The display price of the order. Long form price: 12 whole number places followed by 7 implied decimal digits.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_shares = ProtoField.new("Long Shares", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.longshares", ftypes.UINT64, nil, nil, nil, "Total number of shares being added to the book (may be less than the number of shares entered because part of the order may trade before being posted to the book).")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.message_type = ProtoField.new("Message Type", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.messages_total = ProtoField.new("Messages Total", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.messagestotal", ftypes.STRING, nil, nil, nil, "The current total number of messages on the feed")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.order_reference = ProtoField.new("Order Reference", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.orderreference", ftypes.UINT32, nil, nil, nil, "Day unique order reference number")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.password = ProtoField.new("Password", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.price = ProtoField.new("Price", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.price", ftypes.DOUBLE, nil, nil, nil, "The display price of the order.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.requestedsequencenumber", ftypes.STRING, nil, nil, nil, "Sequence you wish the feed to start from (next expected). 1 indicates the beginning of the day. 0 indicates the last message generated by the system, bypassing recovery.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.requested_session = ProtoField.new("Requested Session", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.requestedsession", ftypes.STRING, nil, nil, nil, "Requested session ID. For initial login leaving this field blank is recommended; for subsequent logins inclusion of the session ID is recommended.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.reserved_1 = ProtoField.new("Reserved 1", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.reserved1", ftypes.STRING, nil, nil, nil, "Reserved for future use")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.server_packet_type = ProtoField.new("Server Packet Type", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.settlement_terms = ProtoField.new("Settlement Terms", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.settlementterms", ftypes.STRING, nil, nil, nil, "T = Cash Today; D = Delayed Delivery")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.shares = ProtoField.new("Shares", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.shares", ftypes.UINT24, nil, nil, nil, "Total number of shares being added to the book (may be less than the number of shares entered because part of the order may trade before being posted to the book).")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.soup_lf = ProtoField.new("Soup Lf", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.souplf", ftypes.UINT8, nil, nil, nil, "Terminating line feed character")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.stock = ProtoField.new("Stock", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.stock", ftypes.STRING, nil, nil, nil, "Stock symbol right padded with spaces.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.text = ProtoField.new("Text", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.text", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.timestamp", ftypes.UINT32, nil, nil, nil, "Milliseconds past midnight local time the message was generated")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.trade_attribute = ProtoField.new("Trade Attribute", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.tradeattribute", ftypes.STRING, nil, nil, nil, "C = Market On Close")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.trade_reference = ProtoField.new("Trade Reference", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.tradereference", ftypes.UINT32, nil, nil, nil, "Day unique trade reference number")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.trading_state = ProtoField.new("Trading State", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.tradingstate", ftypes.STRING, nil, nil, nil, "H = Halted, T = Trading")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.username = ProtoField.new("Username", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.username", ftypes.STRING, nil, nil, nil, "Session username")

-- Nasdaq NasdaqCanada Chixmd AsciiItch 3.4.1.23 Framing
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.client_frame = ProtoField.new("Client Frame", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.clientframe", ftypes.STRING, nil, nil, nil, "SoupTcp Lf terminated packet sent by the client")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.client_packet = ProtoField.new("Client Packet", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.clientpacket", ftypes.STRING, nil, nil, nil, "SoupTcp session: a run of Lf terminated packets sent by the client")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.client_packet_header = ProtoField.new("Client Packet Header", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.clientpacketheader", ftypes.STRING, nil, nil, nil, "SoupTcp Packet Header sent by the client")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.sequenced_message_header = ProtoField.new("Sequenced Message Header", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.sequencedmessageheader", ftypes.STRING, nil, nil, nil, "Time and type carried ahead of every sequenced Itch message")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.server_frame = ProtoField.new("Server Frame", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.serverframe", ftypes.STRING, nil, nil, nil, "SoupTcp Lf terminated packet sent by the server")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.server_packet = ProtoField.new("Server Packet", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.serverpacket", ftypes.STRING, nil, nil, nil, "SoupTcp session: a run of Lf terminated packets sent by the server")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.server_packet_header = ProtoField.new("Server Packet Header", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.serverpacketheader", ftypes.STRING, nil, nil, nil, "SoupTcp Packet Header sent by the server")

-- Nasdaq NasdaqCanada Chixmd 3.4.1.23 Application Messages
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.add_order_message = ProtoField.new("Add Order Message", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.addordermessage", ftypes.STRING, nil, nil, nil, "An Add Order Message indicates that CXC or CX2 has accepted a visible order into the book. It includes a day-unique Order Reference key assigned to the order. The issuing of an Add Order Message is not necessarily always for a new order (see Modification of Existing Orders). Not applicable to CXD.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.broken_trade_message = ProtoField.new("Broken Trade Message", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.brokentrademessage", ftypes.STRING, nil, nil, nil, "A Broken Trade message is sent whenever an execution is broken. A Broken Trade is final; once a trade is broken it cannot be reinstated.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_form_add_order_message = ProtoField.new("Long Form Add Order Message", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.longformaddordermessage", ftypes.STRING, nil, nil, nil, "An Add Order Message indicates that CXC or CX2 has accepted a visible order into the book. It includes a day-unique Order Reference key assigned to the order. The issuing of an Add Order Message is not necessarily always for a new order (see Modification of Existing Orders). Not applicable to CXD. Long form messages are used when either the price or size is larger than the standard messages can permit.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_form_order_cancel_message = ProtoField.new("Long Form Order Cancel Message", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.longformordercancelmessage", ftypes.STRING, nil, nil, nil, "An Order Cancel Message is sent whenever an order on the book is fully canceled, its quantity revised down or when a pegged order is re-priced. Not applicable to CXD. Long form messages are used when either the price or size is larger than the standard messages can permit.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_form_order_execution_message = ProtoField.new("Long Form Order Execution Message", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.longformorderexecutionmessage", ftypes.STRING, nil, nil, nil, "An Order Execution Message is sent whenever an order on the book is executed in whole or in part. Not applicable to CXD. Long form messages are used when either the price or size is larger than the standard messages can permit.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_form_trade_message = ProtoField.new("Long Form Trade Message", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.longformtrademessage", ftypes.STRING, nil, nil, nil, "A Trade Message is sent when a trade occurs against order quantity not visible on the book (i.e. a fully or partially hidden order). They do not affect the book. The Order Reference is always 0 and the Buy/Sell indicator B. Long form messages are used when either the price or size is larger than the standard messages can permit.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.order_cancel_message = ProtoField.new("Order Cancel Message", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.ordercancelmessage", ftypes.STRING, nil, nil, nil, "An Order Cancel Message is sent whenever an order on the book is fully canceled, its quantity revised down or when a pegged order is re-priced. Not applicable to CXD.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.order_execution_message = ProtoField.new("Order Execution Message", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.orderexecutionmessage", ftypes.STRING, nil, nil, nil, "An Order Execution Message is sent whenever an order on the book is executed in whole or in part. Not applicable to CXD.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.stock_status_message = ProtoField.new("Stock Status Message", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.stockstatusmessage", ftypes.STRING, nil, nil, nil, "This message indicates the current trading status of a stock. At the start of day, the feed will send out a stock status message for each of the symbols trading on CXC, CX2 and CXD. Subsequently, stock status messages will be sent when a stock is halted or is released for trading.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.systemeventmessage", ftypes.STRING, nil, nil, nil, "The system event message type is used to indicate a market state event.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.trade_message = ProtoField.new("Trade Message", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.trademessage", ftypes.STRING, nil, nil, nil, "A Trade Message is sent when a trade occurs against order quantity not visible on the book (i.e. a fully or partially hidden order). They do not affect the book. The Order Reference is always 0 and the Buy/Sell indicator B.")

-- Nasdaq NasdaqCanada Chixmd 3.4.1.23 Session Messages
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.debug_packet = ProtoField.new("Debug Packet", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupTcp server sends a Login Accepted Packet in response to receiving a valid Login Request from the client.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupTcp server sends this packet in response to an invalid Login Request Packet from the client.")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.login_request_packet = ProtoField.new("Login Request Packet", "nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupTcp client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server.")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.not_a_number = ProtoExpert.new("nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.undecoded = ProtoExpert.new("nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.trailing_bytes = ProtoExpert.new("nasdaq.nasdaqcanada.chixmd.asciiitch.v3.4.1.23.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Nasdaq NasdaqCanada Chixmd AsciiItch 3.4.1.23 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 },
  { 5, "DateTime America/Toronto", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.timestamp_format = 3

-- assumed connection role
local role_enum = {
  { 1, "Resolve from the conversation", 0 },
  { 2, "Initiator", 1 },
  { 3, "Acceptor", 2 }
}


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq NasdaqCanada Chixmd AsciiItch 3.4.1.23 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true

-- Register Nasdaq NasdaqCanada Chixmd AsciiItch 3.4.1.23 Show Options
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")

omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.show_headers then
    show.headers = omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.show_headers
  end
  if show.session_messages ~= omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.show_session_messages then
    show.session_messages = omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.show_session_messages
  end
  if show.structs ~= omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.show_structs then
    show.structs = omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.show_structs
  end
  if nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.timestamp_format ~= omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.timestamp_format then
    nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.timestamp_format = omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.timestamp_format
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

-- trim leading spaces
trim_left_spaces = function(str)
  local start = 1

  while start <= str:len() and str:byte(start) == 0x20 do
    start = start + 1
  end

  return str:sub(start)
end

-- trim leading zeros
trim_left_zeros = function(str)
  local start = 1

  while start < str:len() and str:byte(start) == 0x30 do
    start = start + 1
  end

  return str:sub(start)
end

-- is every character a digit
is_digits = function(str)
  if str:len() == 0 then
    return false
  end

  for index = 1, str:len() do
    local byte = str:byte(index)

    if byte < 0x30 or byte > 0x39 then
      return false
    end
  end

  return true
end

-- the number a digit run of implied decimal places spells
format_implied_decimal_text = function(str, places)
  local digits = trim_left_spaces(str)
  local sign = ""
  local first = digits:sub(1, 1)

  if first == "-" or first == "+" then
    sign = first
    digits = digits:sub(2)
  end

  if not is_digits(digits) then
    return nil
  end

  digits = trim_left_zeros(digits)

  while digits:len() <= places do
    digits = "0"..digits
  end

  return sign..digits:sub(1, digits:len() - places).."."..digits:sub(-places)
end

-- ascii digits as an unsigned 64 bit value, nil when the run is no number
ascii_to_uint64 = function(str)
  -- UInt64.new reads a leading zero as octal, so "0045296" would read as 298
  local significant = str:match("^%s*0*(%d+)%s*$")

  if significant == nil then
    return nil
  end

  local value = UInt64.new(significant)

  -- UInt64.new stops at its maximum rather than failing, so a wider run is read back
  if #significant > 19 and tostring(value) ~= significant then
    return nil
  end

  return value
end


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Nasdaq NasdaqCanada Chixmd AsciiItch 3.4.1.23 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The next sequence number you can expect to receive

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.accepted_sequence_number.size = 10

-- Display: Accepted Sequence Number
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session currently logged into

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.accepted_session = {}

-- Size: Accepted Session
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.accepted_session.size = 10

-- Display: Accepted Session
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Board Lot Size: Board Lot Size in Shares

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.board_lot_size = {}

-- Size: Board Lot Size
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.board_lot_size.size = 4

-- Display: Board Lot Size
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.board_lot_size.display = function(value)
  return "Board Lot Size: "..value
end

-- Dissect: Board Lot Size
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.board_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.board_lot_size.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.board_lot_size, range, value, "Board Lot Size: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.board_lot_size, range, value, "Board Lot Size: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.not_a_number, "Board Lot Size is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.board_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.board_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Broker: The three digit numeric TSX Broker Number or 001 for anonymous.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broker = {}

-- Size: Broker
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broker.size = 3

-- Display: Broker
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broker.display = function(value)
  return "Broker: "..value
end

-- Dissect: Broker
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broker.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broker.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.broker, range, value, "Broker: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.broker, range, value, "Broker: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.not_a_number, "Broker is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.broker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Sell Indicator: B = Buy Order; S = Sell Order

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.buy_sell_indicator = {}

-- Size: Buy Sell Indicator
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.buy_sell_indicator.size = 1

-- Parse: Buy Sell Indicator
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.buy_sell_indicator.parse = TvbRange.string

-- Display: Buy Sell Indicator
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.buy_sell_indicator.labels = {
  ["B"] = "Buy Sell Indicator: Buy (B)",
  ["S"] = "Buy Sell Indicator: Sell (S)",
}

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.buy_sell_indicator.display = function(value)
  return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.buy_sell_indicator.labels[value] or "Buy Sell Indicator: Unknown("..value..")"
end

-- Dissect: Buy Sell Indicator
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.buy_sell_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.buy_sell_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.buy_sell_indicator.parse(range)
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.buy_sell_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.buy_sell_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Canceled Shares: Number of shares cancelled

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.canceled_shares = {}

-- Size: Canceled Shares
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.canceled_shares.size = 6

-- Display: Canceled Shares
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.canceled_shares.display = function(value)
  return "Canceled Shares: "..value
end

-- Dissect: Canceled Shares
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.canceled_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.canceled_shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.canceled_shares, range, value, "Canceled Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.canceled_shares, range, value, "Canceled Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.not_a_number, "Canceled Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.canceled_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.canceled_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_type = {}

-- Size: Client Packet Type
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_type.size = 1

-- Parse: Client Packet Type
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_type.labels = {
  ["+"] = "Client Packet Type: Debug Packet (+)",
  ["L"] = "Client Packet Type: Login Request Packet (L)",
  ["R"] = "Client Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Client Packet Type: Logout Request Packet (O)",
}

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_type.display = function(value)
  return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_type.labels[value] or "Client Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_type.parse(range)
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Comma: Separator

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.comma = {}

-- Size: Comma
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.comma.size = 1

-- Parse: Comma
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.comma.parse = TvbRange.string

-- Display: Comma
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.comma.display = function(value)
  if value == "," then
    return "Comma: Comma (,)"
  end

  return "Comma: Unknown("..value..")"
end

-- Dissect: Comma
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.comma.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.comma.size
  local range = buffer(offset, length)
  local value = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.comma.parse(range)
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.comma.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.comma, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Broker: The three digit numeric TSX Broker Number of the contra order or 001 for
-- anonymous.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_broker = {}

-- Size: Contra Broker
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_broker.size = 3

-- Display: Contra Broker
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_broker.display = function(value)
  return "Contra Broker: "..value
end

-- Dissect: Contra Broker
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_broker.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_broker.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.contra_broker, range, value, "Contra Broker: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.contra_broker, range, value, "Contra Broker: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.not_a_number, "Contra Broker is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.contra_broker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Order Reference: The reference key of the contra-order that was executed.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_order_reference = {}

-- Size: Contra Order Reference
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_order_reference.size = 9

-- Display: Contra Order Reference
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_order_reference.display = function(value)
  return "Contra Order Reference: "..value
end

-- Dissect: Contra Order Reference
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_order_reference.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_order_reference.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.contra_order_reference, range, value, "Contra Order Reference: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.contra_order_reference, range, value, "Contra Order Reference: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.not_a_number, "Contra Order Reference is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_order_reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.contra_order_reference, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Type: I = Internal; B = Basis; C = Contingent; V = VWAP; X = Intentional Cross; D =
-- Derivative Related; N = Net Asset Value

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.cross_type = {}

-- Size: Cross Type
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.cross_type.size = 1

-- Parse: Cross Type
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.cross_type.parse = TvbRange.string

-- Display: Cross Type
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.cross_type.labels = {
  ["I"] = "Cross Type: Internal (I)",
  ["B"] = "Cross Type: Basis (B)",
  ["C"] = "Cross Type: Contingent (C)",
  ["V"] = "Cross Type: Vwap (V)",
  ["X"] = "Cross Type: Intentional Cross (X)",
  ["D"] = "Cross Type: Derivative Related (D)",
  ["N"] = "Cross Type: Net Asset Value (N)",
}

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.cross_type.display = function(value)
  return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.cross_type.labels[value] or "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.cross_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.cross_type.parse(range)
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.cross_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: CAD = Canadian Dollars, USD = US Dollars

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.currency = {}

-- Size: Currency
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.currency.size = 3

-- Display: Currency
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.currency.labels = {
  ["CAD"] = "Currency: Canadian Dollars (CAD)",
  ["USD"] = "Currency: Us Dollars (USD)",
}

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.currency.display = function(value)
  return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.currency.labels[value] or "Currency: Unknown("..value..")"
end

-- Dissect: Currency
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.currency.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: System event code, see Event Code values

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.event_code = {}

-- Size: Event Code
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.event_code.size = 1

-- Parse: Event Code
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of Nasdaq Canada Trading Session (S)",
  ["Q"] = "Event Code: Start Of Primary Market Trading Session (Q)",
  ["M"] = "Event Code: End Of Primary Market Trading Session (M)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
  ["W"] = "Event Code: Market Wide Circuit Breaker Halt (W)",
  ["R"] = "Event Code: Market Wide Circuit Breaker Resumption (R)",
}

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.event_code.display = function(value)
  return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.event_code.parse(range)
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Shares: The number of shares executed on this trade

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.executed_shares = {}

-- Size: Executed Shares
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.executed_shares.size = 6

-- Display: Executed Shares
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.executed_shares.display = function(value)
  return "Executed Shares: "..value
end

-- Dissect: Executed Shares
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.executed_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.executed_shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.executed_shares, range, value, "Executed Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.executed_shares, range, value, "Executed Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.not_a_number, "Executed Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.executed_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.executed_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gef Eligible: Y = GEF Eligible, N = Not GEF Eligible

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.gef_eligible = {}

-- Size: Gef Eligible
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.gef_eligible.size = 1

-- Parse: Gef Eligible
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.gef_eligible.parse = TvbRange.string

-- Display: Gef Eligible
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.gef_eligible.labels = {
  ["Y"] = "Gef Eligible: Gef Eligible (Y)",
  ["N"] = "Gef Eligible: Not Gef Eligible (N)",
}

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.gef_eligible.display = function(value)
  return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.gef_eligible.labels[value] or "Gef Eligible: Unknown("..value..")"
end

-- Dissect: Gef Eligible
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.gef_eligible.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.gef_eligible.size
  local range = buffer(offset, length)
  local value = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.gef_eligible.parse(range)
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.gef_eligible.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.gef_eligible, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Listing Market: T = TSX, V = Venture, C = CSE, N = Neo

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.listing_market = {}

-- Size: Listing Market
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.listing_market.size = 1

-- Parse: Listing Market
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.listing_market.parse = TvbRange.string

-- Display: Listing Market
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.listing_market.labels = {
  ["T"] = "Listing Market: Tsx (T)",
  ["V"] = "Listing Market: Tsx Venture (V)",
  ["C"] = "Listing Market: Cse (C)",
  ["N"] = "Listing Market: Neo (N)",
}

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.listing_market.display = function(value)
  return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.listing_market.labels[value] or "Listing Market: Unknown("..value..")"
end

-- Dissect: Listing Market
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.listing_market.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.listing_market.size
  local range = buffer(offset, length)
  local value = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.listing_market.parse(range)
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.listing_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.listing_market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Long Canceled Shares: Number of shares cancelled

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_canceled_shares = {}

-- Size: Long Canceled Shares
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_canceled_shares.size = 10

-- Display: Long Canceled Shares
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_canceled_shares.display = function(value)
  return "Long Canceled Shares: "..value
end

-- Dissect: Long Canceled Shares
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_canceled_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_canceled_shares.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_canceled_shares, range, value, "Long Canceled Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_canceled_shares, range, value, "Long Canceled Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.not_a_number, "Long Canceled Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_canceled_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_canceled_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Long Executed Shares: The number of shares executed on this trade

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_executed_shares = {}

-- Size: Long Executed Shares
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_executed_shares.size = 10

-- Display: Long Executed Shares
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_executed_shares.display = function(value)
  return "Long Executed Shares: "..value
end

-- Dissect: Long Executed Shares
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_executed_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_executed_shares.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_executed_shares, range, value, "Long Executed Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_executed_shares, range, value, "Long Executed Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.not_a_number, "Long Executed Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_executed_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_executed_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Long Price: The display price of the order. Long form price: 12 whole number places followed by 7
-- implied decimal digits.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_price = {}

-- Size: Long Price
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_price.size = 19

-- Display: Long Price
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_price.size):string(), 7)

  if text == nil then
    return "Long Price: "..tostring(value)
  end

  return "Long Price: "..text
end

-- Dissect: Long Price
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_price, range, value, "Long Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_price, range, value, "Long Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.not_a_number, "Long Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000000

  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Long Shares: Total number of shares being added to the book (may be less than the number of
-- shares entered because part of the order may trade before being posted to the book).

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_shares = {}

-- Size: Long Shares
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_shares.size = 10

-- Display: Long Shares
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_shares.display = function(value)
  return "Long Shares: "..value
end

-- Dissect: Long Shares
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_shares.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_shares, range, value, "Long Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_shares, range, value, "Long Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.not_a_number, "Long Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.message_type = {}

-- Size: Message Type
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.message_type.size = 1

-- Parse: Message Type
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.message_type.labels = {
  ["A"] = "Message Type: Add Order Message (A)",
  ["a"] = "Message Type: Long Form Add Order Message (a)",
  ["E"] = "Message Type: Order Execution Message (E)",
  ["e"] = "Message Type: Long Form Order Execution Message (e)",
  ["X"] = "Message Type: Order Cancel Message (X)",
  ["x"] = "Message Type: Long Form Order Cancel Message (x)",
  ["P"] = "Message Type: Trade Message (P)",
  ["p"] = "Message Type: Long Form Trade Message (p)",
  ["B"] = "Message Type: Broken Trade Message (B)",
  ["S"] = "Message Type: System Event Message (S)",
  ["H"] = "Message Type: Stock Status Message (H)",
}

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.message_type.display = function(value)
  return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.message_type.parse(range)
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Messages Total: The current total number of messages on the feed

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.messages_total = {}

-- Size: Messages Total
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.messages_total.size = 10

-- Display: Messages Total
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.messages_total.display = function(value)
  return "Messages Total: "..value
end

-- Dissect: Messages Total
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.messages_total.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.messages_total.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.messages_total.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.messages_total, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Reference: Day unique order reference number

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference = {}

-- Size: Order Reference
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.size = 9

-- Display: Order Reference
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.display = function(value)
  return "Order Reference: "..value
end

-- Dissect: Order Reference
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.order_reference, range, value, "Order Reference: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.order_reference, range, value, "Order Reference: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.not_a_number, "Order Reference is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.order_reference, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.password = {}

-- Size: Password
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.password.size = 10

-- Display: Password
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.password.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: The display price of the order.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.price = {}

-- Size: Price
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.price.size = 10

-- Display: Price
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.price.size):string(), 4)

  if text == nil then
    return "Price: "..tostring(value)
  end

  return "Price: "..text
end

-- Dissect: Price
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.price, range, value, "Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.price, range, value, "Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.not_a_number, "Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reject_reason_code = {}

-- Size: Reject Reason Code
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reject_reason_code.size = 1

-- Parse: Reject Reason Code
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Invalid Username Or Password (A)",
  ["S"] = "Reject Reason Code: Invalid Session (S)",
}

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reject_reason_code.display = function(value)
  return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reject_reason_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reject_reason_code.parse(range)
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Sequence you wish the feed to start from (next expected). 1 indicates
-- the beginning of the day. 0 indicates the last message generated by the system, bypassing
-- recovery.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.requested_sequence_number = {}

-- Size: Requested Sequence Number
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.requested_sequence_number.size = 10

-- Display: Requested Sequence Number
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Requested session ID. For initial login leaving this field blank is
-- recommended; for subsequent logins inclusion of the session ID is recommended.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.requested_session = {}

-- Size: Requested Session
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.requested_session.size = 10

-- Display: Requested Session
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved for future use

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reserved_1 = {}

-- Size: Reserved 1
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reserved_1.size = 1

-- Parse: Reserved 1
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reserved_1.parse = TvbRange.string

-- Display: Reserved 1
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reserved_1.size
  local range = buffer(offset, length)
  local value = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reserved_1.parse(range)
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.reserved_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_type = {}

-- Size: Server Packet Type
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_type.size = 1

-- Parse: Server Packet Type
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_type.labels = {
  ["+"] = "Server Packet Type: Debug Packet (+)",
  ["A"] = "Server Packet Type: Login Accepted Packet (A)",
  ["J"] = "Server Packet Type: Login Rejected Packet (J)",
  ["S"] = "Server Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Server Packet Type: Server Heartbeat Packet (H)",
}

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_type.display = function(value)
  return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_type.labels[value] or "Server Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_type.parse(range)
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Terms: T = Cash Today; D = Delayed Delivery

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.settlement_terms = {}

-- Size: Settlement Terms
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.settlement_terms.size = 1

-- Parse: Settlement Terms
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.settlement_terms.parse = TvbRange.string

-- Display: Settlement Terms
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.settlement_terms.labels = {
  ["T"] = "Settlement Terms: Cash Today (T)",
  ["D"] = "Settlement Terms: Delayed Delivery (D)",
}

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.settlement_terms.display = function(value)
  return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.settlement_terms.labels[value] or "Settlement Terms: Unknown("..value..")"
end

-- Dissect: Settlement Terms
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.settlement_terms.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.settlement_terms.size
  local range = buffer(offset, length)
  local value = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.settlement_terms.parse(range)
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.settlement_terms.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.settlement_terms, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares: Total number of shares being added to the book (may be less than the number of shares
-- entered because part of the order may trade before being posted to the book).

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.shares = {}

-- Size: Shares
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.shares.size = 6

-- Display: Shares
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.shares.display = function(value)
  return "Shares: "..value
end

-- Dissect: Shares
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.shares, range, value, "Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.shares, range, value, "Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.not_a_number, "Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Soup Lf: Terminating line feed character

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.soup_lf = {}

-- Size: Soup Lf
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.soup_lf.size = 1

-- Parse: Soup Lf
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.soup_lf.parse = TvbRange.uint

-- Display: Soup Lf
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.soup_lf.display = function(value)
  if value == 10 then
    return "Soup Lf: Line Feed (10)"
  end

  return "Soup Lf: Unknown("..value..")"
end

-- Dissect: Soup Lf
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.soup_lf.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.soup_lf.size
  local range = buffer(offset, length)
  local value = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.soup_lf.parse(range)
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.soup_lf.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.soup_lf, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock: Stock symbol right padded with spaces.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock = {}

-- Size: Stock
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock.size = 10

-- Display: Stock
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock.display = function(value)
  return "Stock: "..value
end

-- Dissect: Stock
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.stock, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text: Free form human readable text

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.text = {}

-- Display: Text
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.text.display = function(value)
  return "Text: "..value
end

-- Dissect runtime sized field: Text
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.text.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Timestamp: Milliseconds past midnight local time the message was generated

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.timestamp = {}

-- Size: Timestamp
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.timestamp.size = 8

-- Display: Timestamp
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.timestamp.display = function(value, buffer, offset, packet, parent)
  -- A field wide enough for a 64 bit ftype reads as a UInt64 object, a narrow one as a number
  local count = type(value) == "number" and value or tonumber(tostring(value))

  -- Digits no reader could make a number of
  if count == nil then
    return "Timestamp: "..tostring(value)
  end

  if nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(count / 1000)
  local milliseconds = count % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%03d", milliseconds).." America/Toronto"
      end

      local format = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Timestamp
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.timestamp.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.timestamp, range, value, "Timestamp: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.timestamp, range, value, "Timestamp: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.not_a_number, "Timestamp is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Attribute: C = Market On Close

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_attribute = {}

-- Size: Trade Attribute
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_attribute.size = 1

-- Parse: Trade Attribute
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_attribute.parse = TvbRange.string

-- Display: Trade Attribute
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_attribute.labels = {
  ["B"] = "Trade Attribute: Bypass (B)",
  ["C"] = "Trade Attribute: Market On Close Or Cxd Conditional (C)",
  ["L"] = "Trade Attribute: M Elo (L)",
  ["P"] = "Trade Attribute: Cxd Pure Stream (P)",
}

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_attribute.display = function(value)
  return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_attribute.labels[value] or "Trade Attribute: Unknown("..value..")"
end

-- Dissect: Trade Attribute
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_attribute.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_attribute.size
  local range = buffer(offset, length)
  local value = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_attribute.parse(range)
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_attribute.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.trade_attribute, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Reference: Day unique trade reference number

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_reference = {}

-- Size: Trade Reference
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_reference.size = 9

-- Display: Trade Reference
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_reference.display = function(value)
  return "Trade Reference: "..value
end

-- Dissect: Trade Reference
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_reference.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_reference.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.trade_reference, range, value, "Trade Reference: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.trade_reference, range, value, "Trade Reference: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.not_a_number, "Trade Reference is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.trade_reference, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading State: H = Halted, T = Trading

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trading_state = {}

-- Size: Trading State
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trading_state.size = 1

-- Parse: Trading State
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trading_state.parse = TvbRange.string

-- Display: Trading State
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trading_state.labels = {
  ["H"] = "Trading State: Halted (H)",
  ["T"] = "Trading State: Trading (T)",
}

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trading_state.display = function(value)
  return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trading_state.labels[value] or "Trading State: Unknown("..value..")"
end

-- Dissect: Trading State
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trading_state.parse(range)
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.username = {}

-- Size: Username
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.username.size = 6

-- Display: Username
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.username.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NasdaqCanada Chixmd AsciiItch 3.4.1.23
-----------------------------------------------------------------------

-- ***********************************************************************
-- Stock Status Message: This message indicates the current trading status of a stock. At the start
-- of day, the feed will send out a stock status message for each of the symbols trading on CXC, CX2
-- and CXD. Subsequently, stock status messages will be sent when a stock is halted or is released
-- for trading.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock_status_message = {}

-- Size: Stock Status Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock_status_message.size =
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trading_state.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reserved_1.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.listing_market.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.board_lot_size.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.currency.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.gef_eligible.size

-- Display: Stock Status Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Status Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock: Alphanumeric
  index, stock = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock.dissect(buffer, index, packet, parent)

  -- Trading State: Alphanumeric
  index, trading_state = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trading_state.dissect(buffer, index, packet, parent)

  -- Reserved 1: Alphanumeric
  index, reserved_1 = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reserved_1.dissect(buffer, index, packet, parent)

  -- Listing Market: Alphanumeric
  index, listing_market = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.listing_market.dissect(buffer, index, packet, parent)

  -- Board Lot Size: Numeric
  index, board_lot_size = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.board_lot_size.dissect(buffer, index, packet, parent)

  -- Currency: Alphanumeric
  index, currency = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.currency.dissect(buffer, index, packet, parent)

  -- Gef Eligible: Alphanumeric
  index, gef_eligible = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.gef_eligible.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Status Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.stock_status_message, buffer(offset, 0))
    local index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The system event message type is used to indicate a market state event.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.system_event_message = {}

-- Size: System Event Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.system_event_message.size =
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.event_code.size

-- Display: System Event Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Event Code: Alphanumeric
  index, event_code = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Broken Trade Message: A Broken Trade message is sent whenever an execution is broken. A Broken
-- Trade is final; once a trade is broken it cannot be reinstated.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broken_trade_message = {}

-- Size: Broken Trade Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broken_trade_message.size =
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_reference.size

-- Display: Broken Trade Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broken_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broken Trade Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broken_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trade Reference: Numeric
  index, trade_reference = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_reference.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broken Trade Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broken_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.broken_trade_message, buffer(offset, 0))
    local index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broken_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broken_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broken_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Form Trade Message: A Trade Message is sent when a trade occurs against order quantity not
-- visible on the book (i.e. a fully or partially hidden order). They do not affect the book. The
-- Order Reference is always 0 and the Buy/Sell indicator B. Long form messages are used when either
-- the price or size is larger than the standard messages can permit.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_trade_message = {}

-- Size: Long Form Trade Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_trade_message.size =
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.buy_sell_indicator.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_shares.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_price.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_reference.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_order_reference.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broker.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_broker.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_attribute.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.cross_type.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.settlement_terms.size

-- Display: Long Form Trade Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Form Trade Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference: Numeric
  index, order_reference = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alphanumeric
  index, buy_sell_indicator = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Long Shares: Numeric
  index, long_shares = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_shares.dissect(buffer, index, packet, parent)

  -- Stock: Alphanumeric
  index, stock = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock.dissect(buffer, index, packet, parent)

  -- Long Price: Price
  index, long_price = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_price.dissect(buffer, index, packet, parent)

  -- Trade Reference: Numeric
  index, trade_reference = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_reference.dissect(buffer, index, packet, parent)

  -- Contra Order Reference: Numeric
  index, contra_order_reference = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_order_reference.dissect(buffer, index, packet, parent)

  -- Broker: Numeric
  index, broker = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broker.dissect(buffer, index, packet, parent)

  -- Contra Broker: Numeric
  index, contra_broker = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_broker.dissect(buffer, index, packet, parent)

  -- Trade Attribute: Alphanumeric
  index, trade_attribute = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_attribute.dissect(buffer, index, packet, parent)

  -- Cross Type: Alphanumeric
  index, cross_type = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.cross_type.dissect(buffer, index, packet, parent)

  -- Settlement Terms: Alphanumeric
  index, settlement_terms = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.settlement_terms.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Form Trade Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_form_trade_message, buffer(offset, 0))
    local index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message: A Trade Message is sent when a trade occurs against order quantity not visible on
-- the book (i.e. a fully or partially hidden order). They do not affect the book. The Order
-- Reference is always 0 and the Buy/Sell indicator B.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_message = {}

-- Size: Trade Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_message.size =
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.buy_sell_indicator.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.shares.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.price.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_reference.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_order_reference.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broker.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_broker.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_attribute.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.cross_type.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.settlement_terms.size

-- Display: Trade Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference: Numeric
  index, order_reference = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alphanumeric
  index, buy_sell_indicator = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Shares: Numeric
  index, shares = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.shares.dissect(buffer, index, packet, parent)

  -- Stock: Alphanumeric
  index, stock = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.price.dissect(buffer, index, packet, parent)

  -- Trade Reference: Numeric
  index, trade_reference = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_reference.dissect(buffer, index, packet, parent)

  -- Contra Order Reference: Numeric
  index, contra_order_reference = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_order_reference.dissect(buffer, index, packet, parent)

  -- Broker: Numeric
  index, broker = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broker.dissect(buffer, index, packet, parent)

  -- Contra Broker: Numeric
  index, contra_broker = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_broker.dissect(buffer, index, packet, parent)

  -- Trade Attribute: Alphanumeric
  index, trade_attribute = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_attribute.dissect(buffer, index, packet, parent)

  -- Cross Type: Alphanumeric
  index, cross_type = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.cross_type.dissect(buffer, index, packet, parent)

  -- Settlement Terms: Alphanumeric
  index, settlement_terms = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.settlement_terms.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.trade_message, buffer(offset, 0))
    local index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Form Order Cancel Message: An Order Cancel Message is sent whenever an order on the book is
-- fully canceled, its quantity revised down or when a pegged order is re-priced. Not applicable to
-- CXD. Long form messages are used when either the price or size is larger than the standard
-- messages can permit.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_order_cancel_message = {}

-- Size: Long Form Order Cancel Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_order_cancel_message.size =
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_canceled_shares.size

-- Display: Long Form Order Cancel Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_order_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Form Order Cancel Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_order_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference: Numeric
  index, order_reference = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.dissect(buffer, index, packet, parent)

  -- Long Canceled Shares: Numeric
  index, long_canceled_shares = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_canceled_shares.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Form Order Cancel Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_order_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_form_order_cancel_message, buffer(offset, 0))
    local index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_order_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_order_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_order_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancel Message: An Order Cancel Message is sent whenever an order on the book is fully
-- canceled, its quantity revised down or when a pegged order is re-priced. Not applicable to CXD.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_cancel_message = {}

-- Size: Order Cancel Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_cancel_message.size =
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.canceled_shares.size

-- Display: Order Cancel Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference: Numeric
  index, order_reference = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.dissect(buffer, index, packet, parent)

  -- Canceled Shares: Numeric
  index, canceled_shares = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.canceled_shares.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.order_cancel_message, buffer(offset, 0))
    local index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Form Order Execution Message: An Order Execution Message is sent whenever an order on the
-- book is executed in whole or in part. Not applicable to CXD. Long form messages are used when
-- either the price or size is larger than the standard messages can permit.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_order_execution_message = {}

-- Size: Long Form Order Execution Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_order_execution_message.size =
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_executed_shares.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_reference.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_order_reference.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_attribute.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broker.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_broker.size

-- Display: Long Form Order Execution Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_order_execution_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Form Order Execution Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_order_execution_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference: Numeric
  index, order_reference = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.dissect(buffer, index, packet, parent)

  -- Long Executed Shares: Numeric
  index, long_executed_shares = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_executed_shares.dissect(buffer, index, packet, parent)

  -- Trade Reference: Numeric
  index, trade_reference = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_reference.dissect(buffer, index, packet, parent)

  -- Contra Order Reference: Numeric
  index, contra_order_reference = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_order_reference.dissect(buffer, index, packet, parent)

  -- Trade Attribute: Alphanumeric
  index, trade_attribute = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_attribute.dissect(buffer, index, packet, parent)

  -- Broker: Numeric
  index, broker = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broker.dissect(buffer, index, packet, parent)

  -- Contra Broker: Numeric
  index, contra_broker = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_broker.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Form Order Execution Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_order_execution_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_form_order_execution_message, buffer(offset, 0))
    local index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_order_execution_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_order_execution_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_order_execution_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Execution Message: An Order Execution Message is sent whenever an order on the book is
-- executed in whole or in part. Not applicable to CXD.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_execution_message = {}

-- Size: Order Execution Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_execution_message.size =
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.executed_shares.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_reference.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_order_reference.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_attribute.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broker.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_broker.size

-- Display: Order Execution Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_execution_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Execution Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_execution_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference: Numeric
  index, order_reference = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.dissect(buffer, index, packet, parent)

  -- Executed Shares: Numeric
  index, executed_shares = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.executed_shares.dissect(buffer, index, packet, parent)

  -- Trade Reference: Numeric
  index, trade_reference = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_reference.dissect(buffer, index, packet, parent)

  -- Contra Order Reference: Numeric
  index, contra_order_reference = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_order_reference.dissect(buffer, index, packet, parent)

  -- Trade Attribute: Alphanumeric
  index, trade_attribute = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_attribute.dissect(buffer, index, packet, parent)

  -- Broker: Numeric
  index, broker = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broker.dissect(buffer, index, packet, parent)

  -- Contra Broker: Numeric
  index, contra_broker = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.contra_broker.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Execution Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_execution_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.order_execution_message, buffer(offset, 0))
    local index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_execution_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_execution_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_execution_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Form Add Order Message: An Add Order Message indicates that CXC or CX2 has accepted a
-- visible order into the book. It includes a day-unique Order Reference key assigned to the order.
-- The issuing of an Add Order Message is not necessarily always for a new order (see Modification
-- of Existing Orders). Not applicable to CXD. Long form messages are used when either the price or
-- size is larger than the standard messages can permit.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_add_order_message = {}

-- Size: Long Form Add Order Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_add_order_message.size =
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.buy_sell_indicator.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_shares.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_price.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broker.size

-- Display: Long Form Add Order Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Form Add Order Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference: Numeric
  index, order_reference = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alphanumeric
  index, buy_sell_indicator = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Long Shares: Numeric
  index, long_shares = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_shares.dissect(buffer, index, packet, parent)

  -- Stock: Alphanumeric
  index, stock = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock.dissect(buffer, index, packet, parent)

  -- Long Price: Price
  index, long_price = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_price.dissect(buffer, index, packet, parent)

  -- Broker: Numeric
  index, broker = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broker.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Form Add Order Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.long_form_add_order_message, buffer(offset, 0))
    local index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_add_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Message: An Add Order Message indicates that CXC or CX2 has accepted a visible order
-- into the book. It includes a day-unique Order Reference key assigned to the order. The issuing of
-- an Add Order Message is not necessarily always for a new order (see Modification of Existing
-- Orders). Not applicable to CXD.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.add_order_message = {}

-- Size: Add Order Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.add_order_message.size =
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.buy_sell_indicator.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.shares.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.price.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broker.size

-- Display: Add Order Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference: Numeric
  index, order_reference = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_reference.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alphanumeric
  index, buy_sell_indicator = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Shares: Numeric
  index, shares = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.shares.dissect(buffer, index, packet, parent)

  -- Stock: Alphanumeric
  index, stock = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.price.dissect(buffer, index, packet, parent)

  -- Broker: Numeric
  index, broker = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broker.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.add_order_message, buffer(offset, 0))
    local index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: Branch

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_message = {}

-- Dispatch: Sequenced Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_message.dispatch = {
  ["A"] = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.add_order_message.dissect,
  ["a"] = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_add_order_message.dissect,
  ["E"] = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_execution_message.dissect,
  ["e"] = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_order_execution_message.dissect,
  ["X"] = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.order_cancel_message.dissect,
  ["x"] = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_order_cancel_message.dissect,
  ["P"] = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.trade_message.dissect,
  ["p"] = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.long_form_trade_message.dissect,
  ["B"] = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.broken_trade_message.dissect,
  ["S"] = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.system_event_message.dissect,
  ["H"] = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.stock_status_message.dissect,
}

-- Dissect: Sequenced Message
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_message.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_message.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Message Header: Time and type carried ahead of every sequenced Itch message

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_message_header = {}

-- Size: Sequenced Message Header
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_message_header.size =
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.timestamp.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.message_type.size

-- Display: Sequenced Message Header
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Message Header
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Ascii String
  index, timestamp = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.timestamp.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 11 values
  index, message_type = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequenced Message Header
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.sequenced_message_header, buffer(offset, 0))
    local index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_data_packet = {}

-- Calculate size of: Sequenced Data Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_data_packet.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_message_header.size

  -- Calculate runtime size of Sequenced Message field
  local sequenced_message_offset = offset + index
  local sequenced_message_type = buffer(sequenced_message_offset - 1, 1):string()
  index = index + nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_message.size(buffer, sequenced_message_offset, sequenced_message_type)

  return index
end

-- Display: Sequenced Data Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_data_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequenced Message Header: Struct of 2 fields
  index, sequenced_message_header = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Sequenced Message: Runtime Type with 11 branches
  index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_message.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Sequenced Data Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_data_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.sequenced_data_packet, buffer(offset, 0))
    local index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_data_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_data_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_data_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupTcp server sends this packet in response to an invalid Login
-- Request Packet from the client.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_rejected_packet = {}

-- Size: Login Rejected Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_rejected_packet.size =
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reject_reason_code.size

-- Display: Login Rejected Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.login_rejected_packet, buffer(offset, 0))
    local index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupTcp server sends a Login Accepted Packet in response to receiving
-- a valid Login Request from the client.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_accepted_packet = {}

-- Size: Login Accepted Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_accepted_packet.size =
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.accepted_session.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.accepted_sequence_number.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.comma.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.messages_total.size

-- Display: Login Accepted Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 10 Byte Ascii String
  index, accepted_sequence_number = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Comma: 1 Byte Ascii String Static
  index, comma = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.comma.dissect(buffer, index, packet, parent)

  -- Messages Total: 10 Byte Ascii String
  index, messages_total = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.messages_total.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Accepted Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.login_accepted_packet, buffer(offset, 0))
    local index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.debug_packet = {}

-- Calculate size of: Debug Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Remaining size of: Text
  index = index + ((buffer:len() - (offset + index)) - 1)

  return index
end

-- Display: Debug Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Runtime Size Of: Text
  local size_of_text = buffer:len() - index - 1

  -- Text: 0 Byte Ascii String
  index, text = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.text.dissect(buffer, index, packet, parent, size_of_text)

  return index
end

-- Dissect: Debug Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.debug_packet, buffer(offset, 0))
    local index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_payload = {}

-- Dispatch: Server Payload
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_payload.dispatch = {
  ["+"] = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.debug_packet.dissect,
  ["A"] = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_accepted_packet.dissect,
  ["J"] = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_rejected_packet.dissect,
  ["S"] = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.sequenced_data_packet.dissect,
}

-- Dissect: Server Payload
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: SoupTcp Packet Header sent by the server

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_header = {}

-- Size: Server Packet Header
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_header.size =
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_type.size

-- Display: Server Packet Header
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Server Packet Type: 1 Byte Ascii String Enum with 5 values
  index, server_packet_type = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.server_packet_header, buffer(offset, 0))
    local index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Frame: SoupTcp Lf terminated packet sent by the server

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_frame = {}

-- Display: Server Frame
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Frame
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_frame.fields = function(buffer, offset, packet, parent, size_of_server_frame)
  local index = offset

  -- Server Packet Header: Struct of 1 fields
  index, server_packet_header = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 4 branches
  index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  -- Soup Lf: 1 Byte Unsigned Fixed Width Integer Static
  index, soup_lf = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.soup_lf.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Frame
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_frame.dissect = function(buffer, offset, packet, parent, size_of_server_frame)
  local index = offset + size_of_server_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.server_frame, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_frame.fields, bounded, offset, packet, parent, size_of_server_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.undecoded, "Server Frame does not decode within its "..size_of_server_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Frame reads "..(failure - offset).." of its "..size_of_server_frame.." bytes")
    end
    tree.set_len(parent, size_of_server_frame)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_frame.fields, bounded, offset, packet, parent, size_of_server_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.undecoded, "Server Frame does not decode within its "..size_of_server_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Frame reads "..(failure - offset).." of its "..size_of_server_frame.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Frame
local server_frame_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- A message runs to the first terminator byte: scan for it
  local terminator = 10
  local current = 0
  while current < remaining and buffer(index + current, 1):uint() ~= terminator do
    current = current + 1
  end

  -- The terminator is not in the bytes available yet: ask for one more segment
  if current >= remaining then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- The message includes the terminator byte it ends on
  current = current + 1

  return remaining, current
end

-- ***********************************************************************
-- Server Packet: SoupTcp session: a run of Lf terminated packets sent by the server

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet = {}

-- Verify required size of Tcp packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet_header.size
end

-- Dissect Server Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Server Frame
  local end_of_payload = buffer:len()

  -- Server Frame: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_frame = server_frame_bytes_remaining(buffer, index, end_of_payload)

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_frame):tvb()
      index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_frame.dissect(frame, index, packet, parent, size_of_server_frame)
    else
      -- More bytes needed, so set packet information
      packet.desegment_offset = index
      packet.desegment_len = -(available)

      -- Claim the whole buffer: tcp keeps the bytes from desegment_offset for reassembly
      return end_of_payload
    end
  end

  return index
end

-- ***********************************************************************
-- Login Request Packet: The SoupTcp client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server.

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_request_packet = {}

-- Size: Login Request Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_request_packet.size =
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.username.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.password.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.requested_session.size + 
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.requested_sequence_number.size

-- Display: Login Request Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 10 Byte Ascii String
  index, requested_sequence_number = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.login_request_packet, buffer(offset, 0))
    local index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_payload = {}

-- Dispatch: Client Payload
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_payload.dispatch = {
  ["+"] = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.debug_packet.dissect,
  ["L"] = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.login_request_packet.dissect,
}

-- Dissect: Client Payload
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: SoupTcp Packet Header sent by the client

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_header = {}

-- Size: Client Packet Header
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_header.size =
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_type.size

-- Display: Client Packet Header
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Packet Type: 1 Byte Ascii String Enum with 4 values
  index, client_packet_type = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.client_packet_header, buffer(offset, 0))
    local index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Frame: SoupTcp Lf terminated packet sent by the client

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_frame = {}

-- Display: Client Frame
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Frame
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_frame.fields = function(buffer, offset, packet, parent, size_of_client_frame)
  local index = offset

  -- Client Packet Header: Struct of 1 fields
  index, client_packet_header = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 2 branches
  index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  -- Soup Lf: 1 Byte Unsigned Fixed Width Integer Static
  index, soup_lf = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.soup_lf.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Frame
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_frame.dissect = function(buffer, offset, packet, parent, size_of_client_frame)
  local index = offset + size_of_client_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.fields.client_frame, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_frame.fields, bounded, offset, packet, parent, size_of_client_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.undecoded, "Client Frame does not decode within its "..size_of_client_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Frame reads "..(failure - offset).." of its "..size_of_client_frame.." bytes")
    end
    tree.set_len(parent, size_of_client_frame)
    local display = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_frame.fields, bounded, offset, packet, parent, size_of_client_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.undecoded, "Client Frame does not decode within its "..size_of_client_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Frame reads "..(failure - offset).." of its "..size_of_client_frame.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Frame
local client_frame_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- A message runs to the first terminator byte: scan for it
  local terminator = 10
  local current = 0
  while current < remaining and buffer(index + current, 1):uint() ~= terminator do
    current = current + 1
  end

  -- The terminator is not in the bytes available yet: ask for one more segment
  if current >= remaining then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- The message includes the terminator byte it ends on
  current = current + 1

  return remaining, current
end

-- ***********************************************************************
-- Client Packet: SoupTcp session: a run of Lf terminated packets sent by the client

nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet = {}

-- Verify required size of Tcp packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet_header.size
end

-- Dissect Client Packet
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Frame
  local end_of_payload = buffer:len()

  -- Client Frame: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_frame = client_frame_bytes_remaining(buffer, index, end_of_payload)

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_frame):tvb()
      index = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_frame.dissect(frame, index, packet, parent, size_of_client_frame)
    else
      -- More bytes needed, so set packet information
      packet.desegment_offset = index
      packet.desegment_len = -(available)

      -- Claim the whole buffer: tcp keeps the bytes from desegment_offset for reassembly
      return end_of_payload
    end
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.init()
end

-- Connection roles for Nasdaq NasdaqCanada Chixmd AsciiItch 3.4.1.23: Client is the initiator, Server is the acceptor
-- Initiator endpoint of each conversation, recorded from its first frame
local initiators = {}

-- Conversations whose first frame proved to be the acceptor's: the heuristic swaps the sides
local swapped = {}

-- Endpoint key of an address and port
local function endpoint(address, port)
  return tostring(address)..":"..tostring(port)
end


-- Conversation key, the same in both directions
local function conversation(packet)
  local source = endpoint(packet.src, packet.src_port)
  local destination = endpoint(packet.dst, packet.dst_port)

  if source < destination then
    return source.." "..destination
  end

  return destination.." "..source
end


-- Connection role of the frame's sender
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.role = function(packet, buffer)
  if omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.acceptor_port

  if acceptor_port ~= 0 and packet.dst_port == acceptor_port then
    return "initiator"
  end

  if acceptor_port ~= 0 and packet.src_port == acceptor_port then
    return "acceptor"
  end

  local key = conversation(packet)
  local sender = endpoint(packet.src, packet.src_port)

  if initiators[key] == nil then
    initiators[key] = sender

    -- A first frame only the acceptor's messages match: the acceptor spoke first
    if buffer ~= nil and not nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet.fingerprint(buffer) and nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.prefs.swap_sides then
    sender_initiated = not sender_initiated
  end

  if swapped[key] then
    sender_initiated = not sender_initiated
  end

  if sender_initiated then
    return "initiator"
  end

  return "acceptor"
end


-- Swap the resolved sides of the frame's conversation
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nasdaq NasdaqCanada Chixmd AsciiItch 3.4.1.23
function omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.name

  local role = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23, buffer(), omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.description, "("..buffer:len().." Bytes)")
    return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23, buffer(), omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.description, "("..buffer:len().." Bytes)")
  return nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet.fingerprint = function(buffer)
  if buffer:len() < 1 then
    return false
  end

  local client_packet_type = buffer(0, 1):string()

  -- Debug Packet
  if client_packet_type == "+" then
    return true
  end

  -- Login Request Packet
  if client_packet_type == "L" then
    return true
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet.fingerprint = function(buffer)
  if buffer:len() < 1 then
    return false
  end

  local server_packet_type = buffer(0, 1):string()

  -- Debug Packet
  if server_packet_type == "+" then
    return true
  end

  -- Login Accepted Packet
  if server_packet_type == "A" then
    return true
  end

  -- Login Rejected Packet
  if server_packet_type == "J" then
    return true
  end

  -- Sequenced Data Packet: carries the application messages, which tell this protocol from others sharing the session framing
  if server_packet_type == "S" then
    if buffer:len() < 10 then
      return false
    end

    local message_type = buffer(9, 1):string()

    -- Add Order Message
    if message_type == "A" then
      return true
    end

    -- Long Form Add Order Message
    if message_type == "a" then
      return true
    end

    -- Order Execution Message
    if message_type == "E" then
      return true
    end

    -- Long Form Order Execution Message
    if message_type == "e" then
      return true
    end

    -- Order Cancel Message
    if message_type == "X" then
      return true
    end

    -- Long Form Order Cancel Message
    if message_type == "x" then
      return true
    end

    -- Trade Message
    if message_type == "P" then
      return true
    end

    -- Long Form Trade Message
    if message_type == "p" then
      return true
    end

    -- Broken Trade Message
    if message_type == "B" then
      return true
    end

    -- System Event Message
    if message_type == "S" then
      return true
    end

    -- Stock Status Message
    if message_type == "H" then
      return true
    end

    return false
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NasdaqCanada Chixmd AsciiItch 3.4.1.23 (Tcp)
local function omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23
  omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NasdaqCanada Chixmd AsciiItch 3.4.1.23 (Tcp)
local function omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23
  omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NasdaqCanada Chixmd AsciiItch 3.4.1.23 (Tcp): apply the heuristic of the sender's connection role
local function omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23_tcp_heuristic(buffer, packet, parent)
  local role = nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.role(packet)
  local initiator = omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23_tcp_initiator_heuristic
  local acceptor = omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23.swap(packet)

  return false
end

-- Register Heuristics for Nasdaq NasdaqCanada Chixmd AsciiItch 3.4.1.23
omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23:register_heuristic("tcp", omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23_tcp_heuristic)

-- Register Nasdaq NasdaqCanada Chixmd AsciiItch 3.4.1.23 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_nasdaqcanada_chixmd_asciiitch_v3_4_1_23)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 3.4.1.23
--   Date: Wednesday, October 8, 2025
--   Specification: Nasdaq Canada Market Data Specification - CHIXMD 3.4 V1.23.pdf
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
