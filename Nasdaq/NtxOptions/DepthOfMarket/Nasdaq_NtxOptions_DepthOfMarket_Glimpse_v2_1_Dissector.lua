-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NtxOptions DepthOfMarket Glimpse 2.1 Protocol
local omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1 = Proto("Omi.Nasdaq.NtxOptions.DepthOfMarket.Glimpse.v2.1", "Nasdaq NtxOptions DepthOfMarket Glimpse 2.1")

-- Protocol table
local nasdaq_ntxoptions_depthofmarket_glimpse_v2_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NtxOptions DepthOfMarket Glimpse 2.1 Fields
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.accepted_session = ProtoField.new("Accepted Session", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.ask_price_long = ProtoField.new("Ask Price Long", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.askpricelong", ftypes.DOUBLE, nil, nil, nil, "The display ask price of the new quote.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.ask_price_short = ProtoField.new("Ask Price Short", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.askpriceshort", ftypes.DOUBLE, nil, nil, nil, "The display ask price of the new quote.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.ask_reference_number = ProtoField.new("Ask Reference Number", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.askreferencenumber", ftypes.UINT64, nil, nil, nil, "The ask reference number associated with the new quote")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.ask_size_long = ProtoField.new("Ask Size Long", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.asksizelong", ftypes.UINT32, nil, nil, nil, "The ask quantity of the new quote.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.ask_size_short = ProtoField.new("Ask Size Short", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.asksizeshort", ftypes.UINT16, nil, nil, nil, "The ask quantity of the new quote.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.bid_price_long = ProtoField.new("Bid Price Long", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.bidpricelong", ftypes.DOUBLE, nil, nil, nil, "The display bid price of the new quote.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.bid_price_short = ProtoField.new("Bid Price Short", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.bidpriceshort", ftypes.DOUBLE, nil, nil, nil, "The display bid price of the new quote.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.bid_reference_number = ProtoField.new("Bid Reference Number", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.bidreferencenumber", ftypes.UINT64, nil, nil, nil, "The bid reference number associated with the new quote")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.bid_size_long = ProtoField.new("Bid Size Long", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.bidsizelong", ftypes.UINT32, nil, nil, nil, "The bid quantity of the new quote.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.bid_size_short = ProtoField.new("Bid Size Short", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.bidsizeshort", ftypes.UINT16, nil, nil, nil, "The bid quantity of the new quote.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.client_packet_type = ProtoField.new("Packet Type", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.closing_type = ProtoField.new("Closing Type", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.closingtype", ftypes.STRING)
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.current_trading_state = ProtoField.new("Current Trading State", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.currenttradingstate", ftypes.STRING)
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.debug_text = ProtoField.new("Debug Text", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.event_code = ProtoField.new("Event Code", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.eventcode", ftypes.STRING, nil, nil, nil, "Refer to System Event Codes below")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.expiration_date = ProtoField.new("Expiration Date", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.expirationdate", ftypes.UINT8, nil, nil, nil, "Day of the Month of expiration (1-31)")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.expiration_month = ProtoField.new("Expiration Month", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.expirationmonth", ftypes.UINT8, nil, nil, nil, "Expiration Month of the option (1-12)")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.expiration_year = ProtoField.new("Expiration Year", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.expirationyear", ftypes.UINT8, nil, nil, nil, "Last two digits of the year of the option expiration")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.explicit_strike_price = ProtoField.new("Explicit Strike Price", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.explicitstrikeprice", ftypes.DOUBLE, nil, nil, nil, "Explicit strike price. Refer to Data Types for field processing notes.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.financial_product = ProtoField.new("Financial Product", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.financialproduct", ftypes.UINT16)
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.instrument_id = ProtoField.new("Instrument Id", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.instrumentid", ftypes.UINT32, nil, nil, nil, "Integer ID of the option, as defined in the Options Directory Message.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.instrument_long_name = ProtoField.new("Instrument Long Name", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.instrumentlongname", ftypes.STRING)
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.isin = ProtoField.new("Isin", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.isin", ftypes.STRING)
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.market_segment_id = ProtoField.new("Market Segment Id", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.marketsegmentid", ftypes.STRING)
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.market_side = ProtoField.new("Market Side", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.marketside", ftypes.STRING)
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.mic = ProtoField.new("Mic", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.mic", ftypes.STRING)
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.mpv = ProtoField.new("Mpv", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.mpv", ftypes.STRING, nil, nil, nil, "Minimum Price Variation")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.option_type = ProtoField.new("Option Type", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.optiontype", ftypes.STRING)
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.order_capacity = ProtoField.new("Order Capacity", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.ordercapacity", ftypes.STRING)
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.order_reference_number = ProtoField.new("Order Reference Number", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.orderreferencenumber", ftypes.UINT64, nil, nil, nil, "The unique reference number assigned to the new order.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.packet_length = ProtoField.new("Packet Length", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.password = ProtoField.new("Password", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.price_long = ProtoField.new("Price Long", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.pricelong", ftypes.DOUBLE, nil, nil, nil, "The display price of the new order being added to the book.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.price_notation = ProtoField.new("Price Notation", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.pricenotation", ftypes.STRING)
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.price_short = ProtoField.new("Price Short", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.priceshort", ftypes.DOUBLE, nil, nil, nil, "The display price of the new order being added to the book.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.rank = ProtoField.new("Rank", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.rank", ftypes.UINT16)
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.requested_session = ProtoField.new("Requested Session", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.security_symbol = ProtoField.new("Security Symbol", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.securitysymbol", ftypes.STRING, nil, nil, nil, "Denotes the option root symbol (security symbol)")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.sequencenumber", ftypes.STRING, nil, nil, nil, "Depth of Market Feed sequence number when the Glimpse snapshot was taken.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.server_packet_type = ProtoField.new("Packet Type", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.tick_size_table_id = ProtoField.new("Tick Size Table Id", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.ticksizetableid", ftypes.UINT16)
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.timestamp", ftypes.UINT64, nil, nil, nil, "Nanoseconds since midnight.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.tracking_number = ProtoField.new("Tracking Number", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.trackingnumber", ftypes.UINT16, nil, nil, nil, "Internal system tracking number")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.tradable = ProtoField.new("Tradable", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.tradable", ftypes.STRING)
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.trading_currency = ProtoField.new("Trading Currency", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.tradingcurrency", ftypes.STRING)
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Denotes the unique symbol assigned to the underlying security within the Exchange System.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "The unsequenced (client to server) message carried by the packet, opaque bytes unless an application source dispatches it")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.username = ProtoField.new("Username", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.username", ftypes.STRING, nil, nil, nil, "Session username")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.volume_long = ProtoField.new("Volume Long", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.volumelong", ftypes.UINT32, nil, nil, nil, "The total quantity of the new order being added to the book")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.volume_notation = ProtoField.new("Volume Notation", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.volumenotation", ftypes.STRING)
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.volume_short = ProtoField.new("Volume Short", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.volumeshort", ftypes.UINT16, nil, nil, nil, "The total quantity of the new order being added to the book")

-- Nasdaq NtxOptions DepthOfMarket Glimpse 2.1 Framing
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.client_packet = ProtoField.new("Packet", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.client_packet_header = ProtoField.new("Packet Header", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.server_packet = ProtoField.new("Packet", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.server_packet_header = ProtoField.new("Packet Header", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Nasdaq NtxOptions DepthOfMarket 2.1 Application Messages
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.add_order_long_form_message = ProtoField.new("Add Order Long Form Message", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.addorderlongformmessage", ftypes.STRING, nil, nil, nil, "An Add Order Message indicates that a new order has been accepted and was added to the displayable book.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.add_order_short_form_message = ProtoField.new("Add Order Short Form Message", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.addordershortformmessage", ftypes.STRING, nil, nil, nil, "An Add Order Message indicates that a new order has been accepted and was added to the displayable book.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.add_quote_long_form_message = ProtoField.new("Add Quote Long Form Message", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.addquotelongformmessage", ftypes.STRING, nil, nil, nil, "An Add Quote Message indicates that a new quote has been accepted and was added to the displayable book.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.add_quote_short_form_message = ProtoField.new("Add Quote Short Form Message", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.addquoteshortformmessage", ftypes.STRING, nil, nil, nil, "An Add Quote Message indicates that a new quote has been accepted and was added to the displayable book.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.derivative_directory_message = ProtoField.new("Derivative Directory Message", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.derivativedirectorymessage", ftypes.STRING, nil, nil, nil, "Derivative Directory Message for active options symbols.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.snapshot_message = ProtoField.new("Snapshot Message", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.snapshotmessage", ftypes.STRING, nil, nil, nil, "The Snapshot message reflects the Depth of Market sequence number at the time the GLIMPSE spin was requested.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.systemeventmessage", ftypes.STRING, nil, nil, nil, "The system event message type is used to signal a market or data feed handler event.")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.trading_action_message = ProtoField.new("Trading Action Message", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.tradingactionmessage", ftypes.STRING, nil, nil, nil, "The options system uses this administrative message to indicate the current trading status of an index or equity option within the options market.")

-- Nasdaq NtxOptions DepthOfMarket 2.1 Session Messages
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.clientheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.debug_packet = ProtoField.new("Debug Packet", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.endofsession", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.login_request_packet = ProtoField.new("Login Request Packet", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.logout_request = ProtoField.new("Logout Request", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.logoutrequest", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.serverheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Nasdaq NtxOptions DepthOfMarket Glimpse 2.1 Generated Fields
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.sequenceddatapacketsequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.experts.not_a_number = ProtoExpert.new("nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.experts.undecoded = ProtoExpert.new("nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.experts.trailing_bytes = ProtoExpert.new("nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.experts.packet_length_too_small = ProtoExpert.new("nasdaq.ntxoptions.depthofmarket.glimpse.v2.1.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Nasdaq NtxOptions DepthOfMarket Glimpse 2.1 Formatting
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
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp_format = 3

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

-- Nasdaq NtxOptions DepthOfMarket Glimpse 2.1 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.sequences = true

-- Register Nasdaq NtxOptions DepthOfMarket Glimpse 2.1 Show Options
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.show_headers then
    show.headers = omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.show_headers
  end
  if show.session_messages ~= omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.show_session_messages then
    show.session_messages = omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.show_session_messages
  end
  if show.structs ~= omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.show_structs then
    show.structs = omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.show_structs
  end
  if show.sequences ~= omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.show_sequences then
    show.sequences = omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.show_sequences
  end
  if nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp_format ~= omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.timestamp_format then
    nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp_format = omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.timestamp_format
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
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.conversation = {}
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.stream_frame = nil
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.conversation.data = function(packet)
  local key = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.conversation.key(packet)
  local data = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.conversation.current = nil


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
-- Nasdaq NtxOptions DepthOfMarket Glimpse 2.1 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.accepted_session = {}

-- Size: Accepted Session
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.accepted_session.size = 10

-- Display: Accepted Session
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Price Long: The display ask price of the new quote.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_long = {}

-- Size: Ask Price Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_long.size = 4

-- Parse: Ask Price Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_long.parse = TvbRange.int

-- Display: Ask Price Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_long.display = function(value)
  return "Ask Price Long: "..value
end

-- Translate: Ask Price Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_long.translate = function(raw)
  return raw/10000
end

-- Dissect: Ask Price Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_long.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_long.parse(range)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_long.translate(raw)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.ask_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Price Short: The display ask price of the new quote.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_short = {}

-- Size: Ask Price Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_short.size = 2

-- Parse: Ask Price Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_short.parse = TvbRange.uint

-- Display: Ask Price Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_short.display = function(value)
  return "Ask Price Short: "..value
end

-- Translate: Ask Price Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Ask Price Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_short.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_short.parse(range)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_short.translate(raw)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.ask_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Reference Number: The ask reference number associated with the new quote

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_reference_number = {}

-- Size: Ask Reference Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_reference_number.size = 8

-- Parse: Ask Reference Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_reference_number.parse = TvbRange.uint64

-- Display: Ask Reference Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_reference_number.display = function(value)
  return "Ask Reference Number: "..value
end

-- Dissect: Ask Reference Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_reference_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_reference_number.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.ask_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size Long: The ask quantity of the new quote.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_size_long = {}

-- Size: Ask Size Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_size_long.size = 4

-- Parse: Ask Size Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_size_long.parse = TvbRange.uint

-- Display: Ask Size Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_size_long.display = function(value)
  return "Ask Size Long: "..value
end

-- Dissect: Ask Size Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_size_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_size_long.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_size_long.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.ask_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size Short: The ask quantity of the new quote.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_size_short = {}

-- Size: Ask Size Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_size_short.size = 2

-- Parse: Ask Size Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_size_short.parse = TvbRange.uint

-- Display: Ask Size Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_size_short.display = function(value)
  return "Ask Size Short: "..value
end

-- Dissect: Ask Size Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_size_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_size_short.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_size_short.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.ask_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Long: The display bid price of the new quote.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_long = {}

-- Size: Bid Price Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_long.size = 4

-- Parse: Bid Price Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_long.parse = TvbRange.int

-- Display: Bid Price Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_long.display = function(value)
  return "Bid Price Long: "..value
end

-- Translate: Bid Price Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_long.translate = function(raw)
  return raw/10000
end

-- Dissect: Bid Price Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_long.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_long.parse(range)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_long.translate(raw)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.bid_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Short: The display bid price of the new quote.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_short = {}

-- Size: Bid Price Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_short.size = 2

-- Parse: Bid Price Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_short.parse = TvbRange.uint

-- Display: Bid Price Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_short.display = function(value)
  return "Bid Price Short: "..value
end

-- Translate: Bid Price Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Price Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_short.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_short.parse(range)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_short.translate(raw)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.bid_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Reference Number: The bid reference number associated with the new quote

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_reference_number = {}

-- Size: Bid Reference Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_reference_number.size = 8

-- Parse: Bid Reference Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_reference_number.parse = TvbRange.uint64

-- Display: Bid Reference Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_reference_number.display = function(value)
  return "Bid Reference Number: "..value
end

-- Dissect: Bid Reference Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_reference_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_reference_number.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.bid_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Long: The bid quantity of the new quote.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_size_long = {}

-- Size: Bid Size Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_size_long.size = 4

-- Parse: Bid Size Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_size_long.parse = TvbRange.uint

-- Display: Bid Size Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_size_long.display = function(value)
  return "Bid Size Long: "..value
end

-- Dissect: Bid Size Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_size_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_size_long.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_size_long.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.bid_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Short: The bid quantity of the new quote.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_size_short = {}

-- Size: Bid Size Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_size_short.size = 2

-- Parse: Bid Size Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_size_short.parse = TvbRange.uint

-- Display: Bid Size Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_size_short.display = function(value)
  return "Bid Size Short: "..value
end

-- Dissect: Bid Size Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_size_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_size_short.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_size_short.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.bid_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type sent by the client

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_type = {}

-- Size: Client Packet Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_type.size = 1

-- Parse: Client Packet Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_type.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_type.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Type

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.closing_type = {}

-- Size: Closing Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.closing_type.size = 1

-- Parse: Closing Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.closing_type.parse = TvbRange.string

-- Display: Closing Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.closing_type.labels = {
  ["N"] = "Closing Type: Normal Hours (N)",
  ["L"] = "Closing Type: Late Hours (L)",
}

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.closing_type.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.closing_type.labels[value] or "Closing Type: Unknown("..value..")"
end

-- Dissect: Closing Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.closing_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.closing_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.closing_type.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.closing_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.closing_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Trading State

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.current_trading_state = {}

-- Size: Current Trading State
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.current_trading_state.size = 1

-- Parse: Current Trading State
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.current_trading_state.parse = TvbRange.string

-- Display: Current Trading State
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.current_trading_state.labels = {
  ["H"] = "Current Trading State: Halt In Effect (H)",
  ["B"] = "Current Trading State: Buy Side Trading Suspended (B)",
  ["S"] = "Current Trading State: Sell Side Trading Suspended (S)",
  ["I"] = "Current Trading State: Pre Open (I)",
  ["O"] = "Current Trading State: Opening Auction (O)",
  ["R"] = "Current Trading State: Re Opening (R)",
  ["T"] = "Current Trading State: Continuous Trading (T)",
  ["X"] = "Current Trading State: Closed (X)",
}

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.current_trading_state.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.current_trading_state.labels[value] or "Current Trading State: Unknown("..value..")"
end

-- Dissect: Current Trading State
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.current_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.current_trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.current_trading_state.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.current_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.current_trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debug Text: Free form human readable text

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.debug_text = {}

-- Display: Debug Text
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.debug_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Event Code: Refer to System Event Codes below

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.event_code = {}

-- Size: Event Code
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.event_code.size = 1

-- Parse: Event Code
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Opening Process (Q)",
  ["N"] = "Event Code: End Of Normal Hours Processing (N)",
  ["L"] = "Event Code: End Of Late Hours Processing (L)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
}

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.event_code.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.event_code.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Date: Day of the Month of expiration (1-31)

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_date = {}

-- Size: Expiration Date
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_date.size = 1

-- Parse: Expiration Date
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_date.parse = TvbRange.uint

-- Display: Expiration Date
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_date.display = function(value)
  return "Expiration Date: "..value
end

-- Dissect: Expiration Date
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_date.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_date.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.expiration_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Month: Expiration Month of the option (1-12)

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_month = {}

-- Size: Expiration Month
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_month.size = 1

-- Parse: Expiration Month
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_month.parse = TvbRange.uint

-- Display: Expiration Month
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_month.display = function(value)
  return "Expiration Month: "..value
end

-- Dissect: Expiration Month
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_month.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_month.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_month.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.expiration_month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Year: Last two digits of the year of the option expiration

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_year = {}

-- Size: Expiration Year
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_year.size = 1

-- Parse: Expiration Year
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_year.parse = TvbRange.uint

-- Display: Expiration Year
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_year.display = function(value)
  return "Expiration Year: "..value
end

-- Dissect: Expiration Year
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_year.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_year.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_year.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.expiration_year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Explicit Strike Price: Explicit strike price. Refer to Data Types for field processing notes.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.explicit_strike_price = {}

-- Size: Explicit Strike Price
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.explicit_strike_price.size = 4

-- Parse: Explicit Strike Price
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.explicit_strike_price.parse = TvbRange.int

-- Display: Explicit Strike Price
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.explicit_strike_price.display = function(value)
  return "Explicit Strike Price: "..value
end

-- Translate: Explicit Strike Price
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.explicit_strike_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Explicit Strike Price
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.explicit_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.explicit_strike_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.explicit_strike_price.parse(range)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.explicit_strike_price.translate(raw)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.explicit_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.explicit_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Product

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.financial_product = {}

-- Size: Financial Product
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.financial_product.size = 2

-- Parse: Financial Product
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.financial_product.parse = TvbRange.uint

-- Display: Financial Product
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.financial_product.display = function(value)
  return "Financial Product: "..value
end

-- Dissect: Financial Product
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.financial_product.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.financial_product.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.financial_product.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.financial_product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.financial_product, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id: Integer ID of the option, as defined in the Options Directory Message.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_id = {}

-- Size: Instrument Id
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_id.size = 4

-- Parse: Instrument Id
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_id.parse = TvbRange.uint

-- Display: Instrument Id
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_id.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_id.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Long Name

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_long_name = {}

-- Size: Instrument Long Name
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_long_name.size = 16

-- Display: Instrument Long Name
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_long_name.display = function(value)
  return "Instrument Long Name: "..value
end

-- Dissect: Instrument Long Name
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_long_name.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_long_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_long_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.instrument_long_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Isin

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.isin = {}

-- Size: Isin
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.isin.size = 12

-- Display: Isin
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.isin.display = function(value)
  return "Isin: "..value
end

-- Dissect: Isin
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.isin.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.isin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.isin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Segment Id

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_segment_id = {}

-- Size: Market Segment Id
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_segment_id.size = 1

-- Parse: Market Segment Id
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_segment_id.parse = TvbRange.string

-- Display: Market Segment Id
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_segment_id.display = function(value)
  return "Market Segment Id: "..value
end

-- Dissect: Market Segment Id
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_segment_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_segment_id.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_segment_id.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_segment_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.market_segment_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Side

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_side = {}

-- Size: Market Side
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_side.size = 1

-- Parse: Market Side
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_side.parse = TvbRange.string

-- Display: Market Side
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_side.labels = {
  ["B"] = "Market Side: Buy (B)",
  ["S"] = "Market Side: Sell (S)",
  ["X"] = "Market Side: Buy Aon (X)",
  ["Y"] = "Market Side: Sell Aon (Y)",
}

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_side.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_side.labels[value] or "Market Side: Unknown("..value..")"
end

-- Dissect: Market Side
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_side.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_side.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.market_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mic

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.mic = {}

-- Size: Mic
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.mic.size = 4

-- Display: Mic
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.mic.display = function(value)
  return "Mic: "..value
end

-- Dissect: Mic
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.mic.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.mic.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.mic.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.mic, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpv: Minimum Price Variation

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.mpv = {}

-- Size: Mpv
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.mpv.size = 1

-- Parse: Mpv
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.mpv.parse = TvbRange.string

-- Display: Mpv
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.mpv.labels = {
  ["E"] = "Mpv: Penny Everywhere (E)",
  ["S"] = "Mpv: Scaled (S)",
  ["P"] = "Mpv: Penny Pilot (P)",
}

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.mpv.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.mpv.labels[value] or "Mpv: Unknown("..value..")"
end

-- Dissect: Mpv
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.mpv.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.mpv.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.mpv.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.mpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.mpv, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.option_type = {}

-- Size: Option Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.option_type.size = 1

-- Parse: Option Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.option_type.parse = TvbRange.string

-- Display: Option Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.option_type.labels = {
  ["C"] = "Option Type: Call Option (C)",
  ["P"] = "Option Type: Put Option (P)",
  ["N"] = "Option Type: Na (N)",
}

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.option_type.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.option_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.option_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.option_type.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Capacity

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_capacity = {}

-- Size: Order Capacity
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_capacity.size = 1

-- Parse: Order Capacity
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_capacity.parse = TvbRange.string

-- Display: Order Capacity
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_capacity.display = function(value)
  return "Order Capacity: "..value
end

-- Dissect: Order Capacity
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_capacity.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.order_capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Reference Number: The unique reference number assigned to the new order.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_reference_number = {}

-- Size: Order Reference Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_reference_number.size = 8

-- Parse: Order Reference Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_reference_number.parse = TvbRange.uint64

-- Display: Order Reference Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_reference_number.display = function(value)
  return "Order Reference Number: "..value
end

-- Dissect: Order Reference Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_reference_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_reference_number.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.order_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of data message not including this field

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.packet_length = {}

-- Size: Packet Length
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.packet_length.size = 2

-- Parse: Packet Length
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.packet_length.parse = TvbRange.uint

-- Display: Packet Length
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.packet_length.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.packet_length.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.password = {}

-- Size: Password
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.password.size = 10

-- Display: Password
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.password.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Long: The display price of the new order being added to the book.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_long = {}

-- Size: Price Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_long.size = 4

-- Parse: Price Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_long.parse = TvbRange.int

-- Display: Price Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_long.display = function(value)
  return "Price Long: "..value
end

-- Translate: Price Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_long.translate = function(raw)
  return raw/10000
end

-- Dissect: Price Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_long.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_long.parse(range)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_long.translate(raw)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Notation

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_notation = {}

-- Size: Price Notation
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_notation.size = 1

-- Parse: Price Notation
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_notation.parse = TvbRange.string

-- Display: Price Notation
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_notation.display = function(value)
  return "Price Notation: "..value
end

-- Dissect: Price Notation
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_notation.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_notation.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_notation.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_notation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.price_notation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Short: The display price of the new order being added to the book.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_short = {}

-- Size: Price Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_short.size = 2

-- Parse: Price Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_short.parse = TvbRange.uint

-- Display: Price Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_short.display = function(value)
  return "Price Short: "..value
end

-- Translate: Price Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Price Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_short.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_short.parse(range)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_short.translate(raw)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rank

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.rank = {}

-- Size: Rank
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.rank.size = 2

-- Parse: Rank
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.rank.parse = TvbRange.uint

-- Display: Rank
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.rank.display = function(value)
  return "Rank: "..value
end

-- Dissect: Rank
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.rank.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.rank.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.rank.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.rank.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.rank, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.reject_reason_code = {}

-- Size: Reject Reason Code
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.reject_reason_code.size = 1

-- Parse: Reject Reason Code
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.reject_reason_code.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.reject_reason_code.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.reject_reason_code.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.requested_sequence_number = {}

-- Size: Requested Sequence Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.requested_session = {}

-- Size: Requested Session
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.requested_session.size = 10

-- Display: Requested Session
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Denotes the option root symbol (security symbol)

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.security_symbol = {}

-- Size: Security Symbol
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.security_symbol.size = 6

-- Display: Security Symbol
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Depth of Market Feed sequence number when the Glimpse snapshot was taken.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequence_number = {}

-- Size: Sequence Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequence_number.size = 20

-- Display: Sequence Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequence_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Value identifying sequenced message type

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_message_type = {}

-- Size: Sequenced Message Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_message_type.labels = {
  ["S"] = "Sequenced Message Type: System Event Message (S)",
  ["R"] = "Sequenced Message Type: Derivative Directory Message (R)",
  ["H"] = "Sequenced Message Type: Trading Action Message (H)",
  ["a"] = "Sequenced Message Type: Add Order Short Form Message (a)",
  ["A"] = "Sequenced Message Type: Add Order Long Form Message (A)",
  ["j"] = "Sequenced Message Type: Add Quote Short Form Message (j)",
  ["J"] = "Sequenced Message Type: Add Quote Long Form Message (J)",
  ["M"] = "Sequenced Message Type: Snapshot Message (M)",
}

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_message_type.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_message_type.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type sent by the server

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_type = {}

-- Size: Server Packet Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_type.size = 1

-- Parse: Server Packet Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_type.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_type.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Size Table Id

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tick_size_table_id = {}

-- Size: Tick Size Table Id
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tick_size_table_id.size = 2

-- Parse: Tick Size Table Id
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tick_size_table_id.parse = TvbRange.uint

-- Display: Tick Size Table Id
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tick_size_table_id.display = function(value)
  return "Tick Size Table Id: "..value
end

-- Dissect: Tick Size Table Id
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tick_size_table_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tick_size_table_id.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tick_size_table_id.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tick_size_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.tick_size_table_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Nanoseconds since midnight.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp = {}

-- Size: Timestamp
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.size = 8

-- Parse: Timestamp
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tracking Number: Internal system tracking number

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number = {}

-- Size: Tracking Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.size = 2

-- Parse: Tracking Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.parse = TvbRange.uint

-- Display: Tracking Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.display = function(value)
  return "Tracking Number: "..value
end

-- Dissect: Tracking Number
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.tracking_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tradable

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tradable = {}

-- Size: Tradable
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tradable.size = 1

-- Parse: Tradable
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tradable.parse = TvbRange.string

-- Display: Tradable
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tradable.labels = {
  ["Y"] = "Tradable: Instrument Is Tradable (Y)",
  ["N"] = "Tradable: Instrument Is Not Tradable (N)",
}

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tradable.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tradable.labels[value] or "Tradable: Unknown("..value..")"
end

-- Dissect: Tradable
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tradable.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tradable.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tradable.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tradable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.tradable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Currency

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.trading_currency = {}

-- Size: Trading Currency
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.trading_currency.size = 3

-- Display: Trading Currency
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.trading_currency.display = function(value)
  return "Trading Currency: "..value
end

-- Dissect: Trading Currency
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.trading_currency.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.trading_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.trading_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.trading_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Denotes the unique symbol assigned to the underlying security within the
-- Exchange System.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.underlying_symbol = {}

-- Size: Underlying Symbol
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.underlying_symbol.size = 13

-- Display: Underlying Symbol
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_message = {}

-- Display: Unsequenced Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect runtime sized field: Unsequenced Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_message.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.unsequenced_message, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Value identifying unsequenced message type

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_message_type.display = function(value)
  return "Unsequenced Message Type: "..value
end

-- Dissect: Unsequenced Message Type
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_message_type.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.username = {}

-- Size: Username
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.username.size = 6

-- Display: Username
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.username.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume Long: The total quantity of the new order being added to the book

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_long = {}

-- Size: Volume Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_long.size = 4

-- Parse: Volume Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_long.parse = TvbRange.uint

-- Display: Volume Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_long.display = function(value)
  return "Volume Long: "..value
end

-- Dissect: Volume Long
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_long.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_long.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.volume_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume Notation

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_notation = {}

-- Size: Volume Notation
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_notation.size = 1

-- Parse: Volume Notation
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_notation.parse = TvbRange.string

-- Display: Volume Notation
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_notation.display = function(value)
  return "Volume Notation: "..value
end

-- Dissect: Volume Notation
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_notation.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_notation.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_notation.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_notation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.volume_notation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume Short: The total quantity of the new order being added to the book

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_short = {}

-- Size: Volume Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_short.size = 2

-- Parse: Volume Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_short.parse = TvbRange.uint

-- Display: Volume Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_short.display = function(value)
  return "Volume Short: "..value
end

-- Dissect: Volume Short
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_short.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_short.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.volume_short, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NtxOptions DepthOfMarket Glimpse 2.1
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session: SoupBinTCP server signals end of session; client may now disconnect. Carries no
-- payload

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.end_of_session = {}

-- Display: End Of Session
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_heartbeat = {}

-- Display: Server Heartbeat
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Snapshot Message: The Snapshot message reflects the Depth of Market sequence number at the time
-- the GLIMPSE spin was requested.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.snapshot_message = {}

-- Size: Snapshot Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.snapshot_message.size =
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequence_number.size

-- Display: Snapshot Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: Alphanumeric
  index, sequence_number = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.snapshot_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Quote Long Form Message: An Add Quote Message indicates that a new quote has been accepted
-- and was added to the displayable book.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_quote_long_form_message = {}

-- Size: Add Quote Long Form Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_quote_long_form_message.size =
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_id.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_reference_number.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_reference_number.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_long.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_size_long.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_long.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_size_long.size

-- Display: Add Quote Long Form Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_quote_long_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Quote Long Form Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_quote_long_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_id.dissect(buffer, index, packet, parent)

  -- Bid Reference Number: Integer
  index, bid_reference_number = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_reference_number.dissect(buffer, index, packet, parent)

  -- Ask Reference Number: Integer
  index, ask_reference_number = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_reference_number.dissect(buffer, index, packet, parent)

  -- Bid Price Long: Integer
  index, bid_price_long = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_long.dissect(buffer, index, packet, parent)

  -- Bid Size Long: Integer
  index, bid_size_long = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_size_long.dissect(buffer, index, packet, parent)

  -- Ask Price Long: Integer
  index, ask_price_long = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_long.dissect(buffer, index, packet, parent)

  -- Ask Size Long: Integer
  index, ask_size_long = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_size_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Quote Long Form Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_quote_long_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.add_quote_long_form_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_quote_long_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_quote_long_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_quote_long_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Quote Short Form Message: An Add Quote Message indicates that a new quote has been accepted
-- and was added to the displayable book.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_quote_short_form_message = {}

-- Size: Add Quote Short Form Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_quote_short_form_message.size =
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_id.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_reference_number.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_reference_number.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_short.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_size_short.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_short.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_size_short.size

-- Display: Add Quote Short Form Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_quote_short_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Quote Short Form Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_quote_short_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_id.dissect(buffer, index, packet, parent)

  -- Bid Reference Number: Integer
  index, bid_reference_number = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_reference_number.dissect(buffer, index, packet, parent)

  -- Ask Reference Number: Integer
  index, ask_reference_number = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_reference_number.dissect(buffer, index, packet, parent)

  -- Bid Price Short: Integer
  index, bid_price_short = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_price_short.dissect(buffer, index, packet, parent)

  -- Bid Size Short: Integer
  index, bid_size_short = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.bid_size_short.dissect(buffer, index, packet, parent)

  -- Ask Price Short: Integer
  index, ask_price_short = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_price_short.dissect(buffer, index, packet, parent)

  -- Ask Size Short: Integer
  index, ask_size_short = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.ask_size_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Quote Short Form Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_quote_short_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.add_quote_short_form_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_quote_short_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_quote_short_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_quote_short_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Long Form Message: An Add Order Message indicates that a new order has been accepted
-- and was added to the displayable book.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_order_long_form_message = {}

-- Size: Add Order Long Form Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_order_long_form_message.size =
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_id.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_reference_number.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_side.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_capacity.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_long.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_long.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.rank.size

-- Display: Add Order Long Form Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_order_long_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Long Form Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_order_long_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_reference_number.dissect(buffer, index, packet, parent)

  -- Market Side: Alpha
  index, market_side = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_side.dissect(buffer, index, packet, parent)

  -- Order Capacity: Alpha
  index, order_capacity = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_capacity.dissect(buffer, index, packet, parent)

  -- Price Long: Integer
  index, price_long = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_long.dissect(buffer, index, packet, parent)

  -- Volume Long: Integer
  index, volume_long = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_long.dissect(buffer, index, packet, parent)

  -- Rank: Integer
  index, rank = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.rank.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Long Form Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_order_long_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.add_order_long_form_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_order_long_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_order_long_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_order_long_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Short Form Message: An Add Order Message indicates that a new order has been accepted
-- and was added to the displayable book.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_order_short_form_message = {}

-- Size: Add Order Short Form Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_order_short_form_message.size =
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_id.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_reference_number.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_side.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_capacity.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_short.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_short.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.rank.size

-- Display: Add Order Short Form Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_order_short_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Short Form Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_order_short_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_reference_number.dissect(buffer, index, packet, parent)

  -- Market Side: Alpha
  index, market_side = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_side.dissect(buffer, index, packet, parent)

  -- Order Capacity: Alpha
  index, order_capacity = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.order_capacity.dissect(buffer, index, packet, parent)

  -- Price Short: Integer
  index, price_short = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_short.dissect(buffer, index, packet, parent)

  -- Volume Short: Integer
  index, volume_short = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_short.dissect(buffer, index, packet, parent)

  -- Rank: Integer
  index, rank = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.rank.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Short Form Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_order_short_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.add_order_short_form_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_order_short_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_order_short_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_order_short_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Action Message: The options system uses this administrative message to indicate the
-- current trading status of an index or equity option within the options market.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.trading_action_message = {}

-- Size: Trading Action Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.trading_action_message.size =
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_id.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.current_trading_state.size

-- Display: Trading Action Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Action Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_id.dissect(buffer, index, packet, parent)

  -- Current Trading State: Alpha
  index, current_trading_state = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.current_trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Action Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.trading_action_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Derivative Directory Message: Derivative Directory Message for active options symbols.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.derivative_directory_message = {}

-- Size: Derivative Directory Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.derivative_directory_message.size =
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_id.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.security_symbol.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_year.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_month.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_date.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.explicit_strike_price.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.option_type.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.underlying_symbol.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.closing_type.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tradable.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.mpv.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.isin.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tick_size_table_id.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_notation.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_notation.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.financial_product.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_segment_id.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.trading_currency.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.mic.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_long_name.size

-- Display: Derivative Directory Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.derivative_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Derivative Directory Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.derivative_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration Year: Integer
  index, expiration_year = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_year.dissect(buffer, index, packet, parent)

  -- Expiration Month: Integer
  index, expiration_month = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_month.dissect(buffer, index, packet, parent)

  -- Expiration Date: Integer
  index, expiration_date = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.expiration_date.dissect(buffer, index, packet, parent)

  -- Explicit Strike Price: Integer
  index, explicit_strike_price = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.explicit_strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: Alpha
  index, option_type = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.option_type.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Closing Type: Alpha
  index, closing_type = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.closing_type.dissect(buffer, index, packet, parent)

  -- Tradable: Alpha
  index, tradable = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tradable.dissect(buffer, index, packet, parent)

  -- Mpv: Alpha
  index, mpv = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.mpv.dissect(buffer, index, packet, parent)

  -- Isin: Alphanumeric
  index, isin = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.isin.dissect(buffer, index, packet, parent)

  -- Tick Size Table Id: Integer
  index, tick_size_table_id = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Price Notation: Alpha
  index, price_notation = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.price_notation.dissect(buffer, index, packet, parent)

  -- Volume Notation: Alpha
  index, volume_notation = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.volume_notation.dissect(buffer, index, packet, parent)

  -- Financial Product: Integer
  index, financial_product = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.financial_product.dissect(buffer, index, packet, parent)

  -- Market Segment Id: Alpha
  index, market_segment_id = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.market_segment_id.dissect(buffer, index, packet, parent)

  -- Trading Currency: Alpha
  index, trading_currency = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.trading_currency.dissect(buffer, index, packet, parent)

  -- Mic: Alpha
  index, mic = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.mic.dissect(buffer, index, packet, parent)

  -- Instrument Long Name: Alpha
  index, instrument_long_name = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.instrument_long_name.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Derivative Directory Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.derivative_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.derivative_directory_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.derivative_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.derivative_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.derivative_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The system event message type is used to signal a market or data feed
-- handler event.

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.system_event_message = {}

-- Size: System Event Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.system_event_message.size =
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.event_code.size

-- Display: System Event Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_message = {}

-- Dispatch: Sequenced Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_message.dispatch = {
  ["S"] = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.system_event_message.dissect,
  ["R"] = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.derivative_directory_message.dissect,
  ["H"] = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.trading_action_message.dissect,
  ["a"] = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_order_short_form_message.dissect,
  ["A"] = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_order_long_form_message.dissect,
  ["j"] = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_quote_short_form_message.dissect,
  ["J"] = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.add_quote_long_form_message.dissect,
  ["M"] = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.snapshot_message.dissect,
}

-- Dissect: Sequenced Message
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.accepted_sequence_number.current)
      end
      local value = flow.sequence.next
      if value ~= nil then
        if memo == nil then
          memo = {}
          flow.sequence.frames[packet.number] = memo
        end
        memo[#memo + 1] = value
        flow.sequence.next = value + 1
        if show.sequences then
          local sequence = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.stream_frame ~= packet.number or nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.stream_occurrence >= #memo then
          nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.stream_frame = packet.number
          nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.stream_occurrence = 0
        end
        nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.stream_occurrence = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.stream_occurrence + 1
        local value = memo[nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 8 values
  index, sequenced_message_type = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 8 branches
  index = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.sequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_rejected_packet = {}

-- Size: Login Rejected Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_rejected_packet.size =
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.reject_reason_code.size

-- Display: Login Rejected Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.login_rejected_packet, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_accepted_packet = {}

-- Size: Login Accepted Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_accepted_packet.size =
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.accepted_session.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.accepted_sequence_number.size

-- Display: Login Accepted Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.login_accepted_packet, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.debug_packet = {}

-- Calculate size of: Debug Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.debug_packet, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_payload = {}

-- Dispatch: Server Payload
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_payload.dispatch = {
  ["+"] = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.debug_packet.dissect,
  ["A"] = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_accepted_packet.dissect,
  ["J"] = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_rejected_packet.dissect,
  ["S"] = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.sequenced_data_packet.dissect,
  ["H"] = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_heartbeat.dissect,
  ["Z"] = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.end_of_session.dissect,
}

-- Dissect: Server Payload
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: Packet header of a packet sent by the server

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_header = {}

-- Size: Server Packet Header
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_header.size =
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.packet_length.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_type.size

-- Display: Server Packet Header
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.server_packet_header, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):uint() + 2

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Server Packet: SoupBinTCP Packet sent by the server

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet = {}

-- Verify required size of Tcp packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet_header.size
end

-- Dissect Server Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
  end
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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
-- Logout Request: SoupBinTCP client requests session logout; server completes any in-flight
-- messages then closes. Carries no payload

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.logout_request = {}

-- Display: Logout Request
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_heartbeat = {}

-- Display: Client Heartbeat
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String
  index, unsequenced_message_type = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Unsequenced Message
  local size_of_unsequenced_message = packet_length - 2

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_message.dissect(buffer, index, packet, parent, size_of_unsequenced_message)

  return index
end

-- Dissect: Unsequenced Data Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_request_packet = {}

-- Size: Login Request Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_request_packet.size =
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.username.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.password.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.requested_session.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.requested_sequence_number.size

-- Display: Login Request Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.login_request_packet, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_payload = {}

-- Dispatch: Client Payload
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_payload.dispatch = {
  ["+"] = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.debug_packet.dissect,
  ["L"] = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.login_request_packet.dissect,
  ["U"] = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.unsequenced_data_packet.dissect,
  ["R"] = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_heartbeat.dissect,
  ["O"] = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.logout_request.dissect,
}

-- Dissect: Client Payload
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: Packet header of a packet sent by the client

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_header = {}

-- Size: Client Packet Header
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_header.size =
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.packet_length.size + 
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_type.size

-- Display: Client Packet Header
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.client_packet_header, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):uint() + 2

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Client Packet: SoupBinTCP Packet sent by the client

nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet = {}

-- Verify required size of Tcp packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet_header.size
end

-- Dissect Client Packet
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.init()
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.accepted_sequence_number.current = nil
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.conversation.current = nil
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.conversation.flows = {}
end

-- Connection roles for Nasdaq NtxOptions DepthOfMarket Glimpse 2.1: Client is the initiator, Server is the acceptor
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
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.role = function(packet, buffer)
  if omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.acceptor_port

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
    if buffer ~= nil and not nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet.fingerprint(buffer) and nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.prefs.swap_sides then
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
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nasdaq NtxOptions DepthOfMarket Glimpse 2.1
function omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.name

  local role = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1, buffer(), omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.description, "("..buffer:len().." Bytes)")
    return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1, buffer(), omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.description, "("..buffer:len().." Bytes)")
  return nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet.fingerprint = function(buffer)
  if buffer:len() < 3 then
    return false
  end

  local client_packet_type = buffer(2, 1):string()

  -- Debug Packet
  if client_packet_type == "+" then
    return true
  end

  -- Login Request Packet
  if client_packet_type == "L" then
    return true
  end

  -- Unsequenced Data Packet
  if client_packet_type == "U" then
    return true
  end

  -- Client Heartbeat
  if client_packet_type == "R" then
    return true
  end

  -- Logout Request
  if client_packet_type == "O" then
    return true
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet.fingerprint = function(buffer)
  if buffer:len() < 3 then
    return false
  end

  local server_packet_type = buffer(2, 1):string()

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

  -- Sequenced Data Packet
  if server_packet_type == "S" then
    return true
  end

  -- Server Heartbeat
  if server_packet_type == "H" then
    return true
  end

  -- End Of Session
  if server_packet_type == "Z" then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NtxOptions DepthOfMarket Glimpse 2.1 (Tcp)
local function omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1
  omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NtxOptions DepthOfMarket Glimpse 2.1 (Tcp)
local function omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1
  omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NtxOptions DepthOfMarket Glimpse 2.1 (Tcp): apply the heuristic of the sender's connection role
local function omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1_tcp_heuristic(buffer, packet, parent)
  local role = nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.role(packet)
  local initiator = omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1_tcp_initiator_heuristic
  local acceptor = omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nasdaq_ntxoptions_depthofmarket_glimpse_v2_1.swap(packet)

  return false
end

-- Register Heuristics for Nasdaq NtxOptions DepthOfMarket Glimpse 2.1
omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1:register_heuristic("tcp", omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1_tcp_heuristic)

-- Register Nasdaq NtxOptions DepthOfMarket Glimpse 2.1 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_ntxoptions_depthofmarket_glimpse_v2_1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 2.1
--   Date: Monday, January 9, 2023
--   Specification: Nasdaq_Texas_Options_Glimpse_Depth_of_Market.pdf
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
