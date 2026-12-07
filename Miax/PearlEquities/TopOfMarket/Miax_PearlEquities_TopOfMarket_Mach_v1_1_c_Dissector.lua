-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Miax PearlEquities TopOfMarket Mach 1.1.c Protocol
local omi_miax_pearlequities_topofmarket_mach_v1_1_c = Proto("Omi.Miax.PearlEquities.TopOfMarket.Mach.v1.1.c", "Miax PearlEquities TopOfMarket Mach 1.1.c")

-- Protocol table
local miax_pearlequities_topofmarket_mach_v1_1_c = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Miax PearlEquities TopOfMarket Mach 1.1.c Fields
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.application_message = ProtoField.new("Application Message", "miax.pearlequities.topofmarket.mach.v1.1.c.applicationmessage", ftypes.STRING)
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.application_protocol = ProtoField.new("Application Protocol", "miax.pearlequities.topofmarket.mach.v1.1.c.applicationprotocol", ftypes.STRING, nil, nil, nil, "Miax Application Protocol")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.bid_price_long = ProtoField.new("Bid Price Long", "miax.pearlequities.topofmarket.mach.v1.1.c.bidpricelong", ftypes.DOUBLE, nil, nil, nil, "Displayed bid price.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.bid_price_short = ProtoField.new("Bid Price Short", "miax.pearlequities.topofmarket.mach.v1.1.c.bidpriceshort", ftypes.DOUBLE, nil, nil, nil, "Displayed bid price.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.bid_size_long = ProtoField.new("Bid Size Long", "miax.pearlequities.topofmarket.mach.v1.1.c.bidsizelong", ftypes.UINT32, nil, nil, nil, "Aggregate size in shares at the displayed bid price.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.bid_size_short = ProtoField.new("Bid Size Short", "miax.pearlequities.topofmarket.mach.v1.1.c.bidsizeshort", ftypes.UINT16, nil, nil, nil, "Aggregate size in shares at the displayed bid price.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.closing_time = ProtoField.new("Closing Time", "miax.pearlequities.topofmarket.mach.v1.1.c.closingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. Eg: 16:00:00.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.computer_id = ProtoField.new("Computer Id", "miax.pearlequities.topofmarket.mach.v1.1.c.computerid", ftypes.STRING, nil, nil, nil, "ID issued by MIAX during initial setup")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.correction_number = ProtoField.new("Correction Number", "miax.pearlequities.topofmarket.mach.v1.1.c.correctionnumber", ftypes.UINT8, nil, nil, nil, "Trade correction number. Set to zero for new trades. Increments by 1 for each subsequent correction.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.end_sequence_number = ProtoField.new("End Sequence Number", "miax.pearlequities.topofmarket.mach.v1.1.c.endsequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the last packet to be retransmitted")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.esesm_packet_length = ProtoField.new("Esesm Packet Length", "miax.pearlequities.topofmarket.mach.v1.1.c.esesmpacketlength", ftypes.UINT16, nil, nil, nil, "The length of rest of the packet")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.esesm_packet_type = ProtoField.new("Esesm Packet Type", "miax.pearlequities.topofmarket.mach.v1.1.c.esesmpackettype", ftypes.STRING, nil, nil, nil, "ESesM protocol packet type")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.esesm_version = ProtoField.new("Esesm Version", "miax.pearlequities.topofmarket.mach.v1.1.c.esesmversion", ftypes.STRING, nil, nil, nil, "Protocol version")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.flags = ProtoField.new("Flags", "miax.pearlequities.topofmarket.mach.v1.1.c.flags", ftypes.STRING, nil, nil, nil, "Last Sale trade flags. Bit 0 indicates SIP reportability; bits 1-7 are undefined.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.goodbye_reason = ProtoField.new("Goodbye Reason", "miax.pearlequities.topofmarket.mach.v1.1.c.goodbyereason", ftypes.STRING, nil, nil, nil, "GoodBye Packet Reason")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.highest_sequence_number = ProtoField.new("Highest Sequence Number", "miax.pearlequities.topofmarket.mach.v1.1.c.highestsequencenumber", ftypes.UINT64, nil, nil, nil, "The highest sequence number the server currently has for the client from the Matching Engine")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.login_matching_engine = ProtoField.new("Login Matching Engine", "miax.pearlequities.topofmarket.mach.v1.1.c.loginmatchingengine", ftypes.STRING, nil, nil, nil, "The login status, trading session and highest sequence number of one matching engine, repeated once for each the login response counts")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.login_status = ProtoField.new("Login Status", "miax.pearlequities.topofmarket.mach.v1.1.c.loginstatus", ftypes.STRING)
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.logout_reason = ProtoField.new("Logout Reason", "miax.pearlequities.topofmarket.mach.v1.1.c.logoutreason", ftypes.STRING, nil, nil, nil, "Logout Request Reason")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.logout_text = ProtoField.new("Logout Text", "miax.pearlequities.topofmarket.mach.v1.1.c.logouttext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.lot_size = ProtoField.new("Lot Size", "miax.pearlequities.topofmarket.mach.v1.1.c.lotsize", ftypes.UINT16, nil, nil, nil, "Round Lot size in shares.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.mach_packet_length = ProtoField.new("Mach Packet Length", "miax.pearlequities.topofmarket.mach.v1.1.c.machpacketlength", ftypes.UINT16, nil, nil, nil, "Length of the packet")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.mach_packet_type = ProtoField.new("Mach Packet Type", "miax.pearlequities.topofmarket.mach.v1.1.c.machpackettype", ftypes.UINT8)
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.market_state = ProtoField.new("Market State", "miax.pearlequities.topofmarket.mach.v1.1.c.marketstate", ftypes.UINT8, nil, nil, nil, "Current market state.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.matching_engine_id = ProtoField.new("Matching Engine Id", "miax.pearlequities.topofmarket.mach.v1.1.c.matchingengineid", ftypes.UINT8, nil, nil, nil, "Matching Engine that originated the packet")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.message_type = ProtoField.new("Message Type", "miax.pearlequities.topofmarket.mach.v1.1.c.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.nanoseconds = ProtoField.new("Nanoseconds", "miax.pearlequities.topofmarket.mach.v1.1.c.nanoseconds", ftypes.UINT32, nil, nil, nil, "Nanosecond part of Matching Engine time.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.number_of_matching_engines = ProtoField.new("Number Of Matching Engines", "miax.pearlequities.topofmarket.mach.v1.1.c.numberofmatchingengines", ftypes.UINT8, nil, nil, nil, "Count of all Matching Engines for the exchange")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.offer_price_long = ProtoField.new("Offer Price Long", "miax.pearlequities.topofmarket.mach.v1.1.c.offerpricelong", ftypes.DOUBLE, nil, nil, nil, "Displayed offer price.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.offer_price_short = ProtoField.new("Offer Price Short", "miax.pearlequities.topofmarket.mach.v1.1.c.offerpriceshort", ftypes.DOUBLE, nil, nil, nil, "Displayed offer price.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.offer_size_long = ProtoField.new("Offer Size Long", "miax.pearlequities.topofmarket.mach.v1.1.c.offersizelong", ftypes.UINT32, nil, nil, nil, "Aggregate size in shares at the displayed offer price.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.offer_size_short = ProtoField.new("Offer Size Short", "miax.pearlequities.topofmarket.mach.v1.1.c.offersizeshort", ftypes.UINT16, nil, nil, nil, "Aggregate size in shares at the displayed offer price.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.opening_time = ProtoField.new("Opening Time", "miax.pearlequities.topofmarket.mach.v1.1.c.openingtime", ftypes.STRING, nil, nil, nil, "Expressed in HH:MM:SS format. Eg: 09:30:00.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.price = ProtoField.new("Price", "miax.pearlequities.topofmarket.mach.v1.1.c.price", ftypes.DOUBLE, nil, nil, nil, "Execution price.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.primary_market_code = ProtoField.new("Primary Market Code", "miax.pearlequities.topofmarket.mach.v1.1.c.primarymarketcode", ftypes.STRING, nil, nil, nil, "Primary listing exchange code for the security.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.refresh_message_type = ProtoField.new("Refresh Message Type", "miax.pearlequities.topofmarket.mach.v1.1.c.refreshmessagetype", ftypes.STRING, nil, nil, nil, "Identifies the data set the firm is requesting a refresh of.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.reportable_to_sip = ProtoField.new("Reportable To Sip", "miax.pearlequities.topofmarket.mach.v1.1.c.reportabletosip", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "0 - Not reportable to the SIP; 1 - Reportable to the SIP.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.requested_matching_engine = ProtoField.new("Requested Matching Engine", "miax.pearlequities.topofmarket.mach.v1.1.c.requestedmatchingengine", ftypes.STRING, nil, nil, nil, "The trading session and sequence number the client asks of one matching engine, repeated once for each the login request counts")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "miax.pearlequities.topofmarket.mach.v1.1.c.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies client requested sequence number for the Matching Engine")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.requested_trading_session_id = ProtoField.new("Requested Trading Session Id", "miax.pearlequities.topofmarket.mach.v1.1.c.requestedtradingsessionid", ftypes.UINT8, nil, nil, nil, "Specifies the Matching Engine trading session the client would like to log into, or zero to log into the currently active trading session")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.reserved_1 = ProtoField.new("Reserved 1", "miax.pearlequities.topofmarket.mach.v1.1.c.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.reserved_7 = ProtoField.new("Reserved 7", "miax.pearlequities.topofmarket.mach.v1.1.c.reserved7", ftypes.UINT8, nil, base.DEC, 0xFE, "Undefined.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "miax.pearlequities.topofmarket.mach.v1.1.c.secondreserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.seconds_utc = ProtoField.new("Seconds", "miax.pearlequities.topofmarket.mach.v1.1.c.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds part of the time that applies to all messages that gets disseminated until this message gets sent again.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.seconds = ProtoField.new("Seconds", "miax.pearlequities.topofmarket.mach.v1.1.c.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds part of the time that applies to all messages that gets disseminated until this message gets sent again.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.sequence_number = ProtoField.new("Sequence Number", "miax.pearlequities.topofmarket.mach.v1.1.c.sequencenumber", ftypes.UINT64, nil, nil, nil, "Original sequence number from the live feed.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "miax.pearlequities.topofmarket.mach.v1.1.c.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The ESesM server uses Sequenced data packets to send all messages that must be recoverable by the client in case of a connection loss")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "miax.pearlequities.topofmarket.mach.v1.1.c.sequencedmessagetype", ftypes.UINT8, nil, nil, nil, "Market-data application message type carried over the ESesM sequenced channel (matches the MACH UDP Message Type byte)")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.session_id = ProtoField.new("Session Id", "miax.pearlequities.topofmarket.mach.v1.1.c.sessionid", ftypes.UINT8, nil, nil, nil, "Current trading session identifier.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.session_number = ProtoField.new("Session Number", "miax.pearlequities.topofmarket.mach.v1.1.c.sessionnumber", ftypes.UINT8, nil, nil, nil, "The Session this packet was generated from")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.short_sale_restriction = ProtoField.new("Short Sale Restriction", "miax.pearlequities.topofmarket.mach.v1.1.c.shortsalerestriction", ftypes.STRING, nil, nil, nil, "Current state of short sale restriction.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.size = ProtoField.new("Size", "miax.pearlequities.topofmarket.mach.v1.1.c.size", ftypes.UINT32, nil, nil, nil, "Number of shares executed.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.start_sequence_number = ProtoField.new("Start Sequence Number", "miax.pearlequities.topofmarket.mach.v1.1.c.startsequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first packet to be retransmitted")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.symbol_id = ProtoField.new("Symbol Id", "miax.pearlequities.topofmarket.mach.v1.1.c.symbolid", ftypes.UINT32, nil, nil, nil, "Symbol ID mapped to a given symbol. It is assigned per trading session and is valid for that session.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.system_status = ProtoField.new("System Status", "miax.pearlequities.topofmarket.mach.v1.1.c.systemstatus", ftypes.STRING, nil, nil, nil, "Current state of the system.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.test_security_indicator = ProtoField.new("Test Security Indicator", "miax.pearlequities.topofmarket.mach.v1.1.c.testsecurityindicator", ftypes.STRING, nil, nil, nil, "Y - Yes, N - No.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.test_text = ProtoField.new("Test Text", "miax.pearlequities.topofmarket.mach.v1.1.c.testtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.ticker_symbol = ProtoField.new("Ticker Symbol", "miax.pearlequities.topofmarket.mach.v1.1.c.tickersymbol", ftypes.STRING, nil, nil, nil, "Ticker symbol for the security in NASDAQ Integrated Platform format.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.to_m_version = ProtoField.new("To M Version", "miax.pearlequities.topofmarket.mach.v1.1.c.tomversion", ftypes.STRING, nil, nil, nil, "Eg: ToM1.0.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.trade_id = ProtoField.new("Trade Id", "miax.pearlequities.topofmarket.mach.v1.1.c.tradeid", ftypes.UINT64, nil, nil, nil, "Unique ID assigned by the Matching Engine.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.trading_session_id = ProtoField.new("Trading Session Id", "miax.pearlequities.topofmarket.mach.v1.1.c.tradingsessionid", ftypes.UINT8, nil, nil, nil, "The current trading session ID of the corresponding Matching Engine")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.trading_status = ProtoField.new("Trading Status", "miax.pearlequities.topofmarket.mach.v1.1.c.tradingstatus", ftypes.UINT8, nil, nil, nil, "Current trading status of the security.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "miax.pearlequities.topofmarket.mach.v1.1.c.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "Each unsequenced data packet carries one unsequenced message from the higher-lever protocol")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "miax.pearlequities.topofmarket.mach.v1.1.c.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Market-data Refresh request/response discriminator carried over the ESesM unsequenced channel (Request Type R, Response Type r, End of Refresh E)")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.username = ProtoField.new("Username", "miax.pearlequities.topofmarket.mach.v1.1.c.username", ftypes.STRING, nil, nil, nil, "issued by MIAX during initial setup")

-- Miax PearlEquities TopOfMarket Mach 1.1.c Framing
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.esesm_packet_header = ProtoField.new("Esesm Packet Header", "miax.pearlequities.topofmarket.mach.v1.1.c.esesmpacketheader", ftypes.STRING)
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.esesm_tcp_packet = ProtoField.new("Esesm Tcp Packet", "miax.pearlequities.topofmarket.mach.v1.1.c.esesmtcppacket", ftypes.STRING)
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.mach_message = ProtoField.new("Mach Message", "miax.pearlequities.topofmarket.mach.v1.1.c.machmessage", ftypes.STRING)
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.mach_packet_header = ProtoField.new("Mach Packet Header", "miax.pearlequities.topofmarket.mach.v1.1.c.machpacketheader", ftypes.STRING, nil, nil, nil, "Mach packet header (12 bytes)")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.tcp_packet = ProtoField.new("Tcp Packet", "miax.pearlequities.topofmarket.mach.v1.1.c.tcppacket", ftypes.STRING, nil, nil, nil, "ESesM Packet")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.udp_packet = ProtoField.new("Udp Packet", "miax.pearlequities.topofmarket.mach.v1.1.c.udppacket", ftypes.STRING)

-- Miax PearlEquities TopOfMarket 1.1.c Session Messages
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "miax.pearlequities.topofmarket.mach.v1.1.c.clientheartbeat", ftypes.BYTES, nil, nil, nil, "The ESesM client sends a Client Heartbeat packet anytime more than 1 second passes where no data has been sent to the server")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.end_of_session = ProtoField.new("End Of Session", "miax.pearlequities.topofmarket.mach.v1.1.c.endofsession", ftypes.BYTES, nil, nil, nil, "Mach end of session")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.goodbye_packet = ProtoField.new("Goodbye Packet", "miax.pearlequities.topofmarket.mach.v1.1.c.goodbyepacket", ftypes.STRING, nil, nil, nil, "The server may send a GoodBye packet to inform the client a reason for termination of the connection just before it terminates the connection")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.heartbeat = ProtoField.new("Heartbeat", "miax.pearlequities.topofmarket.mach.v1.1.c.heartbeat", ftypes.BYTES, nil, nil, nil, "Mach heartbeat packet")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.login_request = ProtoField.new("Login Request", "miax.pearlequities.topofmarket.mach.v1.1.c.loginrequest", ftypes.STRING, nil, nil, nil, "The ESesM client must send a Login request packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.login_response = ProtoField.new("Login Response", "miax.pearlequities.topofmarket.mach.v1.1.c.loginresponse", ftypes.STRING, nil, nil, nil, "The ESesM server sends a Login response packet in response to a Login request packet from the client")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.logout_request = ProtoField.new("Logout Request", "miax.pearlequities.topofmarket.mach.v1.1.c.logoutrequest", ftypes.STRING, nil, nil, nil, "The client may send a Logout request packet to request the connection be terminated")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.retransmission_request = ProtoField.new("Retransmission Request", "miax.pearlequities.topofmarket.mach.v1.1.c.retransmissionrequest", ftypes.STRING, nil, nil, nil, "The ESesM client uses this packet to request a retransmission server to retransmit a range of packets")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "miax.pearlequities.topofmarket.mach.v1.1.c.serverheartbeat", ftypes.BYTES, nil, nil, nil, "The ESesM server sends a Server Heartbeat packet anytime more than 1 second passes where no data has been sent to the client")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.start_of_session = ProtoField.new("Start Of Session", "miax.pearlequities.topofmarket.mach.v1.1.c.startofsession", ftypes.BYTES, nil, nil, nil, "Mach Start of session")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.synchronization_complete = ProtoField.new("Synchronization Complete", "miax.pearlequities.topofmarket.mach.v1.1.c.synchronizationcomplete", ftypes.STRING, nil, nil, nil, "The ESesM server sends a Synchronization complete packet when it is done replaying all the old packets and is ready to start sending new packets from the Matching Engine")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.test_packet = ProtoField.new("Test Packet", "miax.pearlequities.topofmarket.mach.v1.1.c.testpacket", ftypes.STRING, nil, nil, nil, "Test packets are intended to provide human readable text that may aid in debugging problems")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.trading_session_update = ProtoField.new("Trading Session Update", "miax.pearlequities.topofmarket.mach.v1.1.c.tradingsessionupdate", ftypes.STRING, nil, nil, nil, "The ESesM server sends a Trading Session Update packet to inform the client that a new trading session is starting on the specified Matching Engine")

-- Miax PearlEquities TopOfMarket 1.1.c Application Messages
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.compact_top_of_market_best_bid_and_offer_message = ProtoField.new("Compact Top Of Market Best Bid And Offer Message", "miax.pearlequities.topofmarket.mach.v1.1.c.compacttopofmarketbestbidandoffermessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to publish MIAX Pearl Best Bid and Offer (MPBBO) of a security with MPBBO values that can fit in this compact format. In the compact format both bid and offer prices have 2 decimal places and are limited to a maximum value of $655.35. Bid and Offer sizes are limited to 65,535 shares.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.end_of_refresh_notification_message = ProtoField.new("End Of Refresh Notification Message", "miax.pearlequities.topofmarket.mach.v1.1.c.endofrefreshnotificationmessage", ftypes.STRING, nil, nil, nil, "Sent by MIAX Pearl Equities over the ToM Retransmission Interface (ESeSM Unsequenced Data Packet) when the refresh response is complete.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.last_sale_message = ProtoField.new("Last Sale Message", "miax.pearlequities.topofmarket.mach.v1.1.c.lastsalemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate Trades that are resulting from executions on MIAX Pearl Equities during the current trading session. It includes a Trade ID that is unique to the trade across the exchange for the trading day. Trade corrections will also be disseminated using the same message format.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.refresh_request_message = ProtoField.new("Refresh Request Message", "miax.pearlequities.topofmarket.mach.v1.1.c.refreshrequestmessage", ftypes.STRING, nil, nil, nil, "Sent by the firm over the ToM Retransmission Interface (ESeSM Unsequenced Data Packet) to request a Last Value Refresh of a particular data set identified by Refresh Message Type.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.refresh_response_message = ProtoField.new("Refresh Response Message", "miax.pearlequities.topofmarket.mach.v1.1.c.refreshresponsemessage", ftypes.STRING, nil, nil, nil, "Sent by MIAX Pearl Equities over the ToM Retransmission Interface (ESeSM Unsequenced Data Packet) carrying one Application Message that satisfies a previous Refresh Request.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.security_trading_status_notification_message = ProtoField.new("Security Trading Status Notification Message", "miax.pearlequities.topofmarket.mach.v1.1.c.securitytradingstatusnotificationmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to notify firms of changes to the trading status of a particular security.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.symbol_update_message = ProtoField.new("Symbol Update Message", "miax.pearlequities.topofmarket.mach.v1.1.c.symbolupdatemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate all security symbols traded on MIAX Pearl Equities for the current trading session. The Symbol ID sent in this message will be disseminated in Top of Market and Last Sale messages.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.system_state_message = ProtoField.new("System State Message", "miax.pearlequities.topofmarket.mach.v1.1.c.systemstatemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to notify firms of the state changes of the system. This is a notification that applies to all symbols on the feed.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.system_time_message = ProtoField.new("System Time Message", "miax.pearlequities.topofmarket.mach.v1.1.c.systemtimemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate the \"seconds\" part of the timestamp that is applicable to all messages that are sent in the current second.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.trade_cancel_message = ProtoField.new("Trade Cancel Message", "miax.pearlequities.topofmarket.mach.v1.1.c.tradecancelmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate cancelled trades that are resulting from Trade Cancellations on MIAX Pearl Equities during the current trading session.")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.wide_top_of_market_best_bid_and_offer_message = ProtoField.new("Wide Top Of Market Best Bid And Offer Message", "miax.pearlequities.topofmarket.mach.v1.1.c.widetopofmarketbestbidandoffermessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to publish MIAX Pearl Best Bid and Offer (MPBBO) of a security with MPBBO values that will not fit in the compact format.")

-- Miax PearlEquities TopOfMarket Mach 1.1.c Generated Fields
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.login_matching_engine_index = ProtoField.new("Login Matching Engine Index", "miax.pearlequities.topofmarket.mach.v1.1.c.loginmatchingengineindex", ftypes.UINT16)
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.requested_matching_engine_index = ProtoField.new("Requested Matching Engine Index", "miax.pearlequities.topofmarket.mach.v1.1.c.requestedmatchingengineindex", ftypes.UINT16)
omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.timestamp = ProtoField.new("Timestamp", "miax.pearlequities.topofmarket.mach.v1.1.c.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_miax_pearlequities_topofmarket_mach_v1_1_c.experts.undecoded = ProtoExpert.new("miax.pearlequities.topofmarket.mach.v1.1.c.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_miax_pearlequities_topofmarket_mach_v1_1_c.experts.trailing_bytes = ProtoExpert.new("miax.pearlequities.topofmarket.mach.v1.1.c.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_miax_pearlequities_topofmarket_mach_v1_1_c.experts.mach_packet_length_too_small = ProtoExpert.new("miax.pearlequities.topofmarket.mach.v1.1.c.machpacketlengthtoosmall", "Mach Packet Length too small to reach the end of its Mach Packet Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_miax_pearlequities_topofmarket_mach_v1_1_c.experts.esesm_packet_length_too_small = ProtoExpert.new("miax.pearlequities.topofmarket.mach.v1.1.c.esesmpacketlengthtoosmall", "Esesm Packet Length too small to reach the end of its Esesm Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Miax PearlEquities TopOfMarket Mach 1.1.c Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
miax_pearlequities_topofmarket_mach_v1_1_c.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Miax PearlEquities TopOfMarket Mach 1.1.c Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.session_messages = true
show.padding = false
show.indexes = true

-- Register Miax PearlEquities TopOfMarket Mach 1.1.c Show Options
omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.show_application_messages then
    show.application_messages = omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.show_application_messages
  end
  if show.headers ~= omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.show_headers then
    show.headers = omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.show_headers
  end
  if show.padding ~= omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.show_padding then
    show.padding = omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.show_padding
  end
  if show.session_messages ~= omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.show_session_messages then
    show.session_messages = omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.show_session_messages
  end
  if show.structs ~= omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.show_structs then
    show.structs = omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.show_structs
  end
  if show.indexes ~= omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.show_indexes then
    show.indexes = omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.show_indexes
  end
  if miax_pearlequities_topofmarket_mach_v1_1_c.timestamp_format ~= omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.timestamp_format then
    miax_pearlequities_topofmarket_mach_v1_1_c.timestamp_format = omi_miax_pearlequities_topofmarket_mach_v1_1_c.prefs.timestamp_format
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
miax_pearlequities_topofmarket_mach_v1_1_c.conversation = {}
miax_pearlequities_topofmarket_mach_v1_1_c.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
miax_pearlequities_topofmarket_mach_v1_1_c.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
miax_pearlequities_topofmarket_mach_v1_1_c.conversation.data = function(packet)
  local key = miax_pearlequities_topofmarket_mach_v1_1_c.conversation.key(packet)
  local data = miax_pearlequities_topofmarket_mach_v1_1_c.conversation.flows[key]
  if data == nil then
    data = { seconds = { last = nil, frames = {} } }
    miax_pearlequities_topofmarket_mach_v1_1_c.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
miax_pearlequities_topofmarket_mach_v1_1_c.conversation.current = nil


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


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Miax PearlEquities TopOfMarket Mach 1.1.c Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Application Protocol: Miax Application Protocol

miax_pearlequities_topofmarket_mach_v1_1_c.application_protocol = {}

-- Size: Application Protocol
miax_pearlequities_topofmarket_mach_v1_1_c.application_protocol.size = 8

-- Display: Application Protocol
miax_pearlequities_topofmarket_mach_v1_1_c.application_protocol.display = function(value)
  return "Application Protocol: "..value
end

-- Dissect: Application Protocol
miax_pearlequities_topofmarket_mach_v1_1_c.application_protocol.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.application_protocol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.application_protocol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.application_protocol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Long: Displayed bid price.

miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_long = {}

-- Size: Bid Price Long
miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_long.size = 8

-- Parse: Bid Price Long
miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_long.parse = TvbRange.le_uint64

-- Display: Bid Price Long
miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_long.display = function(value)
  return "Bid Price Long: "..value
end

-- Translate: Bid Price Long
miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_long.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Bid Price Long
miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_long.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_long.size
  local range = buffer(offset, length)
  local raw = miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_long.parse(range)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_long.translate(raw)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.bid_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Short: Displayed bid price.

miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_short = {}

-- Size: Bid Price Short
miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_short.size = 2

-- Parse: Bid Price Short
miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_short.parse = TvbRange.le_uint

-- Display: Bid Price Short
miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_short.display = function(value)
  return "Bid Price Short: "..value
end

-- Translate: Bid Price Short
miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Price Short
miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_short.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_short.size
  local range = buffer(offset, length)
  local raw = miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_short.parse(range)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_short.translate(raw)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.bid_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Long: Aggregate size in shares at the displayed bid price.

miax_pearlequities_topofmarket_mach_v1_1_c.bid_size_long = {}

-- Size: Bid Size Long
miax_pearlequities_topofmarket_mach_v1_1_c.bid_size_long.size = 4

-- Parse: Bid Size Long
miax_pearlequities_topofmarket_mach_v1_1_c.bid_size_long.parse = TvbRange.le_uint

-- Display: Bid Size Long
miax_pearlequities_topofmarket_mach_v1_1_c.bid_size_long.display = function(value)
  return "Bid Size Long: "..value
end

-- Dissect: Bid Size Long
miax_pearlequities_topofmarket_mach_v1_1_c.bid_size_long.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.bid_size_long.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.bid_size_long.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.bid_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.bid_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Short: Aggregate size in shares at the displayed bid price.

miax_pearlequities_topofmarket_mach_v1_1_c.bid_size_short = {}

-- Size: Bid Size Short
miax_pearlequities_topofmarket_mach_v1_1_c.bid_size_short.size = 2

-- Parse: Bid Size Short
miax_pearlequities_topofmarket_mach_v1_1_c.bid_size_short.parse = TvbRange.le_uint

-- Display: Bid Size Short
miax_pearlequities_topofmarket_mach_v1_1_c.bid_size_short.display = function(value)
  return "Bid Size Short: "..value
end

-- Dissect: Bid Size Short
miax_pearlequities_topofmarket_mach_v1_1_c.bid_size_short.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.bid_size_short.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.bid_size_short.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.bid_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.bid_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Time: Expressed in HH:MM:SS format. Eg: 16:00:00.

miax_pearlequities_topofmarket_mach_v1_1_c.closing_time = {}

-- Size: Closing Time
miax_pearlequities_topofmarket_mach_v1_1_c.closing_time.size = 8

-- Display: Closing Time
miax_pearlequities_topofmarket_mach_v1_1_c.closing_time.display = function(value)
  return "Closing Time: "..value
end

-- Dissect: Closing Time
miax_pearlequities_topofmarket_mach_v1_1_c.closing_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.closing_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.closing_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.closing_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Computer Id: ID issued by MIAX during initial setup

miax_pearlequities_topofmarket_mach_v1_1_c.computer_id = {}

-- Size: Computer Id
miax_pearlequities_topofmarket_mach_v1_1_c.computer_id.size = 8

-- Display: Computer Id
miax_pearlequities_topofmarket_mach_v1_1_c.computer_id.display = function(value)
  return "Computer Id: "..value
end

-- Dissect: Computer Id
miax_pearlequities_topofmarket_mach_v1_1_c.computer_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.computer_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.computer_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.computer_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Correction Number: Trade correction number. Set to zero for new trades. Increments by 1 for each
-- subsequent correction.

miax_pearlequities_topofmarket_mach_v1_1_c.correction_number = {}

-- Size: Correction Number
miax_pearlequities_topofmarket_mach_v1_1_c.correction_number.size = 1

-- Parse: Correction Number
miax_pearlequities_topofmarket_mach_v1_1_c.correction_number.parse = TvbRange.uint

-- Display: Correction Number
miax_pearlequities_topofmarket_mach_v1_1_c.correction_number.display = function(value)
  return "Correction Number: "..value
end

-- Dissect: Correction Number
miax_pearlequities_topofmarket_mach_v1_1_c.correction_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.correction_number.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.correction_number.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.correction_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.correction_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Sequence Number: Sequence number of the last packet to be retransmitted

miax_pearlequities_topofmarket_mach_v1_1_c.end_sequence_number = {}

-- Size: End Sequence Number
miax_pearlequities_topofmarket_mach_v1_1_c.end_sequence_number.size = 8

-- Parse: End Sequence Number
miax_pearlequities_topofmarket_mach_v1_1_c.end_sequence_number.parse = TvbRange.le_uint64

-- Display: End Sequence Number
miax_pearlequities_topofmarket_mach_v1_1_c.end_sequence_number.display = function(value)
  return "End Sequence Number: "..value
end

-- Dissect: End Sequence Number
miax_pearlequities_topofmarket_mach_v1_1_c.end_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.end_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.end_sequence_number.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.end_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.end_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Esesm Packet Length: The length of rest of the packet

miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_length = {}

-- Size: Esesm Packet Length
miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_length.size = 2

-- Parse: Esesm Packet Length
miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_length.parse = TvbRange.le_uint

-- Display: Esesm Packet Length
miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_length.display = function(value)
  return "Esesm Packet Length: "..value
end

-- Dissect: Esesm Packet Length
miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_length.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_length.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_length.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.esesm_packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Esesm Packet Type: ESesM protocol packet type

miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_type = {}

-- Size: Esesm Packet Type
miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_type.size = 1

-- Parse: Esesm Packet Type
miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_type.parse = TvbRange.string

-- Display: Esesm Packet Type
miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_type.labels = {
  ["s"] = "Esesm Packet Type: Sequenced Data Packet (s)",
  ["U"] = "Esesm Packet Type: Unsequenced Data Packet (U)",
  ["l"] = "Esesm Packet Type: Login Request (l)",
  ["r"] = "Esesm Packet Type: Login Response (r)",
  ["c"] = "Esesm Packet Type: Synchronization Complete (c)",
  ["a"] = "Esesm Packet Type: Retransmission Request (a)",
  ["X"] = "Esesm Packet Type: Logout Request (X)",
  ["G"] = "Esesm Packet Type: Goodbye Packet (G)",
  ["u"] = "Esesm Packet Type: Trading Session Update (u)",
  ["0"] = "Esesm Packet Type: Server Heartbeat (0)",
  ["1"] = "Esesm Packet Type: Client Heartbeat (1)",
  ["T"] = "Esesm Packet Type: Test Packet (T)",
}

miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_type.display = function(value)
  return miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_type.labels[value] or "Esesm Packet Type: Unknown("..value..")"
end

-- Dissect: Esesm Packet Type
miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_type.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_type.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.esesm_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Esesm Version: Protocol version

miax_pearlequities_topofmarket_mach_v1_1_c.esesm_version = {}

-- Size: Esesm Version
miax_pearlequities_topofmarket_mach_v1_1_c.esesm_version.size = 5

-- Display: Esesm Version
miax_pearlequities_topofmarket_mach_v1_1_c.esesm_version.display = function(value)
  return "Esesm Version: "..value
end

-- Dissect: Esesm Version
miax_pearlequities_topofmarket_mach_v1_1_c.esesm_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.esesm_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.esesm_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.esesm_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Goodbye Reason: GoodBye Packet Reason

miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_reason = {}

-- Size: Goodbye Reason
miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_reason.size = 1

-- Parse: Goodbye Reason
miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_reason.parse = TvbRange.string

-- Display: Goodbye Reason
miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_reason.labels = {
  ["B"] = "Goodbye Reason: Bad Packet (B)",
  ["L"] = "Goodbye Reason: Timed Out (L)",
  ["A"] = "Goodbye Reason: Application Terminating Connection (A)",
}

miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_reason.display = function(value)
  return miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_reason.labels[value] or "Goodbye Reason: Unknown("..value..")"
end

-- Dissect: Goodbye Reason
miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_reason.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_reason.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.goodbye_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Highest Sequence Number: The highest sequence number the server currently has for the client from
-- the Matching Engine

miax_pearlequities_topofmarket_mach_v1_1_c.highest_sequence_number = {}

-- Size: Highest Sequence Number
miax_pearlequities_topofmarket_mach_v1_1_c.highest_sequence_number.size = 8

-- Parse: Highest Sequence Number
miax_pearlequities_topofmarket_mach_v1_1_c.highest_sequence_number.parse = TvbRange.le_uint64

-- Display: Highest Sequence Number
miax_pearlequities_topofmarket_mach_v1_1_c.highest_sequence_number.display = function(value)
  return "Highest Sequence Number: "..value
end

-- Dissect: Highest Sequence Number
miax_pearlequities_topofmarket_mach_v1_1_c.highest_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.highest_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.highest_sequence_number.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.highest_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.highest_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Login Status

miax_pearlequities_topofmarket_mach_v1_1_c.login_status = {}

-- Size: Login Status
miax_pearlequities_topofmarket_mach_v1_1_c.login_status.size = 1

-- Parse: Login Status
miax_pearlequities_topofmarket_mach_v1_1_c.login_status.parse = TvbRange.string

-- Display: Login Status
miax_pearlequities_topofmarket_mach_v1_1_c.login_status.display = function(value)
  if value == " " then
    return "Login Status: Successful (<whitespace>)"
  end
  if value == "S" then
    return "Login Status: Invalid Trading Session Requested (S)"
  end
  if value == "N" then
    return "Login Status: Invalid Start Sequence Number Requested (N)"
  end
  if value == "U" then
    return "Login Status: No Active Trading Session Exists (U)"
  end
  if value == "X" then
    return "Login Status: Rejected (X)"
  end
  if value == "I" then
    return "Login Status: Incompatible Session Protocol Version (I)"
  end
  if value == "A" then
    return "Login Status: Incompatible Application Protocol Version (A)"
  end
  if value == "C" then
    return "Login Status: Invalid Number Of Matching Engines Specified In Login Request (C)"
  end
  if value == "L" then
    return "Login Status: Request Rejected Because Client Already Logged In (L)"
  end

  return "Login Status: Unknown("..value..")"
end

-- Dissect: Login Status
miax_pearlequities_topofmarket_mach_v1_1_c.login_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.login_status.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.login_status.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.login_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.login_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Logout Reason: Logout Request Reason

miax_pearlequities_topofmarket_mach_v1_1_c.logout_reason = {}

-- Size: Logout Reason
miax_pearlequities_topofmarket_mach_v1_1_c.logout_reason.size = 1

-- Parse: Logout Reason
miax_pearlequities_topofmarket_mach_v1_1_c.logout_reason.parse = TvbRange.string

-- Display: Logout Reason
miax_pearlequities_topofmarket_mach_v1_1_c.logout_reason.display = function(value)
  if value == " " then
    return "Logout Reason: Graceful Logout (<whitespace>)"
  end
  if value == "B" then
    return "Logout Reason: Bad Packet (B)"
  end
  if value == "L" then
    return "Logout Reason: Timed Out (L)"
  end
  if value == "A" then
    return "Logout Reason: Application Terminating Connection (A)"
  end

  return "Logout Reason: Unknown("..value..")"
end

-- Dissect: Logout Reason
miax_pearlequities_topofmarket_mach_v1_1_c.logout_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.logout_reason.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.logout_reason.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.logout_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.logout_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Logout Text: Free form human readable text

miax_pearlequities_topofmarket_mach_v1_1_c.logout_text = {}

-- Display: Logout Text
miax_pearlequities_topofmarket_mach_v1_1_c.logout_text.display = function(value)
  return "Logout Text: "..value
end

-- Dissect runtime sized field: Logout Text
miax_pearlequities_topofmarket_mach_v1_1_c.logout_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.logout_text.display(value, packet, parent, size)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.logout_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Lot Size: Round Lot size in shares.

miax_pearlequities_topofmarket_mach_v1_1_c.lot_size = {}

-- Size: Lot Size
miax_pearlequities_topofmarket_mach_v1_1_c.lot_size.size = 2

-- Parse: Lot Size
miax_pearlequities_topofmarket_mach_v1_1_c.lot_size.parse = TvbRange.le_uint

-- Display: Lot Size
miax_pearlequities_topofmarket_mach_v1_1_c.lot_size.display = function(value)
  return "Lot Size: "..value
end

-- Dissect: Lot Size
miax_pearlequities_topofmarket_mach_v1_1_c.lot_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.lot_size.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.lot_size.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mach Packet Length: Length of the packet

miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_length = {}

-- Size: Mach Packet Length
miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_length.size = 2

-- Parse: Mach Packet Length
miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_length.parse = TvbRange.le_uint

-- Display: Mach Packet Length
miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_length.display = function(value)
  return "Mach Packet Length: "..value
end

-- Dissect: Mach Packet Length
miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_length.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_length.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_length.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.mach_packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mach Packet Type

miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_type = {}

-- Size: Mach Packet Type
miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_type.size = 1

-- Parse: Mach Packet Type
miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_type.parse = TvbRange.uint

-- Display: Mach Packet Type
miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_type.labels = {
  [0] = "Mach Packet Type: Heartbeat (0)",
  [1] = "Mach Packet Type: Start Of Session (1)",
  [2] = "Mach Packet Type: End Of Session (2)",
  [3] = "Mach Packet Type: Application Message (3)",
}

miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_type.display = function(value)
  return miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_type.labels[value] or "Mach Packet Type: Unknown("..value..")"
end

-- Dissect: Mach Packet Type
miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_type.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_type.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.mach_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market State: Current market state.

miax_pearlequities_topofmarket_mach_v1_1_c.market_state = {}

-- Size: Market State
miax_pearlequities_topofmarket_mach_v1_1_c.market_state.size = 1

-- Parse: Market State
miax_pearlequities_topofmarket_mach_v1_1_c.market_state.parse = TvbRange.uint

-- Display: Market State
miax_pearlequities_topofmarket_mach_v1_1_c.market_state.labels = {
  [1] = "Market State: Pre Opening (1)",
  [2] = "Market State: Early Trading Session (2)",
  [3] = "Market State: Regular Trading Session (3)",
  [4] = "Market State: Late Trading Session (4)",
}

miax_pearlequities_topofmarket_mach_v1_1_c.market_state.display = function(value)
  return miax_pearlequities_topofmarket_mach_v1_1_c.market_state.labels[value] or "Market State: Unknown("..value..")"
end

-- Dissect: Market State
miax_pearlequities_topofmarket_mach_v1_1_c.market_state.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.market_state.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.market_state.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.market_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.market_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Matching Engine Id: Matching Engine that originated the packet

miax_pearlequities_topofmarket_mach_v1_1_c.matching_engine_id = {}

-- Size: Matching Engine Id
miax_pearlequities_topofmarket_mach_v1_1_c.matching_engine_id.size = 1

-- Parse: Matching Engine Id
miax_pearlequities_topofmarket_mach_v1_1_c.matching_engine_id.parse = TvbRange.uint

-- Display: Matching Engine Id
miax_pearlequities_topofmarket_mach_v1_1_c.matching_engine_id.display = function(value)
  return "Matching Engine Id: "..value
end

-- Dissect: Matching Engine Id
miax_pearlequities_topofmarket_mach_v1_1_c.matching_engine_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.matching_engine_id.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.matching_engine_id.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.matching_engine_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.matching_engine_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

miax_pearlequities_topofmarket_mach_v1_1_c.message_type = {}

-- Size: Message Type
miax_pearlequities_topofmarket_mach_v1_1_c.message_type.size = 1

-- Parse: Message Type
miax_pearlequities_topofmarket_mach_v1_1_c.message_type.parse = TvbRange.uint

-- Display: Message Type
miax_pearlequities_topofmarket_mach_v1_1_c.message_type.labels = {
  [49] = "Message Type: System Time Message (49)",
  [1] = "Message Type: Symbol Update Message (1)",
  [83] = "Message Type: System State Message (83)",
  [4] = "Message Type: Security Trading Status Notification Message (4)",
  [2] = "Message Type: Compact Top Of Market Best Bid And Offer Message (2)",
  [3] = "Message Type: Wide Top Of Market Best Bid And Offer Message (3)",
  [10] = "Message Type: Last Sale Message (10)",
  [11] = "Message Type: Trade Cancel Message (11)",
}

miax_pearlequities_topofmarket_mach_v1_1_c.message_type.display = function(value)
  return miax_pearlequities_topofmarket_mach_v1_1_c.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
miax_pearlequities_topofmarket_mach_v1_1_c.message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.message_type.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.message_type.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Nanosecond part of Matching Engine time.

miax_pearlequities_topofmarket_mach_v1_1_c.nanoseconds = {}

-- Size: Nanoseconds
miax_pearlequities_topofmarket_mach_v1_1_c.nanoseconds.size = 4

-- Parse: Nanoseconds
miax_pearlequities_topofmarket_mach_v1_1_c.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
miax_pearlequities_topofmarket_mach_v1_1_c.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
miax_pearlequities_topofmarket_mach_v1_1_c.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.nanoseconds.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.nanoseconds.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Matching Engines: Count of all Matching Engines for the exchange

miax_pearlequities_topofmarket_mach_v1_1_c.number_of_matching_engines = {}

-- Size: Number Of Matching Engines
miax_pearlequities_topofmarket_mach_v1_1_c.number_of_matching_engines.size = 1

-- Parse: Number Of Matching Engines
miax_pearlequities_topofmarket_mach_v1_1_c.number_of_matching_engines.parse = TvbRange.uint

-- Display: Number Of Matching Engines
miax_pearlequities_topofmarket_mach_v1_1_c.number_of_matching_engines.display = function(value)
  return "Number Of Matching Engines: "..value
end

-- Dissect: Number Of Matching Engines
miax_pearlequities_topofmarket_mach_v1_1_c.number_of_matching_engines.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.number_of_matching_engines.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.number_of_matching_engines.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.number_of_matching_engines.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.number_of_matching_engines, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price Long: Displayed offer price.

miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_long = {}

-- Size: Offer Price Long
miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_long.size = 8

-- Parse: Offer Price Long
miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_long.parse = TvbRange.le_uint64

-- Display: Offer Price Long
miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_long.display = function(value)
  return "Offer Price Long: "..value
end

-- Translate: Offer Price Long
miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_long.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Offer Price Long
miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_long.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_long.size
  local range = buffer(offset, length)
  local raw = miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_long.parse(range)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_long.translate(raw)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.offer_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price Short: Displayed offer price.

miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_short = {}

-- Size: Offer Price Short
miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_short.size = 2

-- Parse: Offer Price Short
miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_short.parse = TvbRange.le_uint

-- Display: Offer Price Short
miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_short.display = function(value)
  return "Offer Price Short: "..value
end

-- Translate: Offer Price Short
miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Offer Price Short
miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_short.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_short.size
  local range = buffer(offset, length)
  local raw = miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_short.parse(range)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_short.translate(raw)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.offer_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size Long: Aggregate size in shares at the displayed offer price.

miax_pearlequities_topofmarket_mach_v1_1_c.offer_size_long = {}

-- Size: Offer Size Long
miax_pearlequities_topofmarket_mach_v1_1_c.offer_size_long.size = 4

-- Parse: Offer Size Long
miax_pearlequities_topofmarket_mach_v1_1_c.offer_size_long.parse = TvbRange.le_uint

-- Display: Offer Size Long
miax_pearlequities_topofmarket_mach_v1_1_c.offer_size_long.display = function(value)
  return "Offer Size Long: "..value
end

-- Dissect: Offer Size Long
miax_pearlequities_topofmarket_mach_v1_1_c.offer_size_long.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.offer_size_long.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.offer_size_long.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.offer_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.offer_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size Short: Aggregate size in shares at the displayed offer price.

miax_pearlequities_topofmarket_mach_v1_1_c.offer_size_short = {}

-- Size: Offer Size Short
miax_pearlequities_topofmarket_mach_v1_1_c.offer_size_short.size = 2

-- Parse: Offer Size Short
miax_pearlequities_topofmarket_mach_v1_1_c.offer_size_short.parse = TvbRange.le_uint

-- Display: Offer Size Short
miax_pearlequities_topofmarket_mach_v1_1_c.offer_size_short.display = function(value)
  return "Offer Size Short: "..value
end

-- Dissect: Offer Size Short
miax_pearlequities_topofmarket_mach_v1_1_c.offer_size_short.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.offer_size_short.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.offer_size_short.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.offer_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.offer_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Time: Expressed in HH:MM:SS format. Eg: 09:30:00.

miax_pearlequities_topofmarket_mach_v1_1_c.opening_time = {}

-- Size: Opening Time
miax_pearlequities_topofmarket_mach_v1_1_c.opening_time.size = 8

-- Display: Opening Time
miax_pearlequities_topofmarket_mach_v1_1_c.opening_time.display = function(value)
  return "Opening Time: "..value
end

-- Dissect: Opening Time
miax_pearlequities_topofmarket_mach_v1_1_c.opening_time.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.opening_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.opening_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.opening_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Execution price.

miax_pearlequities_topofmarket_mach_v1_1_c.price = {}

-- Size: Price
miax_pearlequities_topofmarket_mach_v1_1_c.price.size = 8

-- Parse: Price
miax_pearlequities_topofmarket_mach_v1_1_c.price.parse = TvbRange.le_uint64

-- Display: Price
miax_pearlequities_topofmarket_mach_v1_1_c.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
miax_pearlequities_topofmarket_mach_v1_1_c.price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Price
miax_pearlequities_topofmarket_mach_v1_1_c.price.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.price.size
  local range = buffer(offset, length)
  local raw = miax_pearlequities_topofmarket_mach_v1_1_c.price.parse(range)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.price.translate(raw)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Market Code: Primary listing exchange code for the security.

miax_pearlequities_topofmarket_mach_v1_1_c.primary_market_code = {}

-- Size: Primary Market Code
miax_pearlequities_topofmarket_mach_v1_1_c.primary_market_code.size = 1

-- Parse: Primary Market Code
miax_pearlequities_topofmarket_mach_v1_1_c.primary_market_code.parse = TvbRange.string

-- Display: Primary Market Code
miax_pearlequities_topofmarket_mach_v1_1_c.primary_market_code.labels = {
  ["A"] = "Primary Market Code: Nyse American (A)",
  ["B"] = "Primary Market Code: Nasdaq Texas (B)",
  ["C"] = "Primary Market Code: Nyse National (C)",
  ["F"] = "Primary Market Code: Texas Stock Exchange (F)",
  ["G"] = "Primary Market Code: 24X Exchange (G)",
  ["H"] = "Primary Market Code: Miax Pearl Equities (H)",
  ["I"] = "Primary Market Code: Nasdaq Ise (I)",
  ["J"] = "Primary Market Code: Cboe Edga Exchange (J)",
  ["K"] = "Primary Market Code: Cboe Edgx Exchange (K)",
  ["L"] = "Primary Market Code: Long Term Stock Exchange (L)",
  ["M"] = "Primary Market Code: Nyse Texas (M)",
  ["N"] = "Primary Market Code: New York Stock Exchange (N)",
  ["P"] = "Primary Market Code: Nyse Arca (P)",
  ["Q"] = "Primary Market Code: Nasdaq (Q)",
  ["U"] = "Primary Market Code: Members Exchange (U)",
  ["V"] = "Primary Market Code: Investors Exchange (V)",
  ["W"] = "Primary Market Code: Cboe Stock Exchange (W)",
  ["X"] = "Primary Market Code: Nasdaq Phlx (X)",
  ["Y"] = "Primary Market Code: Cboe Byx Exchange (Y)",
  ["Z"] = "Primary Market Code: Cboe Bzx Exchange (Z)",
}

miax_pearlequities_topofmarket_mach_v1_1_c.primary_market_code.display = function(value)
  return miax_pearlequities_topofmarket_mach_v1_1_c.primary_market_code.labels[value] or "Primary Market Code: Unknown("..value..")"
end

-- Dissect: Primary Market Code
miax_pearlequities_topofmarket_mach_v1_1_c.primary_market_code.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.primary_market_code.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.primary_market_code.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.primary_market_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.primary_market_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Refresh Message Type: Identifies the data set the firm is requesting a refresh of.

miax_pearlequities_topofmarket_mach_v1_1_c.refresh_message_type = {}

-- Size: Refresh Message Type
miax_pearlequities_topofmarket_mach_v1_1_c.refresh_message_type.size = 1

-- Parse: Refresh Message Type
miax_pearlequities_topofmarket_mach_v1_1_c.refresh_message_type.parse = TvbRange.string

-- Display: Refresh Message Type
miax_pearlequities_topofmarket_mach_v1_1_c.refresh_message_type.labels = {
  ["S"] = "Refresh Message Type: Symbol Update Refresh (S)",
  ["t"] = "Refresh Message Type: Security Trading Status Refresh (t)",
  ["s"] = "Refresh Message Type: System State Refresh (s)",
  ["Q"] = "Refresh Message Type: Top Of Market Refresh (Q)",
}

miax_pearlequities_topofmarket_mach_v1_1_c.refresh_message_type.display = function(value)
  return miax_pearlequities_topofmarket_mach_v1_1_c.refresh_message_type.labels[value] or "Refresh Message Type: Unknown("..value..")"
end

-- Dissect: Refresh Message Type
miax_pearlequities_topofmarket_mach_v1_1_c.refresh_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.refresh_message_type.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.refresh_message_type.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.refresh_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.refresh_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies client requested sequence number for the Matching Engine

miax_pearlequities_topofmarket_mach_v1_1_c.requested_sequence_number = {}

-- Size: Requested Sequence Number
miax_pearlequities_topofmarket_mach_v1_1_c.requested_sequence_number.size = 8

-- Parse: Requested Sequence Number
miax_pearlequities_topofmarket_mach_v1_1_c.requested_sequence_number.parse = TvbRange.le_uint64

-- Display: Requested Sequence Number
miax_pearlequities_topofmarket_mach_v1_1_c.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
miax_pearlequities_topofmarket_mach_v1_1_c.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.requested_sequence_number.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Trading Session Id: Specifies the Matching Engine trading session the client would like
-- to log into, or zero to log into the currently active trading session

miax_pearlequities_topofmarket_mach_v1_1_c.requested_trading_session_id = {}

-- Size: Requested Trading Session Id
miax_pearlequities_topofmarket_mach_v1_1_c.requested_trading_session_id.size = 1

-- Parse: Requested Trading Session Id
miax_pearlequities_topofmarket_mach_v1_1_c.requested_trading_session_id.parse = TvbRange.uint

-- Display: Requested Trading Session Id
miax_pearlequities_topofmarket_mach_v1_1_c.requested_trading_session_id.display = function(value)
  return "Requested Trading Session Id: "..value
end

-- Dissect: Requested Trading Session Id
miax_pearlequities_topofmarket_mach_v1_1_c.requested_trading_session_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.requested_trading_session_id.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.requested_trading_session_id.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.requested_trading_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.requested_trading_session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved for future use.

miax_pearlequities_topofmarket_mach_v1_1_c.reserved_1 = {}

-- Size: Reserved 1
miax_pearlequities_topofmarket_mach_v1_1_c.reserved_1.size = 1

-- Parse: Reserved 1
miax_pearlequities_topofmarket_mach_v1_1_c.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
miax_pearlequities_topofmarket_mach_v1_1_c.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
miax_pearlequities_topofmarket_mach_v1_1_c.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.reserved_1.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.reserved_1.parse(range):tohex(false, " ")
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 1: Reserved for future use.

miax_pearlequities_topofmarket_mach_v1_1_c.second_reserved_1 = {}

-- Size: Second Reserved 1
miax_pearlequities_topofmarket_mach_v1_1_c.second_reserved_1.size = 1

-- Parse: Second Reserved 1
miax_pearlequities_topofmarket_mach_v1_1_c.second_reserved_1.parse = TvbRange.bytes

-- Display: Second Reserved 1
miax_pearlequities_topofmarket_mach_v1_1_c.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
miax_pearlequities_topofmarket_mach_v1_1_c.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.second_reserved_1.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.second_reserved_1.parse(range):tohex(false, " ")
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.second_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.second_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Seconds part of the time that applies to all messages that gets disseminated until this
-- message gets sent again.

miax_pearlequities_topofmarket_mach_v1_1_c.seconds = {}

-- Size: Seconds
miax_pearlequities_topofmarket_mach_v1_1_c.seconds.size = 4

-- Parse: Seconds
miax_pearlequities_topofmarket_mach_v1_1_c.seconds.parse = TvbRange.le_uint

-- Store: Seconds
miax_pearlequities_topofmarket_mach_v1_1_c.seconds.current = nil

-- Generated: Seconds
miax_pearlequities_topofmarket_mach_v1_1_c.seconds.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.seconds
  if miax_pearlequities_topofmarket_mach_v1_1_c.timestamp_format == 3 then field = omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.seconds_utc end
  local seconds = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(seconds)
end

-- Dissect: Seconds
miax_pearlequities_topofmarket_mach_v1_1_c.seconds.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.seconds.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.seconds
  if miax_pearlequities_topofmarket_mach_v1_1_c.timestamp_format == 3 then field = omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Original sequence number from the live feed.

miax_pearlequities_topofmarket_mach_v1_1_c.sequence_number = {}

-- Size: Sequence Number
miax_pearlequities_topofmarket_mach_v1_1_c.sequence_number.size = 8

-- Parse: Sequence Number
miax_pearlequities_topofmarket_mach_v1_1_c.sequence_number.parse = TvbRange.le_uint64

-- Display: Sequence Number
miax_pearlequities_topofmarket_mach_v1_1_c.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
miax_pearlequities_topofmarket_mach_v1_1_c.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.sequence_number.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.sequence_number.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Market-data application message type carried over the ESesM sequenced
-- channel (matches the MACH UDP Message Type byte)

miax_pearlequities_topofmarket_mach_v1_1_c.sequenced_message_type = {}

-- Size: Sequenced Message Type
miax_pearlequities_topofmarket_mach_v1_1_c.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
miax_pearlequities_topofmarket_mach_v1_1_c.sequenced_message_type.parse = TvbRange.uint

-- Display: Sequenced Message Type
miax_pearlequities_topofmarket_mach_v1_1_c.sequenced_message_type.display = function(value)
  return "Sequenced Message Type: "..value
end

-- Dissect: Sequenced Message Type
miax_pearlequities_topofmarket_mach_v1_1_c.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.sequenced_message_type.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: Current trading session identifier.

miax_pearlequities_topofmarket_mach_v1_1_c.session_id = {}

-- Size: Session Id
miax_pearlequities_topofmarket_mach_v1_1_c.session_id.size = 1

-- Parse: Session Id
miax_pearlequities_topofmarket_mach_v1_1_c.session_id.parse = TvbRange.uint

-- Display: Session Id
miax_pearlequities_topofmarket_mach_v1_1_c.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
miax_pearlequities_topofmarket_mach_v1_1_c.session_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.session_id.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.session_id.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Number: The Session this packet was generated from

miax_pearlequities_topofmarket_mach_v1_1_c.session_number = {}

-- Size: Session Number
miax_pearlequities_topofmarket_mach_v1_1_c.session_number.size = 1

-- Parse: Session Number
miax_pearlequities_topofmarket_mach_v1_1_c.session_number.parse = TvbRange.uint

-- Display: Session Number
miax_pearlequities_topofmarket_mach_v1_1_c.session_number.display = function(value)
  return "Session Number: "..value
end

-- Dissect: Session Number
miax_pearlequities_topofmarket_mach_v1_1_c.session_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.session_number.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.session_number.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.session_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.session_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Restriction: Current state of short sale restriction.

miax_pearlequities_topofmarket_mach_v1_1_c.short_sale_restriction = {}

-- Size: Short Sale Restriction
miax_pearlequities_topofmarket_mach_v1_1_c.short_sale_restriction.size = 1

-- Parse: Short Sale Restriction
miax_pearlequities_topofmarket_mach_v1_1_c.short_sale_restriction.parse = TvbRange.string

-- Display: Short Sale Restriction
miax_pearlequities_topofmarket_mach_v1_1_c.short_sale_restriction.labels = {
  ["Y"] = "Short Sale Restriction: Short Sale Restriction Is In Effect (Y)",
  ["N"] = "Short Sale Restriction: Short Sale Restriction Is Not In Effect (N)",
}

miax_pearlequities_topofmarket_mach_v1_1_c.short_sale_restriction.display = function(value)
  return miax_pearlequities_topofmarket_mach_v1_1_c.short_sale_restriction.labels[value] or "Short Sale Restriction: Unknown("..value..")"
end

-- Dissect: Short Sale Restriction
miax_pearlequities_topofmarket_mach_v1_1_c.short_sale_restriction.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.short_sale_restriction.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.short_sale_restriction.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.short_sale_restriction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.short_sale_restriction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size: Number of shares executed.

miax_pearlequities_topofmarket_mach_v1_1_c.size = {}

-- Size: Size
miax_pearlequities_topofmarket_mach_v1_1_c.size.size = 4

-- Parse: Size
miax_pearlequities_topofmarket_mach_v1_1_c.size.parse = TvbRange.le_uint

-- Display: Size
miax_pearlequities_topofmarket_mach_v1_1_c.size.display = function(value)
  return "Size: "..value
end

-- Dissect: Size
miax_pearlequities_topofmarket_mach_v1_1_c.size.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.size.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.size.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Start Sequence Number: Sequence number of the first packet to be retransmitted

miax_pearlequities_topofmarket_mach_v1_1_c.start_sequence_number = {}

-- Size: Start Sequence Number
miax_pearlequities_topofmarket_mach_v1_1_c.start_sequence_number.size = 8

-- Parse: Start Sequence Number
miax_pearlequities_topofmarket_mach_v1_1_c.start_sequence_number.parse = TvbRange.le_uint64

-- Display: Start Sequence Number
miax_pearlequities_topofmarket_mach_v1_1_c.start_sequence_number.display = function(value)
  return "Start Sequence Number: "..value
end

-- Dissect: Start Sequence Number
miax_pearlequities_topofmarket_mach_v1_1_c.start_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.start_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.start_sequence_number.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.start_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.start_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Id: Symbol ID mapped to a given symbol. It is assigned per trading session and is valid
-- for that session.

miax_pearlequities_topofmarket_mach_v1_1_c.symbol_id = {}

-- Size: Symbol Id
miax_pearlequities_topofmarket_mach_v1_1_c.symbol_id.size = 4

-- Parse: Symbol Id
miax_pearlequities_topofmarket_mach_v1_1_c.symbol_id.parse = TvbRange.le_uint

-- Display: Symbol Id
miax_pearlequities_topofmarket_mach_v1_1_c.symbol_id.display = function(value)
  return "Symbol Id: "..value
end

-- Dissect: Symbol Id
miax_pearlequities_topofmarket_mach_v1_1_c.symbol_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.symbol_id.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.symbol_id.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.symbol_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.symbol_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Status: Current state of the system.

miax_pearlequities_topofmarket_mach_v1_1_c.system_status = {}

-- Size: System Status
miax_pearlequities_topofmarket_mach_v1_1_c.system_status.size = 1

-- Parse: System Status
miax_pearlequities_topofmarket_mach_v1_1_c.system_status.parse = TvbRange.string

-- Display: System Status
miax_pearlequities_topofmarket_mach_v1_1_c.system_status.labels = {
  ["S"] = "System Status: Start Of System Hours (S)",
  ["C"] = "System Status: End Of System Hours (C)",
  ["1"] = "System Status: Start Of Test Session (1)",
  ["2"] = "System Status: End Of Test Session (2)",
}

miax_pearlequities_topofmarket_mach_v1_1_c.system_status.display = function(value)
  return miax_pearlequities_topofmarket_mach_v1_1_c.system_status.labels[value] or "System Status: Unknown("..value..")"
end

-- Dissect: System Status
miax_pearlequities_topofmarket_mach_v1_1_c.system_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.system_status.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.system_status.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.system_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.system_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Test Security Indicator: Y - Yes, N - No.

miax_pearlequities_topofmarket_mach_v1_1_c.test_security_indicator = {}

-- Size: Test Security Indicator
miax_pearlequities_topofmarket_mach_v1_1_c.test_security_indicator.size = 1

-- Parse: Test Security Indicator
miax_pearlequities_topofmarket_mach_v1_1_c.test_security_indicator.parse = TvbRange.string

-- Display: Test Security Indicator
miax_pearlequities_topofmarket_mach_v1_1_c.test_security_indicator.labels = {
  ["Y"] = "Test Security Indicator: Yes (Y)",
  ["N"] = "Test Security Indicator: No (N)",
}

miax_pearlequities_topofmarket_mach_v1_1_c.test_security_indicator.display = function(value)
  return miax_pearlequities_topofmarket_mach_v1_1_c.test_security_indicator.labels[value] or "Test Security Indicator: Unknown("..value..")"
end

-- Dissect: Test Security Indicator
miax_pearlequities_topofmarket_mach_v1_1_c.test_security_indicator.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.test_security_indicator.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.test_security_indicator.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.test_security_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.test_security_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Test Text: Free form human readable text

miax_pearlequities_topofmarket_mach_v1_1_c.test_text = {}

-- Display: Test Text
miax_pearlequities_topofmarket_mach_v1_1_c.test_text.display = function(value)
  return "Test Text: "..value
end

-- Dissect runtime sized field: Test Text
miax_pearlequities_topofmarket_mach_v1_1_c.test_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.test_text.display(value, packet, parent, size)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.test_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Ticker Symbol: Ticker symbol for the security in NASDAQ Integrated Platform format.

miax_pearlequities_topofmarket_mach_v1_1_c.ticker_symbol = {}

-- Size: Ticker Symbol
miax_pearlequities_topofmarket_mach_v1_1_c.ticker_symbol.size = 11

-- Display: Ticker Symbol
miax_pearlequities_topofmarket_mach_v1_1_c.ticker_symbol.display = function(value)
  return "Ticker Symbol: "..value
end

-- Dissect: Ticker Symbol
miax_pearlequities_topofmarket_mach_v1_1_c.ticker_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.ticker_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.ticker_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.ticker_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- To M Version: Eg: ToM1.0.

miax_pearlequities_topofmarket_mach_v1_1_c.to_m_version = {}

-- Size: To M Version
miax_pearlequities_topofmarket_mach_v1_1_c.to_m_version.size = 8

-- Display: To M Version
miax_pearlequities_topofmarket_mach_v1_1_c.to_m_version.display = function(value)
  return "To M Version: "..value
end

-- Dissect: To M Version
miax_pearlequities_topofmarket_mach_v1_1_c.to_m_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.to_m_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.to_m_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.to_m_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: Unique ID assigned by the Matching Engine.

miax_pearlequities_topofmarket_mach_v1_1_c.trade_id = {}

-- Size: Trade Id
miax_pearlequities_topofmarket_mach_v1_1_c.trade_id.size = 8

-- Parse: Trade Id
miax_pearlequities_topofmarket_mach_v1_1_c.trade_id.parse = TvbRange.le_uint64

-- Display: Trade Id
miax_pearlequities_topofmarket_mach_v1_1_c.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
miax_pearlequities_topofmarket_mach_v1_1_c.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.trade_id.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.trade_id.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session Id: The current trading session ID of the corresponding Matching Engine

miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_id = {}

-- Size: Trading Session Id
miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_id.size = 1

-- Parse: Trading Session Id
miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_id.parse = TvbRange.uint

-- Display: Trading Session Id
miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_id.display = function(value)
  return "Trading Session Id: "..value
end

-- Dissect: Trading Session Id
miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_id.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_id.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.trading_session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: Current trading status of the security.

miax_pearlequities_topofmarket_mach_v1_1_c.trading_status = {}

-- Size: Trading Status
miax_pearlequities_topofmarket_mach_v1_1_c.trading_status.size = 1

-- Parse: Trading Status
miax_pearlequities_topofmarket_mach_v1_1_c.trading_status.parse = TvbRange.uint

-- Display: Trading Status
miax_pearlequities_topofmarket_mach_v1_1_c.trading_status.labels = {
  [1] = "Trading Status: Pre Open (1)",
  [2] = "Trading Status: Trading (2)",
  [3] = "Trading Status: Halt (3)",
  [4] = "Trading Status: Operational Halt (4)",
  [5] = "Trading Status: Closed (5)",
}

miax_pearlequities_topofmarket_mach_v1_1_c.trading_status.display = function(value)
  return miax_pearlequities_topofmarket_mach_v1_1_c.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
miax_pearlequities_topofmarket_mach_v1_1_c.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.trading_status.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.trading_status.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Market-data Refresh request/response discriminator carried over the
-- ESesM unsequenced channel (Request Type R, Response Type r, End of Refresh E)

miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_message_type.labels = {
  ["R"] = "Unsequenced Message Type: Refresh Request Message (R)",
  ["r"] = "Unsequenced Message Type: Refresh Response Message (r)",
  ["E"] = "Unsequenced Message Type: End Of Refresh Notification Message (E)",
}

miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_message_type.display = function(value)
  return miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_message_type.labels[value] or "Unsequenced Message Type: Unknown("..value..")"
end

-- Dissect: Unsequenced Message Type
miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_message_type.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: issued by MIAX during initial setup

miax_pearlequities_topofmarket_mach_v1_1_c.username = {}

-- Size: Username
miax_pearlequities_topofmarket_mach_v1_1_c.username.size = 5

-- Display: Username
miax_pearlequities_topofmarket_mach_v1_1_c.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
miax_pearlequities_topofmarket_mach_v1_1_c.username.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

miax_pearlequities_topofmarket_mach_v1_1_c.timestamp = {}

-- Translate: Timestamp
miax_pearlequities_topofmarket_mach_v1_1_c.timestamp.translate = function(nanoseconds, stored_seconds)
  return UInt64.new(stored_seconds) * 1000000000 + nanoseconds
end

-- Display: Timestamp
miax_pearlequities_topofmarket_mach_v1_1_c.timestamp.display = function(nanoseconds, stored_seconds)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_seconds + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  local format = miax_pearlequities_topofmarket_mach_v1_1_c.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
miax_pearlequities_topofmarket_mach_v1_1_c.timestamp.composite = function(buffer, offset, stored_seconds, packet, parent)
  local length = miax_pearlequities_topofmarket_mach_v1_1_c.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:le_uint()
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.timestamp.translate(nanoseconds, stored_seconds)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.timestamp.display(nanoseconds, stored_seconds, packet)
  parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.timestamp, range, value, display)

  miax_pearlequities_topofmarket_mach_v1_1_c.seconds.generated(stored_seconds, range, packet, parent)

  display = miax_pearlequities_topofmarket_mach_v1_1_c.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
miax_pearlequities_topofmarket_mach_v1_1_c.timestamp.dissect = function(buffer, offset, packet, parent)
  if miax_pearlequities_topofmarket_mach_v1_1_c.timestamp_format ~= 0 then
    local stored_seconds = miax_pearlequities_topofmarket_mach_v1_1_c.seconds.current

    if stored_seconds ~= nil then
      return miax_pearlequities_topofmarket_mach_v1_1_c.timestamp.composite(buffer, offset, stored_seconds, packet, parent)
    end
  end

  return miax_pearlequities_topofmarket_mach_v1_1_c.nanoseconds.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Miax PearlEquities TopOfMarket Mach 1.1.c
-----------------------------------------------------------------------

-- ***********************************************************************
-- Test Packet: Test packets are intended to provide human readable text that may aid in debugging
-- problems

miax_pearlequities_topofmarket_mach_v1_1_c.test_packet = {}

-- Calculate size of: Test Packet
miax_pearlequities_topofmarket_mach_v1_1_c.test_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Test Text
  local esesm_packet_length = buffer(offset + index - 3, 2):le_uint()
  index = index + esesm_packet_length - 1

  return index
end

-- Display: Test Packet
miax_pearlequities_topofmarket_mach_v1_1_c.test_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Test Packet
miax_pearlequities_topofmarket_mach_v1_1_c.test_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Esesm Packet Length
  local esesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Test Text
  local size_of_test_text = esesm_packet_length - 1

  -- Test Text: 0 Byte Ascii String
  index, test_text = miax_pearlequities_topofmarket_mach_v1_1_c.test_text.dissect(buffer, index, packet, parent, size_of_test_text)

  return index
end

-- Dissect: Test Packet
miax_pearlequities_topofmarket_mach_v1_1_c.test_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.test_packet, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.test_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.test_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.test_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Heartbeat: The ESesM client sends a Client Heartbeat packet anytime more than 1 second
-- passes where no data has been sent to the server

miax_pearlequities_topofmarket_mach_v1_1_c.client_heartbeat = {}

-- Display: Client Heartbeat
miax_pearlequities_topofmarket_mach_v1_1_c.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
miax_pearlequities_topofmarket_mach_v1_1_c.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat: The ESesM server sends a Server Heartbeat packet anytime more than 1 second
-- passes where no data has been sent to the client

miax_pearlequities_topofmarket_mach_v1_1_c.server_heartbeat = {}

-- Display: Server Heartbeat
miax_pearlequities_topofmarket_mach_v1_1_c.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
miax_pearlequities_topofmarket_mach_v1_1_c.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Trading Session Update: The ESesM server sends a Trading Session Update packet to inform the
-- client that a new trading session is starting on the specified Matching Engine

miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_update = {}

-- Size: Trading Session Update
miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_update.size =
  miax_pearlequities_topofmarket_mach_v1_1_c.matching_engine_id.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_id.size

-- Display: Trading Session Update
miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_update.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Session Update
miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_update.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Matching Engine Id: 1 Byte Unsigned Fixed Width Integer
  index, matching_engine_id = miax_pearlequities_topofmarket_mach_v1_1_c.matching_engine_id.dissect(buffer, index, packet, parent)

  -- Trading Session Id: 1 Byte Unsigned Fixed Width Integer
  index, trading_session_id = miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Session Update
miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_update.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.trading_session_update, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_update.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_update.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_update.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Goodbye Packet: The server may send a GoodBye packet to inform the client a reason for
-- termination of the connection just before it terminates the connection

miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_packet = {}

-- Calculate size of: Goodbye Packet
miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_packet.size = function(buffer, offset)
  local index = 0

  index = index + miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_reason.size

  -- Parse runtime size of: Logout Text
  local esesm_packet_length = buffer(offset + index - 4, 2):le_uint()
  index = index + esesm_packet_length - 2

  return index
end

-- Display: Goodbye Packet
miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Goodbye Packet
miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Goodbye Reason: 1 Byte Ascii String Enum with 3 values
  index, goodbye_reason = miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_reason.dissect(buffer, index, packet, parent)

  -- Dependency element: Esesm Packet Length
  local esesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Logout Text
  local size_of_logout_text = esesm_packet_length - 2

  -- Logout Text: 0 Byte Ascii String
  index, logout_text = miax_pearlequities_topofmarket_mach_v1_1_c.logout_text.dissect(buffer, index, packet, parent, size_of_logout_text)

  return index
end

-- Dissect: Goodbye Packet
miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.goodbye_packet, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Request: The client may send a Logout request packet to request the connection be
-- terminated

miax_pearlequities_topofmarket_mach_v1_1_c.logout_request = {}

-- Calculate size of: Logout Request
miax_pearlequities_topofmarket_mach_v1_1_c.logout_request.size = function(buffer, offset)
  local index = 0

  index = index + miax_pearlequities_topofmarket_mach_v1_1_c.logout_reason.size

  -- Parse runtime size of: Logout Text
  local esesm_packet_length = buffer(offset + index - 4, 2):le_uint()
  index = index + esesm_packet_length - 2

  return index
end

-- Display: Logout Request
miax_pearlequities_topofmarket_mach_v1_1_c.logout_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Request
miax_pearlequities_topofmarket_mach_v1_1_c.logout_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logout Reason: 1 Byte Ascii String Enum with 4 values
  index, logout_reason = miax_pearlequities_topofmarket_mach_v1_1_c.logout_reason.dissect(buffer, index, packet, parent)

  -- Dependency element: Esesm Packet Length
  local esesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Logout Text
  local size_of_logout_text = esesm_packet_length - 2

  -- Logout Text: 0 Byte Ascii String
  index, logout_text = miax_pearlequities_topofmarket_mach_v1_1_c.logout_text.dissect(buffer, index, packet, parent, size_of_logout_text)

  return index
end

-- Dissect: Logout Request
miax_pearlequities_topofmarket_mach_v1_1_c.logout_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.logout_request, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.logout_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.logout_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.logout_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Retransmission Request: The ESesM client uses this packet to request a retransmission server to
-- retransmit a range of packets

miax_pearlequities_topofmarket_mach_v1_1_c.retransmission_request = {}

-- Size: Retransmission Request
miax_pearlequities_topofmarket_mach_v1_1_c.retransmission_request.size =
  miax_pearlequities_topofmarket_mach_v1_1_c.start_sequence_number.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.end_sequence_number.size

-- Display: Retransmission Request
miax_pearlequities_topofmarket_mach_v1_1_c.retransmission_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request
miax_pearlequities_topofmarket_mach_v1_1_c.retransmission_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, start_sequence_number = miax_pearlequities_topofmarket_mach_v1_1_c.start_sequence_number.dissect(buffer, index, packet, parent)

  -- End Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, end_sequence_number = miax_pearlequities_topofmarket_mach_v1_1_c.end_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request
miax_pearlequities_topofmarket_mach_v1_1_c.retransmission_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.retransmission_request, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.retransmission_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.retransmission_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.retransmission_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Synchronization Complete: The ESesM server sends a Synchronization complete packet when it is
-- done replaying all the old packets and is ready to start sending new packets from the Matching
-- Engine

miax_pearlequities_topofmarket_mach_v1_1_c.synchronization_complete = {}

-- Size: Synchronization Complete
miax_pearlequities_topofmarket_mach_v1_1_c.synchronization_complete.size =
  miax_pearlequities_topofmarket_mach_v1_1_c.matching_engine_id.size

-- Display: Synchronization Complete
miax_pearlequities_topofmarket_mach_v1_1_c.synchronization_complete.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Synchronization Complete
miax_pearlequities_topofmarket_mach_v1_1_c.synchronization_complete.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Matching Engine Id: 1 Byte Unsigned Fixed Width Integer
  index, matching_engine_id = miax_pearlequities_topofmarket_mach_v1_1_c.matching_engine_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Synchronization Complete
miax_pearlequities_topofmarket_mach_v1_1_c.synchronization_complete.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.synchronization_complete, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.synchronization_complete.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.synchronization_complete.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.synchronization_complete.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Matching Engine: The login status, trading session and highest sequence number of one
-- matching engine, repeated once for each the login response counts

miax_pearlequities_topofmarket_mach_v1_1_c.login_matching_engine = {}

-- Size: Login Matching Engine
miax_pearlequities_topofmarket_mach_v1_1_c.login_matching_engine.size =
  miax_pearlequities_topofmarket_mach_v1_1_c.login_status.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_id.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.highest_sequence_number.size

-- Display: Login Matching Engine
miax_pearlequities_topofmarket_mach_v1_1_c.login_matching_engine.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Matching Engine
miax_pearlequities_topofmarket_mach_v1_1_c.login_matching_engine.fields = function(buffer, offset, packet, parent, login_matching_engine_index)
  local index = offset

  -- Implicit Login Matching Engine Index
  if login_matching_engine_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.login_matching_engine_index, login_matching_engine_index)
    tree.set_generated(iteration)
  end

  -- Login Status: 1 Byte Ascii String Enum with 9 values
  index, login_status = miax_pearlequities_topofmarket_mach_v1_1_c.login_status.dissect(buffer, index, packet, parent)

  -- Trading Session Id: 1 Byte Unsigned Fixed Width Integer
  index, trading_session_id = miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_id.dissect(buffer, index, packet, parent)

  -- Highest Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, highest_sequence_number = miax_pearlequities_topofmarket_mach_v1_1_c.highest_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Matching Engine
miax_pearlequities_topofmarket_mach_v1_1_c.login_matching_engine.dissect = function(buffer, offset, packet, parent, login_matching_engine_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.login_matching_engine, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.login_matching_engine.fields(buffer, offset, packet, parent, login_matching_engine_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.login_matching_engine.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.login_matching_engine.fields(buffer, offset, packet, parent, login_matching_engine_index)
  end
end

-- ***********************************************************************
-- Login Response: The ESesM server sends a Login response packet in response to a Login request
-- packet from the client

miax_pearlequities_topofmarket_mach_v1_1_c.login_response = {}

-- Calculate size of: Login Response
miax_pearlequities_topofmarket_mach_v1_1_c.login_response.size = function(buffer, offset)
  local index = 0

  index = index + miax_pearlequities_topofmarket_mach_v1_1_c.number_of_matching_engines.size

  -- Calculate field size from count
  local login_matching_engine_count = buffer(offset + index - 1, 1):uint()
  index = index + login_matching_engine_count * 10

  return index
end

-- Display: Login Response
miax_pearlequities_topofmarket_mach_v1_1_c.login_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response
miax_pearlequities_topofmarket_mach_v1_1_c.login_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Matching Engines: 1 Byte Unsigned Fixed Width Integer
  index, number_of_matching_engines = miax_pearlequities_topofmarket_mach_v1_1_c.number_of_matching_engines.dissect(buffer, index, packet, parent)

  -- Repeating: Login Matching Engine
  for login_matching_engine_index = 1, number_of_matching_engines do
    index, login_matching_engine = miax_pearlequities_topofmarket_mach_v1_1_c.login_matching_engine.dissect(buffer, index, packet, parent, login_matching_engine_index)
  end

  return index
end

-- Dissect: Login Response
miax_pearlequities_topofmarket_mach_v1_1_c.login_response.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.login_response, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.login_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.login_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.login_response.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Requested Matching Engine: The trading session and sequence number the client asks of one
-- matching engine, repeated once for each the login request counts

miax_pearlequities_topofmarket_mach_v1_1_c.requested_matching_engine = {}

-- Size: Requested Matching Engine
miax_pearlequities_topofmarket_mach_v1_1_c.requested_matching_engine.size =
  miax_pearlequities_topofmarket_mach_v1_1_c.requested_trading_session_id.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.requested_sequence_number.size

-- Display: Requested Matching Engine
miax_pearlequities_topofmarket_mach_v1_1_c.requested_matching_engine.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Requested Matching Engine
miax_pearlequities_topofmarket_mach_v1_1_c.requested_matching_engine.fields = function(buffer, offset, packet, parent, requested_matching_engine_index)
  local index = offset

  -- Implicit Requested Matching Engine Index
  if requested_matching_engine_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.requested_matching_engine_index, requested_matching_engine_index)
    tree.set_generated(iteration)
  end

  -- Requested Trading Session Id: 1 Byte Unsigned Fixed Width Integer
  index, requested_trading_session_id = miax_pearlequities_topofmarket_mach_v1_1_c.requested_trading_session_id.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, requested_sequence_number = miax_pearlequities_topofmarket_mach_v1_1_c.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Requested Matching Engine
miax_pearlequities_topofmarket_mach_v1_1_c.requested_matching_engine.dissect = function(buffer, offset, packet, parent, requested_matching_engine_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.requested_matching_engine, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.requested_matching_engine.fields(buffer, offset, packet, parent, requested_matching_engine_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.requested_matching_engine.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.requested_matching_engine.fields(buffer, offset, packet, parent, requested_matching_engine_index)
  end
end

-- ***********************************************************************
-- Login Request: The ESesM client must send a Login request packet immediately upon establishing a
-- new TCP/IP socket connection to the server

miax_pearlequities_topofmarket_mach_v1_1_c.login_request = {}

-- Calculate size of: Login Request
miax_pearlequities_topofmarket_mach_v1_1_c.login_request.size = function(buffer, offset)
  local index = 0

  index = index + miax_pearlequities_topofmarket_mach_v1_1_c.esesm_version.size

  index = index + miax_pearlequities_topofmarket_mach_v1_1_c.username.size

  index = index + miax_pearlequities_topofmarket_mach_v1_1_c.computer_id.size

  index = index + miax_pearlequities_topofmarket_mach_v1_1_c.application_protocol.size

  index = index + miax_pearlequities_topofmarket_mach_v1_1_c.number_of_matching_engines.size

  -- Calculate field size from count
  local requested_matching_engine_count = buffer(offset + index - 1, 1):uint()
  index = index + requested_matching_engine_count * 9

  return index
end

-- Display: Login Request
miax_pearlequities_topofmarket_mach_v1_1_c.login_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request
miax_pearlequities_topofmarket_mach_v1_1_c.login_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Esesm Version: 5 Byte Ascii String
  index, esesm_version = miax_pearlequities_topofmarket_mach_v1_1_c.esesm_version.dissect(buffer, index, packet, parent)

  -- Username: 5 Byte Ascii String
  index, username = miax_pearlequities_topofmarket_mach_v1_1_c.username.dissect(buffer, index, packet, parent)

  -- Computer Id: 8 Byte Ascii String
  index, computer_id = miax_pearlequities_topofmarket_mach_v1_1_c.computer_id.dissect(buffer, index, packet, parent)

  -- Application Protocol: 8 Byte Ascii String
  index, application_protocol = miax_pearlequities_topofmarket_mach_v1_1_c.application_protocol.dissect(buffer, index, packet, parent)

  -- Number Of Matching Engines: 1 Byte Unsigned Fixed Width Integer
  index, number_of_matching_engines = miax_pearlequities_topofmarket_mach_v1_1_c.number_of_matching_engines.dissect(buffer, index, packet, parent)

  -- Repeating: Requested Matching Engine
  for requested_matching_engine_index = 1, number_of_matching_engines do
    index, requested_matching_engine = miax_pearlequities_topofmarket_mach_v1_1_c.requested_matching_engine.dissect(buffer, index, packet, parent, requested_matching_engine_index)
  end

  return index
end

-- Dissect: Login Request
miax_pearlequities_topofmarket_mach_v1_1_c.login_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.login_request, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.login_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.login_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.login_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Refresh Notification Message: Sent by MIAX Pearl Equities over the ToM Retransmission
-- Interface (ESeSM Unsequenced Data Packet) when the refresh response is complete.

miax_pearlequities_topofmarket_mach_v1_1_c.end_of_refresh_notification_message = {}

-- Size: End Of Refresh Notification Message
miax_pearlequities_topofmarket_mach_v1_1_c.end_of_refresh_notification_message.size =
  miax_pearlequities_topofmarket_mach_v1_1_c.refresh_message_type.size

-- Display: End Of Refresh Notification Message
miax_pearlequities_topofmarket_mach_v1_1_c.end_of_refresh_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Refresh Notification Message
miax_pearlequities_topofmarket_mach_v1_1_c.end_of_refresh_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Refresh Message Type: Alphanumeric
  index, refresh_message_type = miax_pearlequities_topofmarket_mach_v1_1_c.refresh_message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Refresh Notification Message
miax_pearlequities_topofmarket_mach_v1_1_c.end_of_refresh_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.end_of_refresh_notification_message, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.end_of_refresh_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.end_of_refresh_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.end_of_refresh_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Refresh Response Message: Sent by MIAX Pearl Equities over the ToM Retransmission Interface
-- (ESeSM Unsequenced Data Packet) carrying one Application Message that satisfies a previous
-- Refresh Request.

miax_pearlequities_topofmarket_mach_v1_1_c.refresh_response_message = {}

-- Size: Refresh Response Message
miax_pearlequities_topofmarket_mach_v1_1_c.refresh_response_message.size =
  miax_pearlequities_topofmarket_mach_v1_1_c.sequence_number.size

-- Display: Refresh Response Message
miax_pearlequities_topofmarket_mach_v1_1_c.refresh_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Response Message
miax_pearlequities_topofmarket_mach_v1_1_c.refresh_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: BinaryU
  index, sequence_number = miax_pearlequities_topofmarket_mach_v1_1_c.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Refresh Response Message
miax_pearlequities_topofmarket_mach_v1_1_c.refresh_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.refresh_response_message, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.refresh_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.refresh_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.refresh_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Refresh Request Message: Sent by the firm over the ToM Retransmission Interface (ESeSM
-- Unsequenced Data Packet) to request a Last Value Refresh of a particular data set identified by
-- Refresh Message Type.

miax_pearlequities_topofmarket_mach_v1_1_c.refresh_request_message = {}

-- Size: Refresh Request Message
miax_pearlequities_topofmarket_mach_v1_1_c.refresh_request_message.size =
  miax_pearlequities_topofmarket_mach_v1_1_c.refresh_message_type.size

-- Display: Refresh Request Message
miax_pearlequities_topofmarket_mach_v1_1_c.refresh_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Request Message
miax_pearlequities_topofmarket_mach_v1_1_c.refresh_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Refresh Message Type: Alphanumeric
  index, refresh_message_type = miax_pearlequities_topofmarket_mach_v1_1_c.refresh_message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Refresh Request Message
miax_pearlequities_topofmarket_mach_v1_1_c.refresh_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.refresh_request_message, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.refresh_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.refresh_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.refresh_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unsequenced Message: Branch

miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_message = {}

-- Dispatch: Unsequenced Message
miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_message.dispatch = {
  ["R"] = miax_pearlequities_topofmarket_mach_v1_1_c.refresh_request_message.dissect,
  ["r"] = miax_pearlequities_topofmarket_mach_v1_1_c.refresh_response_message.dissect,
  ["E"] = miax_pearlequities_topofmarket_mach_v1_1_c.end_of_refresh_notification_message.dissect,
}

-- Dissect: Unsequenced Message
miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_message.dissect = function(buffer, offset, packet, parent, unsequenced_message_type)
  local dissect = miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_message.dispatch[unsequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: Each unsequenced data packet carries one unsequenced message from the
-- higher-lever protocol

miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Esesm Packet Length
  local esesm_packet_length = buffer(offset - 3, 2):le_uint()

  return esesm_packet_length - 1
end

-- Display: Unsequenced Data Packet
miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String Enum with 3 values
  index, unsequenced_message_type = miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Unsequenced Message: Runtime Type with 3 branches
  index = miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_message.dissect(buffer, index, packet, parent, unsequenced_message_type)

  return index
end

-- Dissect: Unsequenced Data Packet
miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Sequenced Data Packet: The ESesM server uses Sequenced data packets to send all messages that
-- must be recoverable by the client in case of a connection loss

miax_pearlequities_topofmarket_mach_v1_1_c.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
miax_pearlequities_topofmarket_mach_v1_1_c.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Esesm Packet Length
  local esesm_packet_length = buffer(offset - 3, 2):le_uint()

  return esesm_packet_length - 1
end

-- Display: Sequenced Data Packet
miax_pearlequities_topofmarket_mach_v1_1_c.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
miax_pearlequities_topofmarket_mach_v1_1_c.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Sequence Number: BinaryU
  index, sequence_number = miax_pearlequities_topofmarket_mach_v1_1_c.sequence_number.dissect(buffer, index, packet, parent)

  -- Matching Engine Id: 1 Byte Unsigned Fixed Width Integer
  index, matching_engine_id = miax_pearlequities_topofmarket_mach_v1_1_c.matching_engine_id.dissect(buffer, index, packet, parent)

  -- Sequenced Message Type: 1 Byte Unsigned Fixed Width Integer
  index, sequenced_message_type = miax_pearlequities_topofmarket_mach_v1_1_c.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message
  index, sequenced_message = miax_pearlequities_topofmarket_mach_v1_1_c.sequenced_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequenced Data Packet
miax_pearlequities_topofmarket_mach_v1_1_c.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = miax_pearlequities_topofmarket_mach_v1_1_c.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.sequenced_data_packet, buffer(offset, 0))
    local current = miax_pearlequities_topofmarket_mach_v1_1_c.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_pearlequities_topofmarket_mach_v1_1_c.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Esesm Payload: Branch

miax_pearlequities_topofmarket_mach_v1_1_c.esesm_payload = {}

-- Dispatch: Esesm Payload
miax_pearlequities_topofmarket_mach_v1_1_c.esesm_payload.dispatch = {
  ["s"] = miax_pearlequities_topofmarket_mach_v1_1_c.sequenced_data_packet.dissect,
  ["U"] = miax_pearlequities_topofmarket_mach_v1_1_c.unsequenced_data_packet.dissect,
  ["l"] = miax_pearlequities_topofmarket_mach_v1_1_c.login_request.dissect,
  ["r"] = miax_pearlequities_topofmarket_mach_v1_1_c.login_response.dissect,
  ["c"] = miax_pearlequities_topofmarket_mach_v1_1_c.synchronization_complete.dissect,
  ["a"] = miax_pearlequities_topofmarket_mach_v1_1_c.retransmission_request.dissect,
  ["X"] = miax_pearlequities_topofmarket_mach_v1_1_c.logout_request.dissect,
  ["G"] = miax_pearlequities_topofmarket_mach_v1_1_c.goodbye_packet.dissect,
  ["u"] = miax_pearlequities_topofmarket_mach_v1_1_c.trading_session_update.dissect,
  ["0"] = miax_pearlequities_topofmarket_mach_v1_1_c.server_heartbeat.dissect,
  ["1"] = miax_pearlequities_topofmarket_mach_v1_1_c.client_heartbeat.dissect,
  ["T"] = miax_pearlequities_topofmarket_mach_v1_1_c.test_packet.dissect,
}

-- Dissect: Esesm Payload
miax_pearlequities_topofmarket_mach_v1_1_c.esesm_payload.dissect = function(buffer, offset, packet, parent, esesm_packet_type)
  local dissect = miax_pearlequities_topofmarket_mach_v1_1_c.esesm_payload.dispatch[esesm_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Esesm Packet Header

miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_header = {}

-- Size: Esesm Packet Header
miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_header.size =
  miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_length.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_type.size

-- Display: Esesm Packet Header
miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Esesm Packet Header
miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Esesm Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, esesm_packet_length = miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_length.dissect(buffer, index, packet, parent)

  -- Esesm Packet Type: Alphanumeric
  index, esesm_packet_type = miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Esesm Packet Header
miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.esesm_packet_header, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Esesm Tcp Packet

miax_pearlequities_topofmarket_mach_v1_1_c.esesm_tcp_packet = {}

-- Display: Esesm Tcp Packet
miax_pearlequities_topofmarket_mach_v1_1_c.esesm_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Esesm Tcp Packet
miax_pearlequities_topofmarket_mach_v1_1_c.esesm_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_esesm_tcp_packet)
  local index = offset

  -- Esesm Packet Header: Struct of 2 fields
  index, esesm_packet_header = miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Esesm Packet Type
  local esesm_packet_type = buffer(index - 1, 1):string()

  -- Esesm Payload: Runtime Type with 12 branches
  index = miax_pearlequities_topofmarket_mach_v1_1_c.esesm_payload.dissect(buffer, index, packet, parent, esesm_packet_type)

  return index
end

-- Dissect: Esesm Tcp Packet
miax_pearlequities_topofmarket_mach_v1_1_c.esesm_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_esesm_tcp_packet)
  local index = offset + size_of_esesm_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.esesm_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(miax_pearlequities_topofmarket_mach_v1_1_c.esesm_tcp_packet.fields, bounded, offset, packet, parent, size_of_esesm_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.experts.undecoded, "Esesm Tcp Packet does not decode within its "..size_of_esesm_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_pearlequities_topofmarket_mach_v1_1_c.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Esesm Tcp Packet reads "..(failure - offset).." of its "..size_of_esesm_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_esesm_tcp_packet)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.esesm_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_pearlequities_topofmarket_mach_v1_1_c.esesm_tcp_packet.fields, bounded, offset, packet, parent, size_of_esesm_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.experts.undecoded, "Esesm Tcp Packet does not decode within its "..size_of_esesm_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_pearlequities_topofmarket_mach_v1_1_c.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Esesm Tcp Packet reads "..(failure - offset).." of its "..size_of_esesm_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Esesm Tcp Packet
local esesm_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):le_uint() + 2

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Tcp Packet: ESesM Packet

miax_pearlequities_topofmarket_mach_v1_1_c.tcp_packet = {}

-- Verify required size of Tcp packet
miax_pearlequities_topofmarket_mach_v1_1_c.tcp_packet.requiredsize = function(buffer)
  return buffer:len() >= miax_pearlequities_topofmarket_mach_v1_1_c.esesm_packet_header.size
end

-- Dissect Tcp Packet
miax_pearlequities_topofmarket_mach_v1_1_c.tcp_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Esesm Tcp Packet
  local end_of_payload = buffer:len()

  -- Esesm Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_esesm_tcp_packet = esesm_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_esesm_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_miax_pearlequities_topofmarket_mach_v1_1_c.experts.esesm_packet_length_too_small, "Esesm Tcp Packet of "..size_of_esesm_tcp_packet.." bytes ends inside its Esesm Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_esesm_tcp_packet):tvb()
      index = miax_pearlequities_topofmarket_mach_v1_1_c.esesm_tcp_packet.dissect(frame, index, packet, parent, size_of_esesm_tcp_packet)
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
-- Trade Cancel Message: This is the message format that will be used to disseminate cancelled
-- trades that are resulting from Trade Cancellations on MIAX Pearl Equities during the current
-- trading session.

miax_pearlequities_topofmarket_mach_v1_1_c.trade_cancel_message = {}

-- Size: Trade Cancel Message
miax_pearlequities_topofmarket_mach_v1_1_c.trade_cancel_message.size =
  miax_pearlequities_topofmarket_mach_v1_1_c.nanoseconds.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.symbol_id.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.trade_id.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.correction_number.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.price.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.size.size

-- Display: Trade Cancel Message
miax_pearlequities_topofmarket_mach_v1_1_c.trade_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Message
miax_pearlequities_topofmarket_mach_v1_1_c.trade_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearlequities_topofmarket_mach_v1_1_c.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Id: BinaryU
  index, symbol_id = miax_pearlequities_topofmarket_mach_v1_1_c.symbol_id.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_pearlequities_topofmarket_mach_v1_1_c.trade_id.dissect(buffer, index, packet, parent)

  -- Correction Number: BinaryU
  index, correction_number = miax_pearlequities_topofmarket_mach_v1_1_c.correction_number.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrc6U
  index, price = miax_pearlequities_topofmarket_mach_v1_1_c.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_pearlequities_topofmarket_mach_v1_1_c.size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Message
miax_pearlequities_topofmarket_mach_v1_1_c.trade_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.trade_cancel_message, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.trade_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.trade_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.trade_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Flags: Last Sale trade flags. Bit 0 indicates SIP reportability; bits 1-7 are undefined.

miax_pearlequities_topofmarket_mach_v1_1_c.flags = {}

-- Size: Flags
miax_pearlequities_topofmarket_mach_v1_1_c.flags.size = 1

-- Parse: Flags
miax_pearlequities_topofmarket_mach_v1_1_c.flags.parse = TvbRange.le_uint

-- Display: Flags
miax_pearlequities_topofmarket_mach_v1_1_c.flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Reportable To Sip flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Reportable To Sip"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Flags
miax_pearlequities_topofmarket_mach_v1_1_c.flags.bits = function(range, value, packet, parent)

  -- Reportable To Sip: 1 Bit
  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.reportable_to_sip, range, value)

  -- Reserved 7: 7 Bit
  tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.reserved_7, range, value)
end

-- Dissect: Flags
miax_pearlequities_topofmarket_mach_v1_1_c.flags.dissect = function(buffer, offset, packet, parent)
  local size = miax_pearlequities_topofmarket_mach_v1_1_c.flags.size
  local range = buffer(offset, size)
  local value = miax_pearlequities_topofmarket_mach_v1_1_c.flags.parse(range)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.flags, range, display)

  if show.structs then
    miax_pearlequities_topofmarket_mach_v1_1_c.flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Last Sale Message: This is the message format that will be used to disseminate Trades that are
-- resulting from executions on MIAX Pearl Equities during the current trading session. It includes
-- a Trade ID that is unique to the trade across the exchange for the trading day. Trade corrections
-- will also be disseminated using the same message format.

miax_pearlequities_topofmarket_mach_v1_1_c.last_sale_message = {}

-- Size: Last Sale Message
miax_pearlequities_topofmarket_mach_v1_1_c.last_sale_message.size =
  miax_pearlequities_topofmarket_mach_v1_1_c.nanoseconds.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.symbol_id.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.trade_id.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.correction_number.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.price.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.size.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.flags.size

-- Display: Last Sale Message
miax_pearlequities_topofmarket_mach_v1_1_c.last_sale_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Last Sale Message
miax_pearlequities_topofmarket_mach_v1_1_c.last_sale_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearlequities_topofmarket_mach_v1_1_c.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Id: BinaryU
  index, symbol_id = miax_pearlequities_topofmarket_mach_v1_1_c.symbol_id.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_pearlequities_topofmarket_mach_v1_1_c.trade_id.dissect(buffer, index, packet, parent)

  -- Correction Number: BinaryU
  index, correction_number = miax_pearlequities_topofmarket_mach_v1_1_c.correction_number.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrc6U
  index, price = miax_pearlequities_topofmarket_mach_v1_1_c.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_pearlequities_topofmarket_mach_v1_1_c.size.dissect(buffer, index, packet, parent)

  -- Flags: Struct of 2 fields
  index, flags = miax_pearlequities_topofmarket_mach_v1_1_c.flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Last Sale Message
miax_pearlequities_topofmarket_mach_v1_1_c.last_sale_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.last_sale_message, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.last_sale_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.last_sale_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.last_sale_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Wide Top Of Market Best Bid And Offer Message: This is the message format that will be used to
-- publish MIAX Pearl Best Bid and Offer (MPBBO) of a security with MPBBO values that will not fit
-- in the compact format.

miax_pearlequities_topofmarket_mach_v1_1_c.wide_top_of_market_best_bid_and_offer_message = {}

-- Size: Wide Top Of Market Best Bid And Offer Message
miax_pearlequities_topofmarket_mach_v1_1_c.wide_top_of_market_best_bid_and_offer_message.size =
  miax_pearlequities_topofmarket_mach_v1_1_c.nanoseconds.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.symbol_id.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_long.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.bid_size_long.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_long.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.offer_size_long.size

-- Display: Wide Top Of Market Best Bid And Offer Message
miax_pearlequities_topofmarket_mach_v1_1_c.wide_top_of_market_best_bid_and_offer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Wide Top Of Market Best Bid And Offer Message
miax_pearlequities_topofmarket_mach_v1_1_c.wide_top_of_market_best_bid_and_offer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearlequities_topofmarket_mach_v1_1_c.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Id: BinaryU
  index, symbol_id = miax_pearlequities_topofmarket_mach_v1_1_c.symbol_id.dissect(buffer, index, packet, parent)

  -- Bid Price Long: BinaryPrc6U
  index, bid_price_long = miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_long.dissect(buffer, index, packet, parent)

  -- Bid Size Long: BinaryU
  index, bid_size_long = miax_pearlequities_topofmarket_mach_v1_1_c.bid_size_long.dissect(buffer, index, packet, parent)

  -- Offer Price Long: BinaryPrc6U
  index, offer_price_long = miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_long.dissect(buffer, index, packet, parent)

  -- Offer Size Long: BinaryU
  index, offer_size_long = miax_pearlequities_topofmarket_mach_v1_1_c.offer_size_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Wide Top Of Market Best Bid And Offer Message
miax_pearlequities_topofmarket_mach_v1_1_c.wide_top_of_market_best_bid_and_offer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.wide_top_of_market_best_bid_and_offer_message, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.wide_top_of_market_best_bid_and_offer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.wide_top_of_market_best_bid_and_offer_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.wide_top_of_market_best_bid_and_offer_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Compact Top Of Market Best Bid And Offer Message: This is the message format that will be used to
-- publish MIAX Pearl Best Bid and Offer (MPBBO) of a security with MPBBO values that can fit in
-- this compact format. In the compact format both bid and offer prices have 2 decimal places and
-- are limited to a maximum value of $655.35. Bid and Offer sizes are limited to 65,535 shares.

miax_pearlequities_topofmarket_mach_v1_1_c.compact_top_of_market_best_bid_and_offer_message = {}

-- Size: Compact Top Of Market Best Bid And Offer Message
miax_pearlequities_topofmarket_mach_v1_1_c.compact_top_of_market_best_bid_and_offer_message.size =
  miax_pearlequities_topofmarket_mach_v1_1_c.nanoseconds.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.symbol_id.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_short.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.bid_size_short.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_short.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.offer_size_short.size

-- Display: Compact Top Of Market Best Bid And Offer Message
miax_pearlequities_topofmarket_mach_v1_1_c.compact_top_of_market_best_bid_and_offer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Compact Top Of Market Best Bid And Offer Message
miax_pearlequities_topofmarket_mach_v1_1_c.compact_top_of_market_best_bid_and_offer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearlequities_topofmarket_mach_v1_1_c.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Id: BinaryU
  index, symbol_id = miax_pearlequities_topofmarket_mach_v1_1_c.symbol_id.dissect(buffer, index, packet, parent)

  -- Bid Price Short: BinaryPrc2U
  index, bid_price_short = miax_pearlequities_topofmarket_mach_v1_1_c.bid_price_short.dissect(buffer, index, packet, parent)

  -- Bid Size Short: BinaryU
  index, bid_size_short = miax_pearlequities_topofmarket_mach_v1_1_c.bid_size_short.dissect(buffer, index, packet, parent)

  -- Offer Price Short: BinaryPrc2U
  index, offer_price_short = miax_pearlequities_topofmarket_mach_v1_1_c.offer_price_short.dissect(buffer, index, packet, parent)

  -- Offer Size Short: BinaryU
  index, offer_size_short = miax_pearlequities_topofmarket_mach_v1_1_c.offer_size_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Compact Top Of Market Best Bid And Offer Message
miax_pearlequities_topofmarket_mach_v1_1_c.compact_top_of_market_best_bid_and_offer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.compact_top_of_market_best_bid_and_offer_message, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.compact_top_of_market_best_bid_and_offer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.compact_top_of_market_best_bid_and_offer_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.compact_top_of_market_best_bid_and_offer_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Trading Status Notification Message: This is the message format that will be used to
-- notify firms of changes to the trading status of a particular security.

miax_pearlequities_topofmarket_mach_v1_1_c.security_trading_status_notification_message = {}

-- Size: Security Trading Status Notification Message
miax_pearlequities_topofmarket_mach_v1_1_c.security_trading_status_notification_message.size =
  miax_pearlequities_topofmarket_mach_v1_1_c.nanoseconds.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.symbol_id.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.trading_status.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.market_state.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.short_sale_restriction.size

-- Display: Security Trading Status Notification Message
miax_pearlequities_topofmarket_mach_v1_1_c.security_trading_status_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Trading Status Notification Message
miax_pearlequities_topofmarket_mach_v1_1_c.security_trading_status_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearlequities_topofmarket_mach_v1_1_c.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Id: BinaryU
  index, symbol_id = miax_pearlequities_topofmarket_mach_v1_1_c.symbol_id.dissect(buffer, index, packet, parent)

  -- Trading Status: BinaryU
  index, trading_status = miax_pearlequities_topofmarket_mach_v1_1_c.trading_status.dissect(buffer, index, packet, parent)

  -- Market State: BinaryU
  index, market_state = miax_pearlequities_topofmarket_mach_v1_1_c.market_state.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction: Alphanumeric
  index, short_sale_restriction = miax_pearlequities_topofmarket_mach_v1_1_c.short_sale_restriction.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Trading Status Notification Message
miax_pearlequities_topofmarket_mach_v1_1_c.security_trading_status_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.security_trading_status_notification_message, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.security_trading_status_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.security_trading_status_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.security_trading_status_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System State Message: This is the message format that will be used to notify firms of the state
-- changes of the system. This is a notification that applies to all symbols on the feed.

miax_pearlequities_topofmarket_mach_v1_1_c.system_state_message = {}

-- Size: System State Message
miax_pearlequities_topofmarket_mach_v1_1_c.system_state_message.size =
  miax_pearlequities_topofmarket_mach_v1_1_c.nanoseconds.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.to_m_version.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.session_id.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.system_status.size

-- Display: System State Message
miax_pearlequities_topofmarket_mach_v1_1_c.system_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System State Message
miax_pearlequities_topofmarket_mach_v1_1_c.system_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearlequities_topofmarket_mach_v1_1_c.timestamp.dissect(buffer, index, packet, parent)

  -- To M Version: Alphanumeric
  index, to_m_version = miax_pearlequities_topofmarket_mach_v1_1_c.to_m_version.dissect(buffer, index, packet, parent)

  -- Session Id: BinaryU
  index, session_id = miax_pearlequities_topofmarket_mach_v1_1_c.session_id.dissect(buffer, index, packet, parent)

  -- System Status: Alphanumeric
  index, system_status = miax_pearlequities_topofmarket_mach_v1_1_c.system_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System State Message
miax_pearlequities_topofmarket_mach_v1_1_c.system_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.system_state_message, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.system_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.system_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.system_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Update Message: This is the message format that will be used to disseminate all security
-- symbols traded on MIAX Pearl Equities for the current trading session. The Symbol ID sent in this
-- message will be disseminated in Top of Market and Last Sale messages.

miax_pearlequities_topofmarket_mach_v1_1_c.symbol_update_message = {}

-- Size: Symbol Update Message
miax_pearlequities_topofmarket_mach_v1_1_c.symbol_update_message.size =
  miax_pearlequities_topofmarket_mach_v1_1_c.nanoseconds.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.symbol_id.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.ticker_symbol.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.reserved_1.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.test_security_indicator.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.second_reserved_1.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.lot_size.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.opening_time.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.closing_time.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.primary_market_code.size

-- Display: Symbol Update Message
miax_pearlequities_topofmarket_mach_v1_1_c.symbol_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Update Message
miax_pearlequities_topofmarket_mach_v1_1_c.symbol_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_pearlequities_topofmarket_mach_v1_1_c.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Id: BinaryU
  index, symbol_id = miax_pearlequities_topofmarket_mach_v1_1_c.symbol_id.dissect(buffer, index, packet, parent)

  -- Ticker Symbol: Alphanumeric
  index, ticker_symbol = miax_pearlequities_topofmarket_mach_v1_1_c.ticker_symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: BinaryU
  if show.padding then
    index, reserved_1 = miax_pearlequities_topofmarket_mach_v1_1_c.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearlequities_topofmarket_mach_v1_1_c.reserved_1.size
  end

  -- Test Security Indicator: Alphanumeric
  index, test_security_indicator = miax_pearlequities_topofmarket_mach_v1_1_c.test_security_indicator.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: BinaryU
  if show.padding then
    index, second_reserved_1 = miax_pearlequities_topofmarket_mach_v1_1_c.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + miax_pearlequities_topofmarket_mach_v1_1_c.second_reserved_1.size
  end

  -- Lot Size: BinaryU
  index, lot_size = miax_pearlequities_topofmarket_mach_v1_1_c.lot_size.dissect(buffer, index, packet, parent)

  -- Opening Time: Alphanumeric
  index, opening_time = miax_pearlequities_topofmarket_mach_v1_1_c.opening_time.dissect(buffer, index, packet, parent)

  -- Closing Time: Alphanumeric
  index, closing_time = miax_pearlequities_topofmarket_mach_v1_1_c.closing_time.dissect(buffer, index, packet, parent)

  -- Primary Market Code: Alphanumeric
  index, primary_market_code = miax_pearlequities_topofmarket_mach_v1_1_c.primary_market_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Update Message
miax_pearlequities_topofmarket_mach_v1_1_c.symbol_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.symbol_update_message, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.symbol_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.symbol_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.symbol_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Time Message: This is the message format that will be used to disseminate the "seconds"
-- part of the timestamp that is applicable to all messages that are sent in the current second.

miax_pearlequities_topofmarket_mach_v1_1_c.system_time_message = {}

-- Size: System Time Message
miax_pearlequities_topofmarket_mach_v1_1_c.system_time_message.size =
  miax_pearlequities_topofmarket_mach_v1_1_c.seconds.size

-- Display: System Time Message
miax_pearlequities_topofmarket_mach_v1_1_c.system_time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Time Message
miax_pearlequities_topofmarket_mach_v1_1_c.system_time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: SecTime
  index, seconds = miax_pearlequities_topofmarket_mach_v1_1_c.seconds.dissect(buffer, index, packet, parent)

  -- Store Seconds Value
  miax_pearlequities_topofmarket_mach_v1_1_c.seconds.current = seconds

  if not packet.visited then
    miax_pearlequities_topofmarket_mach_v1_1_c.conversation.current.seconds.last = seconds
  end

  return index
end

-- Dissect: System Time Message
miax_pearlequities_topofmarket_mach_v1_1_c.system_time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.system_time_message, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.system_time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.system_time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.system_time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Data: Branch

miax_pearlequities_topofmarket_mach_v1_1_c.data = {}

-- Dispatch: Data
miax_pearlequities_topofmarket_mach_v1_1_c.data.dispatch = {
  [49] = miax_pearlequities_topofmarket_mach_v1_1_c.system_time_message.dissect,
  [1] = miax_pearlequities_topofmarket_mach_v1_1_c.symbol_update_message.dissect,
  [83] = miax_pearlequities_topofmarket_mach_v1_1_c.system_state_message.dissect,
  [4] = miax_pearlequities_topofmarket_mach_v1_1_c.security_trading_status_notification_message.dissect,
  [2] = miax_pearlequities_topofmarket_mach_v1_1_c.compact_top_of_market_best_bid_and_offer_message.dissect,
  [3] = miax_pearlequities_topofmarket_mach_v1_1_c.wide_top_of_market_best_bid_and_offer_message.dissect,
  [10] = miax_pearlequities_topofmarket_mach_v1_1_c.last_sale_message.dissect,
  [11] = miax_pearlequities_topofmarket_mach_v1_1_c.trade_cancel_message.dissect,
}

-- Dissect: Data
miax_pearlequities_topofmarket_mach_v1_1_c.data.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = miax_pearlequities_topofmarket_mach_v1_1_c.data.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Application Message

miax_pearlequities_topofmarket_mach_v1_1_c.application_message = {}

-- Read runtime size of: Application Message
miax_pearlequities_topofmarket_mach_v1_1_c.application_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Mach Packet Length
  local mach_packet_length = buffer(offset - 4, 2):le_uint()

  return mach_packet_length - 12
end

-- Display: Application Message
miax_pearlequities_topofmarket_mach_v1_1_c.application_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Application Message
miax_pearlequities_topofmarket_mach_v1_1_c.application_message.fields = function(buffer, offset, packet, parent, size_of_application_message)
  local index = offset

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 8 values
  index, message_type = miax_pearlequities_topofmarket_mach_v1_1_c.message_type.dissect(buffer, index, packet, parent)

  -- Data: Runtime Type with 8 branches
  index = miax_pearlequities_topofmarket_mach_v1_1_c.data.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Application Message
miax_pearlequities_topofmarket_mach_v1_1_c.application_message.dissect = function(buffer, offset, packet, parent, size_of_application_message)
  local size_of_application_message = miax_pearlequities_topofmarket_mach_v1_1_c.application_message.size(buffer, offset)
  local index = offset + size_of_application_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.application_message, buffer(offset, 0))
    local current = miax_pearlequities_topofmarket_mach_v1_1_c.application_message.fields(buffer, offset, packet, parent, size_of_application_message)
    tree.set_len(parent, size_of_application_message)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.application_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_pearlequities_topofmarket_mach_v1_1_c.application_message.fields(buffer, offset, packet, parent, size_of_application_message)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mach end of session

miax_pearlequities_topofmarket_mach_v1_1_c.end_of_session = {}

-- Display: End Of Session
miax_pearlequities_topofmarket_mach_v1_1_c.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
miax_pearlequities_topofmarket_mach_v1_1_c.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Start Of Session: Mach Start of session

miax_pearlequities_topofmarket_mach_v1_1_c.start_of_session = {}

-- Display: Start Of Session
miax_pearlequities_topofmarket_mach_v1_1_c.start_of_session.display = function(packet, parent, length)
  return "Start Of Session"
end


-- Dissect: Start Of Session
miax_pearlequities_topofmarket_mach_v1_1_c.start_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.start_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mach heartbeat packet

miax_pearlequities_topofmarket_mach_v1_1_c.heartbeat = {}

-- Display: Heartbeat
miax_pearlequities_topofmarket_mach_v1_1_c.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
miax_pearlequities_topofmarket_mach_v1_1_c.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_pearlequities_topofmarket_mach_v1_1_c.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Payload: Branch

miax_pearlequities_topofmarket_mach_v1_1_c.payload = {}

-- Dispatch: Payload
miax_pearlequities_topofmarket_mach_v1_1_c.payload.dispatch = {
  [0] = miax_pearlequities_topofmarket_mach_v1_1_c.heartbeat.dissect,
  [1] = miax_pearlequities_topofmarket_mach_v1_1_c.start_of_session.dissect,
  [2] = miax_pearlequities_topofmarket_mach_v1_1_c.end_of_session.dissect,
  [3] = miax_pearlequities_topofmarket_mach_v1_1_c.application_message.dissect,
}

-- Dissect: Payload
miax_pearlequities_topofmarket_mach_v1_1_c.payload.dissect = function(buffer, offset, packet, parent, mach_packet_type)
  local dissect = miax_pearlequities_topofmarket_mach_v1_1_c.payload.dispatch[mach_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Mach Packet Header: Mach packet header (12 bytes)

miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_header = {}

-- Size: Mach Packet Header
miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_header.size =
  miax_pearlequities_topofmarket_mach_v1_1_c.sequence_number.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_length.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_type.size + 
  miax_pearlequities_topofmarket_mach_v1_1_c.session_number.size

-- Display: Mach Packet Header
miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mach Packet Header
miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: BinaryU
  index, sequence_number = miax_pearlequities_topofmarket_mach_v1_1_c.sequence_number.dissect(buffer, index, packet, parent)

  -- Mach Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, mach_packet_length = miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_length.dissect(buffer, index, packet, parent)

  -- Mach Packet Type: 1 Byte Unsigned Fixed Width Integer Enum with 4 values
  index, mach_packet_type = miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_type.dissect(buffer, index, packet, parent)

  -- Session Number: 1 Byte Unsigned Fixed Width Integer
  index, session_number = miax_pearlequities_topofmarket_mach_v1_1_c.session_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mach Packet Header
miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.mach_packet_header, buffer(offset, 0))
    local index = miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mach Message

miax_pearlequities_topofmarket_mach_v1_1_c.mach_message = {}

-- Display: Mach Message
miax_pearlequities_topofmarket_mach_v1_1_c.mach_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mach Message
miax_pearlequities_topofmarket_mach_v1_1_c.mach_message.fields = function(buffer, offset, packet, parent, size_of_mach_message)
  local index = offset

  -- Mach Packet Header: Struct of 4 fields
  index, mach_packet_header = miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Mach Packet Type
  local mach_packet_type = buffer(index - 2, 1):uint()

  -- Payload: Runtime Type with 4 branches
  index = miax_pearlequities_topofmarket_mach_v1_1_c.payload.dissect(buffer, index, packet, parent, mach_packet_type)

  return index
end

-- Dissect: Mach Message
miax_pearlequities_topofmarket_mach_v1_1_c.mach_message.dissect = function(buffer, offset, packet, parent, size_of_mach_message)
  local index = offset + size_of_mach_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.fields.mach_message, buffer(offset, 0))
    local decoded, failure = pcall(miax_pearlequities_topofmarket_mach_v1_1_c.mach_message.fields, bounded, offset, packet, parent, size_of_mach_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.experts.undecoded, "Mach Message does not decode within its "..size_of_mach_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_pearlequities_topofmarket_mach_v1_1_c.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mach Message reads "..(failure - offset).." of its "..size_of_mach_message.." bytes")
    end
    tree.set_len(parent, size_of_mach_message)
    local display = miax_pearlequities_topofmarket_mach_v1_1_c.mach_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_pearlequities_topofmarket_mach_v1_1_c.mach_message.fields, bounded, offset, packet, parent, size_of_mach_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c.experts.undecoded, "Mach Message does not decode within its "..size_of_mach_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_pearlequities_topofmarket_mach_v1_1_c.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mach Message reads "..(failure - offset).." of its "..size_of_mach_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Udp Packet

miax_pearlequities_topofmarket_mach_v1_1_c.udp_packet = {}

-- Verify required size of Udp packet
miax_pearlequities_topofmarket_mach_v1_1_c.udp_packet.requiredsize = function(buffer)
  return buffer:len() >= miax_pearlequities_topofmarket_mach_v1_1_c.mach_packet_header.size
end

-- Dissect Udp Packet
miax_pearlequities_topofmarket_mach_v1_1_c.udp_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = miax_pearlequities_topofmarket_mach_v1_1_c.conversation.data(packet)
  if not packet.visited then
    data.seconds.frames[packet.number] = data.seconds.last
  end
  miax_pearlequities_topofmarket_mach_v1_1_c.seconds.current = data.seconds.frames[packet.number]
  miax_pearlequities_topofmarket_mach_v1_1_c.conversation.current = data

  local index = 0

  -- Dependency for Mach Message
  local end_of_payload = buffer:len()

  -- Mach Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 8 + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_miax_pearlequities_topofmarket_mach_v1_1_c.experts.undecoded, "Mach Packet Length runs past the end of the payload")
      break
    end

    -- Dependency element: Mach Packet Length
    local mach_packet_length = buffer(index + 8, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if mach_packet_length < 12 then
      parent:add_proto_expert_info(omi_miax_pearlequities_topofmarket_mach_v1_1_c.experts.mach_packet_length_too_small, "Mach Message of "..mach_packet_length.." bytes ends inside its Mach Packet Header")
      break
    end

    -- Runtime Size Of: Mach Message
    index, mach_message = miax_pearlequities_topofmarket_mach_v1_1_c.mach_message.dissect(buffer, index, packet, parent, mach_packet_length)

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
function omi_miax_pearlequities_topofmarket_mach_v1_1_c.init()
  miax_pearlequities_topofmarket_mach_v1_1_c.seconds.current = nil
  miax_pearlequities_topofmarket_mach_v1_1_c.conversation.current = nil
  miax_pearlequities_topofmarket_mach_v1_1_c.conversation.flows = {}
end

-- Dissector for Miax PearlEquities TopOfMarket Mach 1.1.c
function omi_miax_pearlequities_topofmarket_mach_v1_1_c.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_miax_pearlequities_topofmarket_mach_v1_1_c.name

  if packet.port_type == 3 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c, buffer(), omi_miax_pearlequities_topofmarket_mach_v1_1_c.description, "("..buffer:len().." Bytes)")
    return miax_pearlequities_topofmarket_mach_v1_1_c.udp_packet.dissect(buffer, packet, protocol)
  end

  if packet.port_type == 2 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_miax_pearlequities_topofmarket_mach_v1_1_c, buffer(), omi_miax_pearlequities_topofmarket_mach_v1_1_c.description, "("..buffer:len().." Bytes)")
    return miax_pearlequities_topofmarket_mach_v1_1_c.tcp_packet.dissect(buffer, packet, protocol)
  end
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Udp Packet: would its message dispatch accept this frame?
miax_pearlequities_topofmarket_mach_v1_1_c.udp_packet.fingerprint = function(buffer)
  if buffer:len() < 11 then
    return false
  end

  local mach_packet_type = buffer(10, 1):uint()

  -- Heartbeat
  if mach_packet_type == 0 then
    return true
  end

  -- Start Of Session
  if mach_packet_type == 1 then
    return true
  end

  -- End Of Session
  if mach_packet_type == 2 then
    return true
  end

  -- Application Message
  if mach_packet_type == 3 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Miax PearlEquities TopOfMarket Mach 1.1.c (Udp)
local function omi_miax_pearlequities_topofmarket_mach_v1_1_c_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not miax_pearlequities_topofmarket_mach_v1_1_c.udp_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp udp packet message dispatch
  if not miax_pearlequities_topofmarket_mach_v1_1_c.udp_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_miax_pearlequities_topofmarket_mach_v1_1_c
  omi_miax_pearlequities_topofmarket_mach_v1_1_c.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Miax PearlEquities TopOfMarket Mach 1.1.c (Tcp)
local function omi_miax_pearlequities_topofmarket_mach_v1_1_c_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not miax_pearlequities_topofmarket_mach_v1_1_c.tcp_packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_miax_pearlequities_topofmarket_mach_v1_1_c
  omi_miax_pearlequities_topofmarket_mach_v1_1_c.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristics for Miax PearlEquities TopOfMarket Mach 1.1.c
omi_miax_pearlequities_topofmarket_mach_v1_1_c:register_heuristic("udp", omi_miax_pearlequities_topofmarket_mach_v1_1_c_udp_heuristic)
omi_miax_pearlequities_topofmarket_mach_v1_1_c:register_heuristic("tcp", omi_miax_pearlequities_topofmarket_mach_v1_1_c_tcp_heuristic)

-- Register Miax PearlEquities TopOfMarket Mach 1.1.c for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_miax_pearlequities_topofmarket_mach_v1_1_c)

-- Register Miax PearlEquities TopOfMarket Mach 1.1.c for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_miax_pearlequities_topofmarket_mach_v1_1_c)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Miami International Holdings
--   Version: 1.1.c
--   Date: Wednesday, February 4, 2026
--   Specification: pearl_equities_tom_feed.pdf
--   Specification: miax_mach_protocol.pdf
--   Specification: tcp_session_mgmt_esesm.pdf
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
