-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq PhlxOptions SpreadTopOfMarket Itch 2.1 Protocol
local omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1 = Proto("Omi.Nasdaq.PhlxOptions.SpreadTopOfMarket.Itch.v2.1", "Nasdaq PhlxOptions SpreadTopOfMarket Itch 2.1")

-- Protocol table
local nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq PhlxOptions SpreadTopOfMarket Itch 2.1 Fields
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.accepted_session = ProtoField.new("Accepted Session", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.ask_cust_size = ProtoField.new("Ask Cust Size", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.askcustsize", ftypes.UINT32, nil, nil, nil, "Customer quantity on the ask side.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.ask_dntt_market_size = ProtoField.new("Ask Dntt Market Size", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.askdnttmarketsize", ftypes.UINT32, nil, nil, nil, "The aggregated DNTT (Do Not Trade Through) Market Size on Ask Size.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.ask_dntt_size = ProtoField.new("Ask Dntt Size", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.askdnttsize", ftypes.UINT32, nil, nil, nil, "Aggregated Ask DNTT (Do not Trade Through) Limit Size")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.ask_market_size = ProtoField.new("Ask Market Size", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.askmarketsize", ftypes.UINT32, nil, nil, nil, "Aggregate market quantity on Ask side.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.ask_price = ProtoField.new("Ask Price", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.askprice", ftypes.DOUBLE, nil, nil, nil, "Best ask price in fixed point format with 6 whole number places followed by 4 decimal digits")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.ask_pro_cust_size = ProtoField.new("Ask Pro Cust Size", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.askprocustsize", ftypes.UINT32, nil, nil, nil, "Customer professional quantity on the ask side.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.ask_size = ProtoField.new("Ask Size", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.asksize", ftypes.UINT32, nil, nil, nil, "Aggregated number of contracts on the ask side being displayed in the options market at the current time.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.bid_cust_size = ProtoField.new("Bid Cust Size", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.bidcustsize", ftypes.UINT32, nil, nil, nil, "Customer quantity on the bid side.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.bid_dntt_market_size = ProtoField.new("Bid Dntt Market Size", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.biddnttmarketsize", ftypes.UINT32, nil, nil, nil, "The aggregated DNTT (Do Not Trade Through) Market Size on Bid Size.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.bid_dntt_size = ProtoField.new("Bid Dntt Size", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.biddnttsize", ftypes.UINT32, nil, nil, nil, "Aggregated Bid DNTT (Do not Trade Through) Limit Size")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.bid_market_size = ProtoField.new("Bid Market Size", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.bidmarketsize", ftypes.UINT32, nil, nil, nil, "The aggregate market size on Bid side.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.bid_price = ProtoField.new("Bid Price", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.bidprice", ftypes.DOUBLE, nil, nil, nil, "Best bid price in fixed point format with 6 whole number places followed by 4 decimal digits")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.bid_pro_cust_size = ProtoField.new("Bid Pro Cust Size", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.bidprocustsize", ftypes.UINT32, nil, nil, nil, "Customer professional quantity on the bid side.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.bid_size = ProtoField.new("Bid Size", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.bidsize", ftypes.UINT32, nil, nil, nil, "Aggregated number of contracts on the bid side being displayed in the options market at the current time.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.client_packet_type = ProtoField.new("Packet Type", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.current_trading_state = ProtoField.new("Current Trading State", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.currenttradingstate", ftypes.STRING)
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.cust_size = ProtoField.new("Cust Size", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.custsize", ftypes.UINT32, nil, nil, nil, "Customer quantity on the bid or ask side.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.debug_text = ProtoField.new("Debug Text", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.dntt_market_size = ProtoField.new("Dntt Market Size", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.dnttmarketsize", ftypes.UINT32, nil, nil, nil, "The aggregated DNTT (Do Not Trade Through) Market Size on Bid or Ask Size.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.dntt_size = ProtoField.new("Dntt Size", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.dnttsize", ftypes.UINT32, nil, nil, nil, "Aggregated DNTT (Do Not Trade Through) Limit Size")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.end_of_replay_sequence_number = ProtoField.new("End Of Replay Sequence Number", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.endofreplaysequencenumber", ftypes.STRING, nil, nil, nil, "Sequence number once the replay is complete.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.event_code = ProtoField.new("Event Code", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.eventcode", ftypes.STRING, nil, nil, nil, "Refer to System Event Codes below")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.expiration_day = ProtoField.new("Expiration Day", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.expirationday", ftypes.UINT8, nil, nil, nil, "Day of the Month of expiration (1-31)")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.expiration_month = ProtoField.new("Expiration Month", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.expirationmonth", ftypes.UINT8, nil, nil, nil, "Expiration Month of the option (1-12)")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.expiration_year = ProtoField.new("Expiration Year", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.expirationyear", ftypes.UINT8, nil, nil, nil, "Last two digits of the year of the option expiration")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.explicit_strike_price = ProtoField.new("Explicit Strike Price", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.explicitstrikeprice", ftypes.DOUBLE, nil, nil, nil, "Explicit strike price. Refer to Data Types for field processing notes. Zero (0) for Stock Leg.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.leg_information = ProtoField.new("Leg Information", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.leginformation", ftypes.STRING)
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.leg_ratio = ProtoField.new("Leg Ratio", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.legratio", ftypes.UINT32)
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.market_size = ProtoField.new("Market Size", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.marketsize", ftypes.UINT32, nil, nil, nil, "The aggregate market size on Bid or Ask side.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.message_count = ProtoField.new("Message Count", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.message_length = ProtoField.new("Message Length", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.message_type = ProtoField.new("Message Type", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.number_of_legs = ProtoField.new("Number Of Legs", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.numberoflegs", ftypes.UINT8, nil, nil, nil, "Number of legs in the strategy")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.option_id = ProtoField.new("Option Id", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.optionid", ftypes.UINT32, nil, nil, nil, "Option ID for this leg, valid for the trading day.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.option_type = ProtoField.new("Option Type", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.optiontype", ftypes.STRING)
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.packet_length = ProtoField.new("Packet Length", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.password = ProtoField.new("Password", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.price = ProtoField.new("Price", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.price", ftypes.DOUBLE, nil, nil, nil, "Best bid or ask price in fixed point format with 6 whole number places followed by 4 decimal digits")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.pro_cust_size = ProtoField.new("Pro Cust Size", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.procustsize", ftypes.UINT32, nil, nil, nil, "Customer professional quantity on the bid or ask side.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.quote_condition = ProtoField.new("Quote Condition", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.quotecondition", ftypes.STRING)
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.requested_session = ProtoField.new("Requested Session", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.reserved_16 = ProtoField.new("Reserved 16", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.reserved16", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.security_symbol = ProtoField.new("Security Symbol", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.securitysymbol", ftypes.STRING, nil, nil, nil, "Denotes the option root symbol (security symbol)")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.server_packet_type = ProtoField.new("Packet Type", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.session = ProtoField.new("Session", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.side = ProtoField.new("Side", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.side", ftypes.STRING, nil, nil, nil, "Indicates the side of the leg")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.size = ProtoField.new("Size", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.size", ftypes.UINT32, nil, nil, nil, "Aggregated number of contracts on the bid or ask side being displayed in the options market at the current time.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.strategy_id = ProtoField.new("Strategy Id", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.strategyid", ftypes.UINT32, nil, nil, nil, "Option ID assigned daily. Valid for trading day")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.strategy_type = ProtoField.new("Strategy Type", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.strategytype", ftypes.STRING)
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.timestamp", ftypes.UINT64, nil, nil, nil, "Nanoseconds since midnight.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.tracking_number = ProtoField.new("Tracking Number", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.trackingnumber", ftypes.UINT16, nil, nil, nil, "Internal system tracking number")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Underlying Symbol for the strategy. All legs in this strategy belong to this Underlying")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "The unsequenced (client to server) message carried by the packet, opaque bytes unless an application source dispatches it")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.username = ProtoField.new("Username", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.username", ftypes.STRING, nil, nil, nil, "Session username")

-- Nasdaq PhlxOptions SpreadTopOfMarket Itch 2.1 Framing
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.client_packet = ProtoField.new("Tcp Packet", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.client_packet_header = ProtoField.new("Tcp Packet Header", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.message = ProtoField.new("Message", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.message_header = ProtoField.new("Message Header", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.packet = ProtoField.new("Packet", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.server_packet = ProtoField.new("Tcp Packet", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.server_packet_header = ProtoField.new("Tcp Packet Header", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Nasdaq PhlxOptions SpreadTopOfMarket 2.1 Session Messages
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.client_heartbeat_packet = ProtoField.new("Client Heartbeat Packet", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.clientheartbeatpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.debug_packet = ProtoField.new("Debug Packet", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.end_of_session_packet = ProtoField.new("End Of Session Packet", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.endofsessionpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.login_request_packet = ProtoField.new("Login Request Packet", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.logout_request_packet = ProtoField.new("Logout Request Packet", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.logoutrequestpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.server_heartbeat_packet = ProtoField.new("Server Heartbeat Packet", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.serverheartbeatpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Nasdaq PhlxOptions SpreadTopOfMarket 2.1 Application Messages
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.complex_strategy_directory_message = ProtoField.new("Complex Strategy Directory Message", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.complexstrategydirectorymessage", ftypes.STRING, nil, nil, nil, "A Complex Strategy Directory Message containing the strategy definition will be sent whenever a complex order is added in the system.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.end_of_replay_sequence_message = ProtoField.new("End Of Replay Sequence Message", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.endofreplaysequencemessage", ftypes.STRING, nil, nil, nil, "The End of replay Sequence message reflects the sequence number at the time replay of existing messages is complete.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.strategy_best_ask_update_message = ProtoField.new("Strategy Best Ask Update Message", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.strategybestaskupdatemessage", ftypes.STRING, nil, nil, nil, "Strategy Best bid OR ask update. Quote update ask side.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.strategy_best_bid_and_ask_update_message = ProtoField.new("Strategy Best Bid And Ask Update Message", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.strategybestbidandaskupdatemessage", ftypes.STRING, nil, nil, nil, "The options system will continuously calculate its best bid and ask position for active strategies on the options market during the trading day.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.strategy_best_bid_update_message = ProtoField.new("Strategy Best Bid Update Message", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.strategybestbidupdatemessage", ftypes.STRING, nil, nil, nil, "Strategy Best bid OR ask update. Quote update bid side.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.strategy_trading_action_message = ProtoField.new("Strategy Trading Action Message", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.strategytradingactionmessage", ftypes.STRING, nil, nil, nil, "The options system uses this administrative message to indicate the current trading status of an index or equity option within the options market.")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.systemeventmessage", ftypes.STRING, nil, nil, nil, "The system event message type is used to signal a market or data feed handler event.")

-- Nasdaq PhlxOptions SpreadTopOfMarket Itch 2.1 Generated Fields
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.leg_information_index = ProtoField.new("Leg Information Index", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.leginformationindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.message_index = ProtoField.new("Message Index", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.messageindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.messagesequencenumber", ftypes.UINT64)
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.sequenceddatapacketsequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.experts.not_a_number = ProtoExpert.new("nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.experts.undecoded = ProtoExpert.new("nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.experts.trailing_bytes = ProtoExpert.new("nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.experts.packet_length_too_small = ProtoExpert.new("nasdaq.phlxoptions.spreadtopofmarket.itch.v2.1.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Nasdaq PhlxOptions SpreadTopOfMarket Itch 2.1 Formatting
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
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp_format = 3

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

-- Nasdaq PhlxOptions SpreadTopOfMarket Itch 2.1 Element Dissection Options
show.structs = true
show.headers = true
show.application_messages = true
show.session_messages = true
show.repeating_groups = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Nasdaq PhlxOptions SpreadTopOfMarket Itch 2.1 Show Options
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_headers then
    show.headers = omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_headers
  end
  if show.padding ~= omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_padding then
    show.padding = omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_padding
  end
  if show.repeating_groups ~= omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_repeating_groups then
    show.repeating_groups = omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_repeating_groups
  end
  if show.session_messages ~= omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_session_messages then
    show.session_messages = omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_session_messages
  end
  if show.structs ~= omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_structs then
    show.structs = omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_indexes then
    show.indexes = omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_sequences then
    show.sequences = omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.show_sequences
  end
  if nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp_format ~= omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.timestamp_format then
    nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp_format = omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.timestamp_format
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
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.conversation = {}
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.stream_frame = nil
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.conversation.data = function(packet)
  local key = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.conversation.key(packet)
  local data = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.conversation.current = nil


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
-- Nasdaq PhlxOptions SpreadTopOfMarket Itch 2.1 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.accepted_session = {}

-- Size: Accepted Session
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.accepted_session.size = 10

-- Display: Accepted Session
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Cust Size: Customer quantity on the ask side.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_cust_size = {}

-- Size: Ask Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_cust_size.size = 4

-- Parse: Ask Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_cust_size.parse = TvbRange.uint

-- Display: Ask Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_cust_size.display = function(value)
  return "Ask Cust Size: "..value
end

-- Dissect: Ask Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_cust_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_cust_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_cust_size.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_cust_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.ask_cust_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Dntt Market Size: The aggregated DNTT (Do Not Trade Through) Market Size on Ask Size.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_dntt_market_size = {}

-- Size: Ask Dntt Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_dntt_market_size.size = 4

-- Parse: Ask Dntt Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_dntt_market_size.parse = TvbRange.uint

-- Display: Ask Dntt Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_dntt_market_size.display = function(value)
  return "Ask Dntt Market Size: "..value
end

-- Dissect: Ask Dntt Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_dntt_market_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_dntt_market_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_dntt_market_size.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_dntt_market_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.ask_dntt_market_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Dntt Size: Aggregated Ask DNTT (Do not Trade Through) Limit Size

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_dntt_size = {}

-- Size: Ask Dntt Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_dntt_size.size = 4

-- Parse: Ask Dntt Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_dntt_size.parse = TvbRange.uint

-- Display: Ask Dntt Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_dntt_size.display = function(value)
  return "Ask Dntt Size: "..value
end

-- Dissect: Ask Dntt Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_dntt_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_dntt_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_dntt_size.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_dntt_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.ask_dntt_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Market Size: Aggregate market quantity on Ask side.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_market_size = {}

-- Size: Ask Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_market_size.size = 4

-- Parse: Ask Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_market_size.parse = TvbRange.uint

-- Display: Ask Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_market_size.display = function(value)
  return "Ask Market Size: "..value
end

-- Dissect: Ask Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_market_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_market_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_market_size.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_market_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.ask_market_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Price: Best ask price in fixed point format with 6 whole number places followed by 4 decimal
-- digits

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_price = {}

-- Size: Ask Price
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_price.size = 4

-- Parse: Ask Price
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_price.parse = TvbRange.int

-- Display: Ask Price
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_price.display = function(value)
  return "Ask Price: "..value
end

-- Translate: Ask Price
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Ask Price
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_price.parse(range)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_price.translate(raw)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.ask_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Pro Cust Size: Customer professional quantity on the ask side.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_pro_cust_size = {}

-- Size: Ask Pro Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_pro_cust_size.size = 4

-- Parse: Ask Pro Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_pro_cust_size.parse = TvbRange.uint

-- Display: Ask Pro Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_pro_cust_size.display = function(value)
  return "Ask Pro Cust Size: "..value
end

-- Dissect: Ask Pro Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_pro_cust_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_pro_cust_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_pro_cust_size.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_pro_cust_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.ask_pro_cust_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size: Aggregated number of contracts on the ask side being displayed in the options market at
-- the current time.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_size = {}

-- Size: Ask Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_size.size = 4

-- Parse: Ask Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_size.parse = TvbRange.uint

-- Display: Ask Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_size.display = function(value)
  return "Ask Size: "..value
end

-- Dissect: Ask Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_size.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.ask_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Cust Size: Customer quantity on the bid side.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_cust_size = {}

-- Size: Bid Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_cust_size.size = 4

-- Parse: Bid Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_cust_size.parse = TvbRange.uint

-- Display: Bid Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_cust_size.display = function(value)
  return "Bid Cust Size: "..value
end

-- Dissect: Bid Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_cust_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_cust_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_cust_size.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_cust_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.bid_cust_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Dntt Market Size: The aggregated DNTT (Do Not Trade Through) Market Size on Bid Size.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_dntt_market_size = {}

-- Size: Bid Dntt Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_dntt_market_size.size = 4

-- Parse: Bid Dntt Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_dntt_market_size.parse = TvbRange.uint

-- Display: Bid Dntt Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_dntt_market_size.display = function(value)
  return "Bid Dntt Market Size: "..value
end

-- Dissect: Bid Dntt Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_dntt_market_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_dntt_market_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_dntt_market_size.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_dntt_market_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.bid_dntt_market_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Dntt Size: Aggregated Bid DNTT (Do not Trade Through) Limit Size

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_dntt_size = {}

-- Size: Bid Dntt Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_dntt_size.size = 4

-- Parse: Bid Dntt Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_dntt_size.parse = TvbRange.uint

-- Display: Bid Dntt Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_dntt_size.display = function(value)
  return "Bid Dntt Size: "..value
end

-- Dissect: Bid Dntt Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_dntt_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_dntt_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_dntt_size.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_dntt_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.bid_dntt_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Market Size: The aggregate market size on Bid side.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_market_size = {}

-- Size: Bid Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_market_size.size = 4

-- Parse: Bid Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_market_size.parse = TvbRange.uint

-- Display: Bid Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_market_size.display = function(value)
  return "Bid Market Size: "..value
end

-- Dissect: Bid Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_market_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_market_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_market_size.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_market_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.bid_market_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price: Best bid price in fixed point format with 6 whole number places followed by 4 decimal
-- digits

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_price = {}

-- Size: Bid Price
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_price.size = 4

-- Parse: Bid Price
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_price.parse = TvbRange.int

-- Display: Bid Price
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Translate: Bid Price
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Bid Price
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_price.parse(range)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_price.translate(raw)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Pro Cust Size: Customer professional quantity on the bid side.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_pro_cust_size = {}

-- Size: Bid Pro Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_pro_cust_size.size = 4

-- Parse: Bid Pro Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_pro_cust_size.parse = TvbRange.uint

-- Display: Bid Pro Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_pro_cust_size.display = function(value)
  return "Bid Pro Cust Size: "..value
end

-- Dissect: Bid Pro Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_pro_cust_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_pro_cust_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_pro_cust_size.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_pro_cust_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.bid_pro_cust_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size: Aggregated number of contracts on the bid side being displayed in the options market at
-- the current time.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_size = {}

-- Size: Bid Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_size.size = 4

-- Parse: Bid Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_size.parse = TvbRange.uint

-- Display: Bid Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_size.display = function(value)
  return "Bid Size: "..value
end

-- Dissect: Bid Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_size.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type sent by the client

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_type = {}

-- Size: Client Packet Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_type.size = 1

-- Parse: Client Packet Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_type.display = function(value)
  return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_type.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Trading State

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.current_trading_state = {}

-- Size: Current Trading State
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.current_trading_state.size = 1

-- Parse: Current Trading State
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.current_trading_state.parse = TvbRange.string

-- Display: Current Trading State
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.current_trading_state.labels = {
  ["H"] = "Current Trading State: Halt In Effect (H)",
  ["T"] = "Current Trading State: Continuous Trading (T)",
  ["I"] = "Current Trading State: Pre Open (I)",
  ["O"] = "Current Trading State: Opening Auction (O)",
  ["R"] = "Current Trading State: Re Opening (R)",
  ["X"] = "Current Trading State: Closed (X)",
}

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.current_trading_state.display = function(value)
  return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.current_trading_state.labels[value] or "Current Trading State: Unknown("..value..")"
end

-- Dissect: Current Trading State
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.current_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.current_trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.current_trading_state.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.current_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.current_trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cust Size: Customer quantity on the bid or ask side.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.cust_size = {}

-- Size: Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.cust_size.size = 4

-- Parse: Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.cust_size.parse = TvbRange.uint

-- Display: Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.cust_size.display = function(value)
  return "Cust Size: "..value
end

-- Dissect: Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.cust_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.cust_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.cust_size.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.cust_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.cust_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debug Text: Free form human readable text

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.debug_text = {}

-- Display: Debug Text
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.debug_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Dntt Market Size: The aggregated DNTT (Do Not Trade Through) Market Size on Bid or Ask Size.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_market_size = {}

-- Size: Dntt Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_market_size.size = 4

-- Parse: Dntt Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_market_size.parse = TvbRange.uint

-- Display: Dntt Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_market_size.display = function(value)
  return "Dntt Market Size: "..value
end

-- Dissect: Dntt Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_market_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_market_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_market_size.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_market_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.dntt_market_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dntt Size: Aggregated DNTT (Do Not Trade Through) Limit Size

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_size = {}

-- Size: Dntt Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_size.size = 4

-- Parse: Dntt Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_size.parse = TvbRange.uint

-- Display: Dntt Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_size.display = function(value)
  return "Dntt Size: "..value
end

-- Dissect: Dntt Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_size.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.dntt_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Of Replay Sequence Number: Sequence number once the replay is complete.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_replay_sequence_number = {}

-- Size: End Of Replay Sequence Number
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_replay_sequence_number.size = 20

-- Display: End Of Replay Sequence Number
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_replay_sequence_number.display = function(value)
  return "End Of Replay Sequence Number: "..value
end

-- Dissect: End Of Replay Sequence Number
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_replay_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_replay_sequence_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_replay_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.end_of_replay_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: Refer to System Event Codes below

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.event_code = {}

-- Size: Event Code
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.event_code.size = 1

-- Parse: Event Code
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Opening Process (Q)",
  ["N"] = "Event Code: Start Of Normal Hours Closing Process (N)",
  ["L"] = "Event Code: Start Of Late Hours Closing Process (L)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
  ["W"] = "Event Code: End Of Wco Early Closing (W)",
}

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.event_code.display = function(value)
  return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.event_code.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Day: Day of the Month of expiration (1-31)

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_day = {}

-- Size: Expiration Day
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_day.size = 1

-- Parse: Expiration Day
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_day.parse = TvbRange.uint

-- Display: Expiration Day
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_day.display = function(value)
  return "Expiration Day: "..value
end

-- Dissect: Expiration Day
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_day.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_day.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_day.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.expiration_day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Month: Expiration Month of the option (1-12)

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_month = {}

-- Size: Expiration Month
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_month.size = 1

-- Parse: Expiration Month
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_month.parse = TvbRange.uint

-- Display: Expiration Month
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_month.display = function(value)
  return "Expiration Month: "..value
end

-- Dissect: Expiration Month
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_month.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_month.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_month.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.expiration_month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Year: Last two digits of the year of the option expiration

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_year = {}

-- Size: Expiration Year
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_year.size = 1

-- Parse: Expiration Year
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_year.parse = TvbRange.uint

-- Display: Expiration Year
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_year.display = function(value)
  return "Expiration Year: "..value
end

-- Dissect: Expiration Year
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_year.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_year.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_year.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.expiration_year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Explicit Strike Price: Explicit strike price. Refer to Data Types for field processing notes.
-- Zero (0) for Stock Leg.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.explicit_strike_price = {}

-- Size: Explicit Strike Price
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.explicit_strike_price.size = 4

-- Parse: Explicit Strike Price
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.explicit_strike_price.parse = TvbRange.int

-- Display: Explicit Strike Price
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.explicit_strike_price.display = function(value)
  return "Explicit Strike Price: "..value
end

-- Translate: Explicit Strike Price
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.explicit_strike_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Explicit Strike Price
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.explicit_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.explicit_strike_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.explicit_strike_price.parse(range)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.explicit_strike_price.translate(raw)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.explicit_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.explicit_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.leg_ratio = {}

-- Size: Leg Ratio
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.leg_ratio.size = 4

-- Parse: Leg Ratio
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.leg_ratio.parse = TvbRange.uint

-- Display: Leg Ratio
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.leg_ratio.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.leg_ratio.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Size: The aggregate market size on Bid or Ask side.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.market_size = {}

-- Size: Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.market_size.size = 4

-- Parse: Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.market_size.parse = TvbRange.uint

-- Display: Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.market_size.display = function(value)
  return "Market Size: "..value
end

-- Dissect: Market Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.market_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.market_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.market_size.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.market_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.market_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_count = {}

-- Size: Message Count
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_count.size = 2

-- Parse: Message Count
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_count.parse = TvbRange.uint

-- Display: Message Count
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_count.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_length = {}

-- Size: Message Length
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_length.size = 2

-- Parse: Message Length
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_length.parse = TvbRange.uint

-- Display: Message Length
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_length.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_type = {}

-- Size: Message Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_type.size = 1

-- Parse: Message Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_type.labels = {
  ["S"] = "Message Type: System Event Message (S)",
  ["s"] = "Message Type: Complex Strategy Directory Message (s)",
  ["H"] = "Message Type: Strategy Trading Action Message (H)",
  ["E"] = "Message Type: Strategy Best Bid And Ask Update Message (E)",
  ["c"] = "Message Type: Strategy Best Bid Update Message (c)",
  ["d"] = "Message Type: Strategy Best Ask Update Message (d)",
}

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_type.display = function(value)
  return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_type.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Legs: Number of legs in the strategy

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.number_of_legs = {}

-- Size: Number Of Legs
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.number_of_legs.size = 1

-- Parse: Number Of Legs
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.number_of_legs.parse = TvbRange.uint

-- Display: Number Of Legs
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.number_of_legs.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.number_of_legs.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Id: Option ID for this leg, valid for the trading day.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.option_id = {}

-- Size: Option Id
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.option_id.size = 4

-- Parse: Option Id
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.option_id.parse = TvbRange.uint

-- Display: Option Id
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.option_id.display = function(value)
  return "Option Id: "..value
end

-- Dissect: Option Id
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.option_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.option_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.option_id.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.option_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.option_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.option_type = {}

-- Size: Option Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.option_type.size = 1

-- Parse: Option Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.option_type.parse = TvbRange.string

-- Display: Option Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.option_type.display = function(value)
  if value == "C" then
    return "Option Type: Call Option (C)"
  end
  if value == "P" then
    return "Option Type: Put Option (P)"
  end
  if value == " " then
    return "Option Type: Stock Leg (<whitespace>)"
  end

  return "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.option_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.option_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.option_type.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of data message not including this field

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_length = {}

-- Size: Packet Length
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_length.size = 2

-- Parse: Packet Length
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_length.parse = TvbRange.uint

-- Display: Packet Length
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_length.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_length.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.password = {}

-- Size: Password
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.password.size = 10

-- Display: Password
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.password.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Best bid or ask price in fixed point format with 6 whole number places followed by 4
-- decimal digits

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.price = {}

-- Size: Price
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.price.size = 4

-- Parse: Price
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.price.parse = TvbRange.int

-- Display: Price
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.price.translate = function(raw)
  return raw/10000
end

-- Dissect: Price
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.price.parse(range)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.price.translate(raw)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pro Cust Size: Customer professional quantity on the bid or ask side.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.pro_cust_size = {}

-- Size: Pro Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.pro_cust_size.size = 4

-- Parse: Pro Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.pro_cust_size.parse = TvbRange.uint

-- Display: Pro Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.pro_cust_size.display = function(value)
  return "Pro Cust Size: "..value
end

-- Dissect: Pro Cust Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.pro_cust_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.pro_cust_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.pro_cust_size.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.pro_cust_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.pro_cust_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Condition

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.quote_condition = {}

-- Size: Quote Condition
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.quote_condition.size = 1

-- Parse: Quote Condition
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.quote_condition.parse = TvbRange.string

-- Display: Quote Condition
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.quote_condition.display = function(value)
  return "Quote Condition: "..value
end

-- Dissect: Quote Condition
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.quote_condition.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.quote_condition.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reject_reason_code = {}

-- Size: Reject Reason Code
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reject_reason_code.size = 1

-- Parse: Reject Reason Code
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reject_reason_code.display = function(value)
  return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reject_reason_code.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reject_reason_code.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.requested_sequence_number = {}

-- Size: Requested Sequence Number
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.requested_session = {}

-- Size: Requested Session
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.requested_session.size = 10

-- Display: Requested Session
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 16: Reserved for future use.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reserved_16 = {}

-- Size: Reserved 16
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reserved_16.size = 16

-- Parse: Reserved 16
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reserved_16.parse = TvbRange.bytes

-- Display: Reserved 16
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reserved_16.display = function(value)
  return "Reserved 16: "..value
end

-- Dissect: Reserved 16
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reserved_16.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reserved_16.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.reserved_16, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Denotes the option root symbol (security symbol)

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.security_symbol = {}

-- Size: Security Symbol
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.security_symbol.size = 8

-- Display: Security Symbol
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequence_number = {}

-- Size: Sequence Number
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequence_number.size = 8

-- Parse: Sequence Number
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequence_number.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Value identifying sequenced message type

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_message_type = {}

-- Size: Sequenced Message Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_message_type.labels = {
  ["S"] = "Sequenced Message Type: System Event Message (S)",
  ["s"] = "Sequenced Message Type: Complex Strategy Directory Message (s)",
  ["H"] = "Sequenced Message Type: Strategy Trading Action Message (H)",
  ["E"] = "Sequenced Message Type: Strategy Best Bid And Ask Update Message (E)",
  ["c"] = "Sequenced Message Type: Strategy Best Bid Update Message (c)",
  ["d"] = "Sequenced Message Type: Strategy Best Ask Update Message (d)",
  ["M"] = "Sequenced Message Type: End Of Replay Sequence Message (M)",
}

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_message_type.display = function(value)
  return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_message_type.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type sent by the server

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_type = {}

-- Size: Server Packet Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_type.size = 1

-- Parse: Server Packet Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_type.display = function(value)
  return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_type.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.session = {}

-- Size: Session
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.session.size = 10

-- Display: Session
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.session.size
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

  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Indicates the side of the leg

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.side = {}

-- Size: Side
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.side.size = 1

-- Parse: Side
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.side.parse = TvbRange.string

-- Display: Side
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
}

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.side.display = function(value)
  return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.side.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.side.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size: Aggregated number of contracts on the bid or ask side being displayed in the options market
-- at the current time.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.size = {}

-- Size: Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.size.size = 4

-- Parse: Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.size.parse = TvbRange.uint

-- Display: Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.size.display = function(value)
  return "Size: "..value
end

-- Dissect: Size
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.size.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Id: Option ID assigned daily. Valid for trading day

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_id = {}

-- Size: Strategy Id
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_id.size = 4

-- Parse: Strategy Id
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_id.parse = TvbRange.uint

-- Display: Strategy Id
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_id.display = function(value)
  return "Strategy Id: "..value
end

-- Dissect: Strategy Id
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_id.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.strategy_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Type

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_type = {}

-- Size: Strategy Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_type.size = 1

-- Parse: Strategy Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_type.parse = TvbRange.string

-- Display: Strategy Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_type.labels = {
  ["V"] = "Strategy Type: Vertical Spread (V)",
  ["T"] = "Strategy Type: Time Spread (T)",
  ["D"] = "Strategy Type: Diagonal Spread (D)",
  ["S"] = "Strategy Type: Straddle (S)",
  ["G"] = "Strategy Type: Strangle (G)",
  ["C"] = "Strategy Type: Combo (C)",
  ["R"] = "Strategy Type: Risk Reversal (R)",
  ["A"] = "Strategy Type: Ratio Spread (A)",
  ["B"] = "Strategy Type: Box Spread (B)",
  ["F"] = "Strategy Type: Butterfly Spread (F)",
  ["U"] = "Strategy Type: Custom (U)",
}

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_type.display = function(value)
  return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_type.labels[value] or "Strategy Type: Unknown("..value..")"
end

-- Dissect: Strategy Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_type.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.strategy_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Nanoseconds since midnight.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp = {}

-- Size: Timestamp
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp.size = 8

-- Parse: Timestamp
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tracking Number: Internal system tracking number

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.tracking_number = {}

-- Size: Tracking Number
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.tracking_number.size = 2

-- Parse: Tracking Number
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.tracking_number.parse = TvbRange.uint

-- Display: Tracking Number
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.tracking_number.display = function(value)
  return "Tracking Number: "..value
end

-- Dissect: Tracking Number
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.tracking_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.tracking_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.tracking_number.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.tracking_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.tracking_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Underlying Symbol for the strategy. All legs in this strategy belong to this
-- Underlying

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.underlying_symbol = {}

-- Size: Underlying Symbol
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.underlying_symbol.size = 13

-- Display: Underlying Symbol
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_message = {}

-- Display: Unsequenced Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect runtime sized field: Unsequenced Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_message.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.unsequenced_message, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Value identifying unsequenced message type

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_message_type.display = function(value)
  return "Unsequenced Message Type: "..value
end

-- Dissect: Unsequenced Message Type
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_message_type.parse(range)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.username = {}

-- Size: Username
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.username.size = 6

-- Display: Username
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.username.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq PhlxOptions SpreadTopOfMarket Itch 2.1
-----------------------------------------------------------------------

-- ***********************************************************************
-- Strategy Best Ask Update Message: Strategy Best bid OR ask update. Quote update ask side.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_ask_update_message = {}

-- Size: Strategy Best Ask Update Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_ask_update_message.size =
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.tracking_number.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_id.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.quote_condition.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.market_size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.price.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.cust_size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.pro_cust_size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_market_size.size

-- Display: Strategy Best Ask Update Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_ask_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Best Ask Update Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_ask_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Quote Condition: Alpha
  index, quote_condition = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.quote_condition.dissect(buffer, index, packet, parent)

  -- Market Size: Integer
  index, market_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.market_size.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.price.dissect(buffer, index, packet, parent)

  -- Size: Integer
  index, size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.size.dissect(buffer, index, packet, parent)

  -- Cust Size: Integer
  index, cust_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.cust_size.dissect(buffer, index, packet, parent)

  -- Pro Cust Size: Integer
  index, pro_cust_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.pro_cust_size.dissect(buffer, index, packet, parent)

  -- Dntt Size: Integer
  index, dntt_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_size.dissect(buffer, index, packet, parent)

  -- Dntt Market Size: Integer
  index, dntt_market_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_market_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Strategy Best Ask Update Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_ask_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.strategy_best_ask_update_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_ask_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_ask_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_ask_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Strategy Best Bid Update Message: Strategy Best bid OR ask update. Quote update bid side.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_bid_update_message = {}

-- Size: Strategy Best Bid Update Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_bid_update_message.size =
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.tracking_number.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_id.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.quote_condition.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.market_size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.price.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.cust_size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.pro_cust_size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_market_size.size

-- Display: Strategy Best Bid Update Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_bid_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Best Bid Update Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_bid_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Quote Condition: Alpha
  index, quote_condition = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.quote_condition.dissect(buffer, index, packet, parent)

  -- Market Size: Integer
  index, market_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.market_size.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.price.dissect(buffer, index, packet, parent)

  -- Size: Integer
  index, size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.size.dissect(buffer, index, packet, parent)

  -- Cust Size: Integer
  index, cust_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.cust_size.dissect(buffer, index, packet, parent)

  -- Pro Cust Size: Integer
  index, pro_cust_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.pro_cust_size.dissect(buffer, index, packet, parent)

  -- Dntt Size: Integer
  index, dntt_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_size.dissect(buffer, index, packet, parent)

  -- Dntt Market Size: Integer
  index, dntt_market_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dntt_market_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Strategy Best Bid Update Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_bid_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.strategy_best_bid_update_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_bid_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_bid_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_bid_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Strategy Best Bid And Ask Update Message: The options system will continuously calculate its best
-- bid and ask position for active strategies on the options market during the trading day.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_bid_and_ask_update_message = {}

-- Size: Strategy Best Bid And Ask Update Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_bid_and_ask_update_message.size =
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.tracking_number.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_id.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.quote_condition.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_market_size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_price.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_cust_size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_pro_cust_size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_dntt_size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_dntt_market_size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_market_size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_price.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_cust_size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_pro_cust_size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_dntt_size.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_dntt_market_size.size

-- Display: Strategy Best Bid And Ask Update Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_bid_and_ask_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Best Bid And Ask Update Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_bid_and_ask_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Quote Condition: Alpha
  index, quote_condition = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.quote_condition.dissect(buffer, index, packet, parent)

  -- Bid Market Size: Integer
  index, bid_market_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_market_size.dissect(buffer, index, packet, parent)

  -- Bid Price: Integer
  index, bid_price = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_price.dissect(buffer, index, packet, parent)

  -- Bid Size: Integer
  index, bid_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_size.dissect(buffer, index, packet, parent)

  -- Bid Cust Size: Integer
  index, bid_cust_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_cust_size.dissect(buffer, index, packet, parent)

  -- Bid Pro Cust Size: Integer
  index, bid_pro_cust_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_pro_cust_size.dissect(buffer, index, packet, parent)

  -- Bid Dntt Size: Integer
  index, bid_dntt_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_dntt_size.dissect(buffer, index, packet, parent)

  -- Bid Dntt Market Size: Integer
  index, bid_dntt_market_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.bid_dntt_market_size.dissect(buffer, index, packet, parent)

  -- Ask Market Size: Integer
  index, ask_market_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_market_size.dissect(buffer, index, packet, parent)

  -- Ask Price: Integer
  index, ask_price = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_price.dissect(buffer, index, packet, parent)

  -- Ask Size: Integer
  index, ask_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_size.dissect(buffer, index, packet, parent)

  -- Ask Cust Size: Integer
  index, ask_cust_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_cust_size.dissect(buffer, index, packet, parent)

  -- Ask Pro Cust Size: Integer
  index, ask_pro_cust_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_pro_cust_size.dissect(buffer, index, packet, parent)

  -- Ask Dntt Size: Integer
  index, ask_dntt_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_dntt_size.dissect(buffer, index, packet, parent)

  -- Ask Dntt Market Size: Integer
  index, ask_dntt_market_size = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.ask_dntt_market_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Strategy Best Bid And Ask Update Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_bid_and_ask_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.strategy_best_bid_and_ask_update_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_bid_and_ask_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_bid_and_ask_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_bid_and_ask_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Strategy Trading Action Message: The options system uses this administrative message to indicate
-- the current trading status of an index or equity option within the options market.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_trading_action_message = {}

-- Size: Strategy Trading Action Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_trading_action_message.size =
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.tracking_number.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_id.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.current_trading_state.size

-- Display: Strategy Trading Action Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Trading Action Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Current Trading State: Alphabetic
  index, current_trading_state = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.current_trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Strategy Trading Action Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.strategy_trading_action_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Information

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.leg_information = {}

-- Size: Leg Information
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.leg_information.size =
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.option_id.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.security_symbol.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_year.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_month.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_day.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.explicit_strike_price.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.option_type.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.side.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.leg_ratio.size

-- Display: Leg Information
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.leg_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Leg Information
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.leg_information.fields = function(buffer, offset, packet, parent, leg_information_index)
  local index = offset

  -- Implicit Leg Information Index
  if leg_information_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.leg_information_index, leg_information_index)
    tree.set_generated(iteration)
  end

  -- Option Id: Integer
  index, option_id = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.option_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration Year: Integer
  index, expiration_year = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_year.dissect(buffer, index, packet, parent)

  -- Expiration Month: Integer
  index, expiration_month = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_month.dissect(buffer, index, packet, parent)

  -- Expiration Day: Integer
  index, expiration_day = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.expiration_day.dissect(buffer, index, packet, parent)

  -- Explicit Strike Price: Integer
  index, explicit_strike_price = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.explicit_strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: Alpha
  index, option_type = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.option_type.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.side.dissect(buffer, index, packet, parent)

  -- Leg Ratio: Integer
  index, leg_ratio = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.leg_ratio.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Leg Information
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.leg_information.dissect = function(buffer, offset, packet, parent, leg_information_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.leg_information, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.leg_information.fields(buffer, offset, packet, parent, leg_information_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.leg_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.leg_information.fields(buffer, offset, packet, parent, leg_information_index)
  end
end

-- ***********************************************************************
-- Complex Strategy Directory Message: A Complex Strategy Directory Message containing the strategy
-- definition will be sent whenever a complex order is added in the system.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.complex_strategy_directory_message = {}

-- Calculate size of: Complex Strategy Directory Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.complex_strategy_directory_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.tracking_number.size

  index = index + nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp.size

  index = index + nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_id.size

  index = index + nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_type.size

  index = index + nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.underlying_symbol.size

  index = index + nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reserved_16.size

  index = index + nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.number_of_legs.size

  -- Calculate field size from count
  local leg_information_count = buffer(offset + index - 1, 1):uint()
  index = index + leg_information_count * 25

  return index
end

-- Display: Complex Strategy Directory Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.complex_strategy_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Strategy Directory Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.complex_strategy_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Strategy Type: Alphanumeric
  index, strategy_type = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_type.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Reserved 16: Alpha
  if show.padding then
    index, reserved_16 = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reserved_16.size
  end

  -- Number Of Legs: Integer
  index, number_of_legs = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.number_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Leg Information
  for leg_information_index = 1, number_of_legs do
    index, leg_information = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.leg_information.dissect(buffer, index, packet, parent, leg_information_index)
  end

  return index
end

-- Dissect: Complex Strategy Directory Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.complex_strategy_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.complex_strategy_directory_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.complex_strategy_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.complex_strategy_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.complex_strategy_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The system event message type is used to signal a market or data feed
-- handler event.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.system_event_message = {}

-- Size: System Event Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.system_event_message.size =
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.tracking_number.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.event_code.size

-- Display: System Event Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Udp Payload: Branch

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.udp_payload = {}

-- Dispatch: Udp Payload
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.udp_payload.dispatch = {
  ["S"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.system_event_message.dissect,
  ["s"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.complex_strategy_directory_message.dissect,
  ["H"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_trading_action_message.dissect,
  ["E"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_bid_and_ask_update_message.dissect,
  ["c"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_bid_update_message.dissect,
  ["d"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_ask_update_message.dissect,
}

-- Dissect: Udp Payload
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.udp_payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.udp_payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_header = {}

-- Size: Message Header
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_header.size =
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_length.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_type.size

-- Display: Message Header
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 6 values
  index, message_type = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.message_header, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message = {}

-- Read runtime size of: Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.message_sequence_number, UInt64.new(nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Udp Payload: Runtime Type with 6 branches
  index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.udp_payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.message, buffer(offset, 0))
    local current = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_session = {}

-- Display: End Of Session
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.heartbeat = {}

-- Display: Heartbeat
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.messages = {}

-- Dispatch: Messages
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.messages.dispatch = {
  [0] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.heartbeat.dissect,
  [65535] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_session.dissect,
}

-- Dissect: Messages
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 2):uint()

    -- Runtime Size Of: Message
    local size_of_message = message_length + 2

    -- Message: Struct of 2 fields
    offset = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_header = {}

-- Size: Packet Header
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_header.size =
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.session.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequence_number.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_count.size

-- Display: Packet Header
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet = {}

-- Verify required size of Udp packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_header.size
end

-- Dissect Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end

-- ***********************************************************************
-- End Of Session Packet: SoupBinTCP server signals end of session; client may now disconnect.
-- Carries no payload

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_session_packet = {}

-- Display: End Of Session Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_session_packet.display = function(packet, parent, length)
  return "End Of Session Packet"
end


-- Dissect: End Of Session Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_session_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_session_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat Packet: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_heartbeat_packet = {}

-- Display: Server Heartbeat Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_heartbeat_packet.display = function(packet, parent, length)
  return "Server Heartbeat Packet"
end


-- Dissect: Server Heartbeat Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_heartbeat_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_heartbeat_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- End Of Replay Sequence Message: The End of replay Sequence message reflects the sequence number
-- at the time replay of existing messages is complete.

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_replay_sequence_message = {}

-- Size: End Of Replay Sequence Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_replay_sequence_message.size =
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_replay_sequence_number.size

-- Display: End Of Replay Sequence Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_replay_sequence_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Replay Sequence Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_replay_sequence_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- End Of Replay Sequence Number: Alphanumeric
  index, end_of_replay_sequence_number = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_replay_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Replay Sequence Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_replay_sequence_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.end_of_replay_sequence_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_replay_sequence_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_replay_sequence_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_replay_sequence_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_message = {}

-- Dispatch: Sequenced Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_message.dispatch = {
  ["S"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.system_event_message.dissect,
  ["s"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.complex_strategy_directory_message.dissect,
  ["H"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_trading_action_message.dissect,
  ["E"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_bid_and_ask_update_message.dissect,
  ["c"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_bid_update_message.dissect,
  ["d"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.strategy_best_ask_update_message.dissect,
  ["M"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_replay_sequence_message.dissect,
}

-- Dissect: Sequenced Message
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.accepted_sequence_number.current)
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
          local sequence = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.stream_frame ~= packet.number or nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.stream_occurrence >= #memo then
          nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.stream_frame = packet.number
          nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.stream_occurrence = 0
        end
        nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.stream_occurrence = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.stream_occurrence + 1
        local value = memo[nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 7 values
  index, sequenced_message_type = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 7 branches
  index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.sequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_rejected_packet = {}

-- Size: Login Rejected Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_rejected_packet.size =
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reject_reason_code.size

-- Display: Login Rejected Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.login_rejected_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_accepted_packet = {}

-- Size: Login Accepted Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_accepted_packet.size =
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.accepted_session.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.accepted_sequence_number.size

-- Display: Login Accepted Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.login_accepted_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.debug_packet = {}

-- Calculate size of: Debug Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.debug_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_payload = {}

-- Dispatch: Server Payload
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_payload.dispatch = {
  ["+"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.debug_packet.dissect,
  ["A"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_accepted_packet.dissect,
  ["J"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_rejected_packet.dissect,
  ["S"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.sequenced_data_packet.dissect,
  ["H"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_heartbeat_packet.dissect,
  ["Z"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.end_of_session_packet.dissect,
}

-- Dissect: Server Payload
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: Packet header of a packet sent by the server

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_header = {}

-- Size: Server Packet Header
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_header.size =
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_length.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_type.size

-- Display: Server Packet Header
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.server_packet_header, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_header.size then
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

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet = {}

-- Verify required size of Tcp packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet_header.size
end

-- Dissect Server Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
  end
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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
-- Logout Request Packet: SoupBinTCP client requests session logout; server completes any in-flight
-- messages then closes. Carries no payload

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.logout_request_packet = {}

-- Display: Logout Request Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.logout_request_packet.display = function(packet, parent, length)
  return "Logout Request Packet"
end


-- Dissect: Logout Request Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.logout_request_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.logout_request_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat Packet: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_heartbeat_packet = {}

-- Display: Client Heartbeat Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_heartbeat_packet.display = function(packet, parent, length)
  return "Client Heartbeat Packet"
end


-- Dissect: Client Heartbeat Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_heartbeat_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_heartbeat_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String
  index, unsequenced_message_type = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Unsequenced Message
  local size_of_unsequenced_message = packet_length - 2

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_message.dissect(buffer, index, packet, parent, size_of_unsequenced_message)

  return index
end

-- Dissect: Unsequenced Data Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_request_packet = {}

-- Size: Login Request Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_request_packet.size =
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.username.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.password.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.requested_session.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.requested_sequence_number.size

-- Display: Login Request Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.login_request_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_payload = {}

-- Dispatch: Client Payload
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_payload.dispatch = {
  ["+"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.debug_packet.dissect,
  ["L"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.login_request_packet.dissect,
  ["U"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.unsequenced_data_packet.dissect,
  ["R"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_heartbeat_packet.dissect,
  ["O"] = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.logout_request_packet.dissect,
}

-- Dissect: Client Payload
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: Packet header of a packet sent by the client

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_header = {}

-- Size: Client Packet Header
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_header.size =
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_length.size + 
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_type.size

-- Display: Client Packet Header
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.client_packet_header, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_header.size then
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

nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet = {}

-- Verify required size of Tcp packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet_header.size
end

-- Dissect Client Packet
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.init()
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.accepted_sequence_number.current = nil
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.conversation.current = nil
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.conversation.flows = {}
end

-- Connection roles for Nasdaq PhlxOptions SpreadTopOfMarket Itch 2.1: Client is the initiator, Server is the acceptor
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
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.role = function(packet, buffer)
  if omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.acceptor_port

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
  end

  local sender_initiated = initiators[key] == sender

  if omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.prefs.swap_sides then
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
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nasdaq PhlxOptions SpreadTopOfMarket Itch 2.1
function omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.name

  if packet.port_type == 2 then
    local role = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.role(packet, buffer)

    if role == "initiator" then
      -- Dissect protocol
      local protocol = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1, buffer(), omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.description, "("..buffer:len().." Bytes)")
      return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet.dissect(buffer, packet, protocol)
    end

    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1, buffer(), omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.description, "("..buffer:len().." Bytes)")
    return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet.dissect(buffer, packet, protocol)
  end

  if packet.port_type == 3 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1, buffer(), omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.description, "("..buffer:len().." Bytes)")
    return nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet.dissect(buffer, packet, protocol)
  end
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet.fingerprint = function(buffer)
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

  -- Client Heartbeat Packet
  if client_packet_type == "R" then
    return true
  end

  -- Logout Request Packet
  if client_packet_type == "O" then
    return true
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet.fingerprint = function(buffer)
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

  -- Server Heartbeat Packet
  if server_packet_type == "H" then
    return true
  end

  -- End Of Session Packet
  if server_packet_type == "Z" then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq PhlxOptions SpreadTopOfMarket Itch 2.1 (Tcp)
local function omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1
  omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq PhlxOptions SpreadTopOfMarket Itch 2.1 (Tcp)
local function omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1
  omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq PhlxOptions SpreadTopOfMarket Itch 2.1 (Udp)
local function omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1
  omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq PhlxOptions SpreadTopOfMarket Itch 2.1 (Tcp): apply the heuristic of the sender's connection role
local function omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1_tcp_heuristic(buffer, packet, parent)
  local role = nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.role(packet)
  local initiator = omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1_tcp_initiator_heuristic
  local acceptor = omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1.swap(packet)

  return false
end

-- Register Heuristics for Nasdaq PhlxOptions SpreadTopOfMarket Itch 2.1
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1:register_heuristic("tcp", omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1_tcp_heuristic)
omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1:register_heuristic("udp", omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1_udp_heuristic)

-- Register Nasdaq PhlxOptions SpreadTopOfMarket Itch 2.1 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1)

-- Register Nasdaq PhlxOptions SpreadTopOfMarket Itch 2.1 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_phlxoptions_spreadtopofmarket_itch_v2_1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 2.1
--   Date: Monday, September 15, 2025
--   Specification: Options_Spread_Feed_2.1.pdf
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
