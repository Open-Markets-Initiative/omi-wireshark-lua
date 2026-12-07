-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NsmEquities TotalView Glimpse 5.0.2015 Protocol
local omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015 = Proto("Omi.Nasdaq.NsmEquities.TotalView.Glimpse.v5.0.2015", "Nasdaq NsmEquities TotalView Glimpse 5.0.2015")

-- Protocol table
local nasdaq_nsmequities_totalview_glimpse_v5_0_2015 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NsmEquities TotalView Glimpse 5.0.2015 Fields
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.accepted_session = ProtoField.new("Accepted Session", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.attribution = ProtoField.new("Attribution", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.attribution", ftypes.STRING, nil, nil, nil, "NASDAQ market participant identifier associated with the entered order.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.authenticity = ProtoField.new("Authenticity", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.authenticity", ftypes.STRING, nil, nil, nil, "Denotes if an issue or quoting participant record is set-up in NASDAQ systems in a live/production, test, or demo state. Please note that firms should only show live issues and quoting participants on public quotation displays.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.buy_sell_indicator = ProtoField.new("Buy Sell Indicator", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.buysellindicator", ftypes.STRING, nil, nil, nil, "The type of order being added.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.client_packet_type = ProtoField.new("Packet Type", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.debug_text = ProtoField.new("Debug Text", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.etp_flag = ProtoField.new("Etp Flag", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.etpflag", ftypes.STRING, nil, nil, nil, "Indicates whether the security is an exchange traded product (ETP)")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.etp_leverage_factor = ProtoField.new("Etp Leverage Factor", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.etpleveragefactor", ftypes.UINT32, nil, nil, nil, "Tracks the integral relationship of the ETP to the underlying index. Example: If the underlying Index increases by a value of 1 and the ETP's Leverage factor is 3, indicates the ETF will increase/decrease (see Inverse) by 3. Note: Leverage Factor of 1 indicates the ETP is NOT leveraged. This field is used for LULD Tier I price band calculation purposes.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.event_code = ProtoField.new("Event Code", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.eventcode", ftypes.STRING, nil, nil, nil, "See System Event Codes below.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.financial_status_indicator = ProtoField.new("Financial Status Indicator", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.financialstatusindicator", ftypes.STRING, nil, nil, nil, "For NASDAQ-listed issues, this field indicates when a firm is not in compliance with NASDAQ continued listing requirements.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.interest_flag = ProtoField.new("Interest Flag", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.interestflag", ftypes.STRING, nil, nil, nil, "Identifies the retail interest indication for the issue.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.inverse_indicator = ProtoField.new("Inverse Indicator", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.inverseindicator", ftypes.STRING, nil, nil, nil, "Indicates the directional relationship between the ETP and Underlying index.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.ipo_flag = ProtoField.new("Ipo Flag", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.ipoflag", ftypes.STRING, nil, nil, nil, "Indicates if the NASDAQ security is set up for IPO release. This field is intended to help NASDAQ market participant firms comply with FINRA Rule 5131(b).")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.issue_classification = ProtoField.new("Issue Classification", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.issueclassification", ftypes.STRING, nil, nil, nil, "Identifies the security class for the issue as assigned by NASDAQ. See Appendix for allowable values.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.issue_sub_type = ProtoField.new("Issue Sub Type", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.issuesubtype", ftypes.STRING, nil, nil, nil, "Identifies the security sub-type for the issue as assigned by NASDAQ. See Appendix for allowable values.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.itch_sequence_number = ProtoField.new("Itch Sequence Number", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.itchsequencenumber", ftypes.UINT64, nil, nil, nil, "NASDAQ TotalView-ITCH 5.0 sequence number when the NASDAQ GLIMPSE 5.0 snapshot was taken. Note: While NASDAQ TotalView-ITCH 5.0 is a binary data feed, the SoupBINTCP protocol uses ASCII characters for the sequence number in the logon request message format.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.luld_reference_price_tier = ProtoField.new("Luld Reference Price Tier", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.luldreferencepricetier", ftypes.STRING, nil, nil, nil, "Indicates which Limit Up / Limit Down price band calculation parameter is to be used for the instrument. Refer to LULD Rule for details.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.market_category = ProtoField.new("Market Category", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.marketcategory", ftypes.STRING, nil, nil, nil, "Indicates Listing market or listing market tier for the issue")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.order_reference_number = ProtoField.new("Order Reference Number", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.orderreferencenumber", ftypes.UINT64, nil, nil, nil, "The unique reference number assigned to the new order at the time of receipt.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.packet_length = ProtoField.new("Packet Length", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.password = ProtoField.new("Password", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.price = ProtoField.new("Price", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.price", ftypes.DOUBLE, nil, nil, nil, "The display price of the new order. Refer to Data Types for field processing notes.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.reason = ProtoField.new("Reason", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.reason", ftypes.STRING, nil, nil, nil, "Trading Action reason.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.reg_sho_action = ProtoField.new("Reg Sho Action", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.regshoaction", ftypes.STRING, nil, nil, nil, "Denotes the Reg SHO Short Sale Price Test Restriction status for the issue at the time of the message dissemination.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.requested_session = ProtoField.new("Requested Session", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.reserved_1 = ProtoField.new("Reserved 1", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.round_lot_size = ProtoField.new("Round Lot Size", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.roundlotsize", ftypes.UINT32, nil, nil, nil, "Indicates the number of shares that represent a round lot for the issue")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.round_lots_only = ProtoField.new("Round Lots Only", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.roundlotsonly", ftypes.STRING, nil, nil, nil, "Indicates if NASDAQ system limits order entry for issue")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.server_packet_type = ProtoField.new("Packet Type", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.shares = ProtoField.new("Shares", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.shares", ftypes.UINT32, nil, nil, nil, "The total number of shares associated with the order being added to the book.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.short_sale_threshold_indicator = ProtoField.new("Short Sale Threshold Indicator", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.shortsalethresholdindicator", ftypes.STRING, nil, nil, nil, "Indicates if a security is subject to mandatory close-out of short sales under SEC Rule 203(b)(3).")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.stock = ProtoField.new("Stock", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.stock", ftypes.STRING, nil, nil, nil, "Stock symbol, right padded with spaces")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.stock_locate = ProtoField.new("Stock Locate", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.stocklocate", ftypes.UINT16, nil, nil, nil, "Always 0")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.timestamp", ftypes.UINT64, nil, nil, nil, "Nanoseconds since midnight.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.tracking_number = ProtoField.new("Tracking Number", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.trackingnumber", ftypes.UINT16, nil, nil, nil, "NASDAQ OMX internal tracking number")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.trading_state = ProtoField.new("Trading State", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.tradingstate", ftypes.STRING, nil, nil, nil, "Indicates the trading state for the issue at the time of the GLIMPSE transmission.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "The unsequenced (client to server) message carried by the packet, opaque bytes unless an application source dispatches it")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.username = ProtoField.new("Username", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.username", ftypes.STRING, nil, nil, nil, "Session username")

-- Nasdaq NsmEquities TotalView Glimpse 5.0.2015 Framing
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.client_packet = ProtoField.new("Packet", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.client_packet_header = ProtoField.new("Packet Header", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.server_packet = ProtoField.new("Packet", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.server_packet_header = ProtoField.new("Packet Header", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Nasdaq NsmEquities TotalView 5.0.2015 Application Messages
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.add_order_message = ProtoField.new("Add Order Message", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.addordermessage", ftypes.STRING, nil, nil, nil, "Add Order - No MPID Attribution Message. This message will be generated for unattributed orders accepted by the NASDAQ system.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.add_order_mpid_attribution_message = ProtoField.new("Add Order Mpid Attribution Message", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.addordermpidattributionmessage", ftypes.STRING, nil, nil, nil, "Add Order with MPID Attribution Message. This message will be generated for attributed orders and quotations accepted by the NASDAQ system.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.end_of_snapshot_message = ProtoField.new("End Of Snapshot Message", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.endofsnapshotmessage", ftypes.STRING, nil, nil, nil, "The Snapshot message reflects the NASDAQ TotalView-ITCH 5.0 sequence number at the time that the NASDAQ GLIMPSE 5.0 spin was requested.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.reg_sho_restriction_message = ProtoField.new("Reg Sho Restriction Message", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.regshorestrictionmessage", ftypes.STRING, nil, nil, nil, "Reg SHO Short Sale Price Test Restricted Indicator")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.retail_price_improvement_indicator_message = ProtoField.new("Retail Price Improvement Indicator Message", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.retailpriceimprovementindicatormessage", ftypes.STRING, nil, nil, nil, "Identifies a retail interest indication of the Bid, Ask or both the Bid and Ask for NASDAQ-listed securities.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.stock_directory_message = ProtoField.new("Stock Directory Message", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.stockdirectorymessage", ftypes.STRING, nil, nil, nil, "At the start of each GLIMPSE transmission, NASDAQ will disseminate stock directory messages for all symbols in NASDAQ execution system for the current trading day. Please note that the Symbol Directory spin may include halted issues. Firms must process the Trading Action message for current trading state information.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.stock_trading_action_message = ProtoField.new("Stock Trading Action Message", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.stocktradingactionmessage", ftypes.STRING, nil, nil, nil, "In the GLIMPSE transmission, NASDAQ will send out a Stock Trading Action message for only those NASDAQ, NYSE, NYSE Amex, NYSE Arca and BATS issues that were eligible for trading during the current trading session.")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.systemeventmessage", ftypes.STRING, nil, nil, nil, "NASDAQ GLIMPSE product is designed to support the same system event messages as the NASDAQ TotalView-ITCH feed. On GLIMPSE, NASDAQ will send out system event messages for those events that occurred up to the time of the NASDAQ GLIMPSE snapshot request.")

-- Nasdaq NsmEquities TotalView 5.0.2015 Session Messages
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.clientheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.debug_packet = ProtoField.new("Debug Packet", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.endofsession", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.login_request_packet = ProtoField.new("Login Request Packet", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.logout_request = ProtoField.new("Logout Request", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.logoutrequest", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.serverheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Nasdaq NsmEquities TotalView Glimpse 5.0.2015 Generated Fields
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "nasdaq.nsmequities.totalview.glimpse.v5.0.2015.sequenceddatapacketsequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.experts.not_a_number = ProtoExpert.new("nasdaq.nsmequities.totalview.glimpse.v5.0.2015.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.experts.undecoded = ProtoExpert.new("nasdaq.nsmequities.totalview.glimpse.v5.0.2015.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.experts.trailing_bytes = ProtoExpert.new("nasdaq.nsmequities.totalview.glimpse.v5.0.2015.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.experts.packet_length_too_small = ProtoExpert.new("nasdaq.nsmequities.totalview.glimpse.v5.0.2015.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Nasdaq NsmEquities TotalView Glimpse 5.0.2015 Formatting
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
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp_format = 3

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

-- Nasdaq NsmEquities TotalView Glimpse 5.0.2015 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.padding = false
show.sequences = true

-- Register Nasdaq NsmEquities TotalView Glimpse 5.0.2015 Show Options
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.show_headers then
    show.headers = omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.show_headers
  end
  if show.padding ~= omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.show_padding then
    show.padding = omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.show_padding
  end
  if show.session_messages ~= omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.show_session_messages then
    show.session_messages = omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.show_session_messages
  end
  if show.structs ~= omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.show_structs then
    show.structs = omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.show_structs
  end
  if show.sequences ~= omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.show_sequences then
    show.sequences = omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.show_sequences
  end
  if nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp_format ~= omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.timestamp_format then
    nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp_format = omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.timestamp_format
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
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.conversation = {}
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stream_frame = nil
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.conversation.data = function(packet)
  local key = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.conversation.key(packet)
  local data = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    nasdaq_nsmequities_totalview_glimpse_v5_0_2015.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.conversation.current = nil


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
-- Nasdaq NsmEquities TotalView Glimpse 5.0.2015 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.accepted_session = {}

-- Size: Accepted Session
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.accepted_session.size = 10

-- Display: Accepted Session
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Attribution: NASDAQ market participant identifier associated with the entered order.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.attribution = {}

-- Size: Attribution
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.attribution.size = 4

-- Display: Attribution
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.attribution.display = function(value)
  return "Attribution: "..value
end

-- Dissect: Attribution
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.attribution.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.attribution.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.attribution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.attribution, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Authenticity: Denotes if an issue or quoting participant record is set-up in NASDAQ systems in a
-- live/production, test, or demo state. Please note that firms should only show live issues and
-- quoting participants on public quotation displays.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.authenticity = {}

-- Size: Authenticity
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.authenticity.size = 1

-- Parse: Authenticity
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.authenticity.parse = TvbRange.string

-- Display: Authenticity
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.authenticity.labels = {
  ["P"] = "Authenticity: Live Production (P)",
  ["T"] = "Authenticity: Test (T)",
}

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.authenticity.display = function(value)
  return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.authenticity.labels[value] or "Authenticity: Unknown("..value..")"
end

-- Dissect: Authenticity
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.authenticity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.authenticity.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.authenticity.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.authenticity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.authenticity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Sell Indicator: The type of order being added.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.buy_sell_indicator = {}

-- Size: Buy Sell Indicator
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.buy_sell_indicator.size = 1

-- Parse: Buy Sell Indicator
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.buy_sell_indicator.parse = TvbRange.string

-- Display: Buy Sell Indicator
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.buy_sell_indicator.labels = {
  ["B"] = "Buy Sell Indicator: Buy Order (B)",
  ["S"] = "Buy Sell Indicator: Sell Order (S)",
}

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.buy_sell_indicator.display = function(value)
  return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.buy_sell_indicator.labels[value] or "Buy Sell Indicator: Unknown("..value..")"
end

-- Dissect: Buy Sell Indicator
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.buy_sell_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.buy_sell_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.buy_sell_indicator.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.buy_sell_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.buy_sell_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type sent by the client

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_type = {}

-- Size: Client Packet Type
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_type.size = 1

-- Parse: Client Packet Type
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_type.display = function(value)
  return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_type.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debug Text: Free form human readable text

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.debug_text = {}

-- Display: Debug Text
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.debug_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Etp Flag: Indicates whether the security is an exchange traded product (ETP)

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.etp_flag = {}

-- Size: Etp Flag
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.etp_flag.size = 1

-- Parse: Etp Flag
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.etp_flag.parse = TvbRange.string

-- Display: Etp Flag
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.etp_flag.display = function(value)
  if value == "Y" then
    return "Etp Flag: Instrument Is An Etp (Y)"
  end
  if value == "N" then
    return "Etp Flag: Instrument Is Not An Etp (N)"
  end
  if value == " " then
    return "Etp Flag: Not Available (<whitespace>)"
  end

  return "Etp Flag: Unknown("..value..")"
end

-- Dissect: Etp Flag
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.etp_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.etp_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.etp_flag.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.etp_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.etp_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Etp Leverage Factor: Tracks the integral relationship of the ETP to the underlying index.
-- Example: If the underlying Index increases by a value of 1 and the ETP's Leverage factor is 3,
-- indicates the ETF will increase/decrease (see Inverse) by 3. Note: Leverage Factor of 1 indicates
-- the ETP is NOT leveraged. This field is used for LULD Tier I price band calculation purposes.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.etp_leverage_factor = {}

-- Size: Etp Leverage Factor
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.etp_leverage_factor.size = 4

-- Parse: Etp Leverage Factor
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.etp_leverage_factor.parse = TvbRange.uint

-- Display: Etp Leverage Factor
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.etp_leverage_factor.display = function(value)
  return "Etp Leverage Factor: "..value
end

-- Dissect: Etp Leverage Factor
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.etp_leverage_factor.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.etp_leverage_factor.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.etp_leverage_factor.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.etp_leverage_factor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.etp_leverage_factor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: See System Event Codes below.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.event_code = {}

-- Size: Event Code
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.event_code.size = 1

-- Parse: Event Code
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Market Hours (Q)",
  ["M"] = "Event Code: End Of Market Hours (M)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
}

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.event_code.display = function(value)
  return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.event_code.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Status Indicator: For NASDAQ-listed issues, this field indicates when a firm is not in
-- compliance with NASDAQ continued listing requirements.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.financial_status_indicator = {}

-- Size: Financial Status Indicator
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.financial_status_indicator.size = 1

-- Parse: Financial Status Indicator
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.financial_status_indicator.parse = TvbRange.string

-- Display: Financial Status Indicator
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.financial_status_indicator.display = function(value)
  if value == "D" then
    return "Financial Status Indicator: Deficient (D)"
  end
  if value == "E" then
    return "Financial Status Indicator: Delinquent (E)"
  end
  if value == "Q" then
    return "Financial Status Indicator: Bankrupt (Q)"
  end
  if value == "S" then
    return "Financial Status Indicator: Suspended (S)"
  end
  if value == "G" then
    return "Financial Status Indicator: Deficient And Bankrupt (G)"
  end
  if value == "H" then
    return "Financial Status Indicator: Deficient And Delinquent (H)"
  end
  if value == "J" then
    return "Financial Status Indicator: Delinquent And Bankrupt (J)"
  end
  if value == "K" then
    return "Financial Status Indicator: Deficient Delinquent And Bankrupt (K)"
  end
  if value == "C" then
    return "Financial Status Indicator: Creations Andor Redemptions Suspended For Exchange Traded Product (C)"
  end
  if value == "N" then
    return "Financial Status Indicator: Normal (N)"
  end
  if value == " " then
    return "Financial Status Indicator: Not Available (<whitespace>)"
  end

  return "Financial Status Indicator: Unknown("..value..")"
end

-- Dissect: Financial Status Indicator
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.financial_status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.financial_status_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.financial_status_indicator.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.financial_status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.financial_status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Interest Flag: Identifies the retail interest indication for the issue.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.interest_flag = {}

-- Size: Interest Flag
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.interest_flag.size = 1

-- Parse: Interest Flag
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.interest_flag.parse = TvbRange.string

-- Display: Interest Flag
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.interest_flag.labels = {
  ["B"] = "Interest Flag: Rpi Buy (B)",
  ["S"] = "Interest Flag: Rpi Sell (S)",
  ["A"] = "Interest Flag: Rpi Both (A)",
  ["N"] = "Interest Flag: No Rpi (N)",
}

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.interest_flag.display = function(value)
  return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.interest_flag.labels[value] or "Interest Flag: Unknown("..value..")"
end

-- Dissect: Interest Flag
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.interest_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.interest_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.interest_flag.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.interest_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.interest_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inverse Indicator: Indicates the directional relationship between the ETP and Underlying index.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.inverse_indicator = {}

-- Size: Inverse Indicator
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.inverse_indicator.size = 1

-- Parse: Inverse Indicator
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.inverse_indicator.parse = TvbRange.string

-- Display: Inverse Indicator
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.inverse_indicator.labels = {
  ["Y"] = "Inverse Indicator: Etp Is An Inverse Etp (Y)",
  ["N"] = "Inverse Indicator: Etp Is Not An Inverse Etp (N)",
}

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.inverse_indicator.display = function(value)
  return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.inverse_indicator.labels[value] or "Inverse Indicator: Unknown("..value..")"
end

-- Dissect: Inverse Indicator
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.inverse_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.inverse_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.inverse_indicator.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.inverse_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.inverse_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo Flag: Indicates if the NASDAQ security is set up for IPO release. This field is intended to
-- help NASDAQ market participant firms comply with FINRA Rule 5131(b).

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.ipo_flag = {}

-- Size: Ipo Flag
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.ipo_flag.size = 1

-- Parse: Ipo Flag
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.ipo_flag.parse = TvbRange.string

-- Display: Ipo Flag
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.ipo_flag.display = function(value)
  if value == "Y" then
    return "Ipo Flag: New Ipo Security (Y)"
  end
  if value == "N" then
    return "Ipo Flag: Not A New Ipo Security (N)"
  end
  if value == " " then
    return "Ipo Flag: Not Available (<whitespace>)"
  end

  return "Ipo Flag: Unknown("..value..")"
end

-- Dissect: Ipo Flag
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.ipo_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.ipo_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.ipo_flag.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.ipo_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.ipo_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Classification: Identifies the security class for the issue as assigned by NASDAQ. See
-- Appendix for allowable values.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.issue_classification = {}

-- Size: Issue Classification
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.issue_classification.size = 1

-- Parse: Issue Classification
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.issue_classification.parse = TvbRange.string

-- Display: Issue Classification
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.issue_classification.labels = {
  ["A"] = "Issue Classification: American Depositary Share (A)",
  ["B"] = "Issue Classification: Bond (B)",
  ["C"] = "Issue Classification: Common Stock (C)",
  ["F"] = "Issue Classification: Depository Receipt (F)",
  ["I"] = "Issue Classification: Sec 144 A (I)",
  ["L"] = "Issue Classification: Limited Partnership (L)",
  ["N"] = "Issue Classification: Notes (N)",
  ["O"] = "Issue Classification: Ordinary Share (O)",
  ["P"] = "Issue Classification: Preferred Stock (P)",
  ["Q"] = "Issue Classification: Other Securities (Q)",
  ["R"] = "Issue Classification: Right (R)",
  ["S"] = "Issue Classification: Shares Of Beneficial Interest (S)",
  ["T"] = "Issue Classification: Convertible Debenture (T)",
  ["U"] = "Issue Classification: Unit (U)",
  ["V"] = "Issue Classification: Units Benif Int (V)",
  ["W"] = "Issue Classification: Warrant (W)",
}

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.issue_classification.display = function(value)
  return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.issue_classification.labels[value] or "Issue Classification: Unknown("..value..")"
end

-- Dissect: Issue Classification
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.issue_classification.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.issue_classification.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.issue_classification.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.issue_classification.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.issue_classification, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Sub Type: Identifies the security sub-type for the issue as assigned by NASDAQ. See
-- Appendix for allowable values.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.issue_sub_type = {}

-- Size: Issue Sub Type
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.issue_sub_type.size = 2

-- Display: Issue Sub Type
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.issue_sub_type.display = function(value)
  return "Issue Sub Type: "..value
end

-- Dissect: Issue Sub Type
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.issue_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.issue_sub_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.issue_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.issue_sub_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Itch Sequence Number: NASDAQ TotalView-ITCH 5.0 sequence number when the NASDAQ GLIMPSE 5.0
-- snapshot was taken. Note: While NASDAQ TotalView-ITCH 5.0 is a binary data feed, the SoupBINTCP
-- protocol uses ASCII characters for the sequence number in the logon request message format.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.itch_sequence_number = {}

-- Size: Itch Sequence Number
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.itch_sequence_number.size = 20

-- Display: Itch Sequence Number
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.itch_sequence_number.display = function(value)
  return "Itch Sequence Number: "..value
end

-- Dissect: Itch Sequence Number
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.itch_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.itch_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.itch_sequence_number, range, value, "Itch Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.itch_sequence_number, range, value, "Itch Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.experts.not_a_number, "Itch Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.itch_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.itch_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luld Reference Price Tier: Indicates which Limit Up / Limit Down price band calculation parameter
-- is to be used for the instrument. Refer to LULD Rule for details.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.luld_reference_price_tier = {}

-- Size: Luld Reference Price Tier
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.luld_reference_price_tier.size = 1

-- Parse: Luld Reference Price Tier
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.luld_reference_price_tier.parse = TvbRange.string

-- Display: Luld Reference Price Tier
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.luld_reference_price_tier.display = function(value)
  if value == "1" then
    return "Luld Reference Price Tier: Tier 1 Nms Stocks And Select Et Ps (1)"
  end
  if value == "2" then
    return "Luld Reference Price Tier: Tier 2 Nms Stocks (2)"
  end
  if value == " " then
    return "Luld Reference Price Tier: Not Applicable (<whitespace>)"
  end

  return "Luld Reference Price Tier: Unknown("..value..")"
end

-- Dissect: Luld Reference Price Tier
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.luld_reference_price_tier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.luld_reference_price_tier.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.luld_reference_price_tier.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.luld_reference_price_tier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.luld_reference_price_tier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Category: Indicates Listing market or listing market tier for the issue

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.market_category = {}

-- Size: Market Category
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.market_category.size = 1

-- Parse: Market Category
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.market_category.parse = TvbRange.string

-- Display: Market Category
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.market_category.display = function(value)
  if value == "Q" then
    return "Market Category: Nasdaq Global Select Market (Q)"
  end
  if value == "G" then
    return "Market Category: Nasdaq Global Market (G)"
  end
  if value == "S" then
    return "Market Category: Nasdaq Capital Market (S)"
  end
  if value == "N" then
    return "Market Category: New York Stock Exchange (N)"
  end
  if value == "A" then
    return "Market Category: Nyse Mkt (A)"
  end
  if value == "P" then
    return "Market Category: Nyse Arca (P)"
  end
  if value == "Z" then
    return "Market Category: Bats Z Exchange (Z)"
  end
  if value == " " then
    return "Market Category: Not Available (<whitespace>)"
  end

  return "Market Category: Unknown("..value..")"
end

-- Dissect: Market Category
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.market_category.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.market_category.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.market_category.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.market_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.market_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Reference Number: The unique reference number assigned to the new order at the time of
-- receipt.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.order_reference_number = {}

-- Size: Order Reference Number
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.order_reference_number.size = 8

-- Parse: Order Reference Number
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.order_reference_number.parse = TvbRange.uint64

-- Display: Order Reference Number
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.order_reference_number.display = function(value)
  return "Order Reference Number: "..value
end

-- Dissect: Order Reference Number
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.order_reference_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.order_reference_number.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.order_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of data message not including this field

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.packet_length = {}

-- Size: Packet Length
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.packet_length.size = 2

-- Parse: Packet Length
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.packet_length.parse = TvbRange.uint

-- Display: Packet Length
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.packet_length.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.packet_length.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.password = {}

-- Size: Password
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.password.size = 10

-- Display: Password
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.password.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: The display price of the new order. Refer to Data Types for field processing notes.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.price = {}

-- Size: Price
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.price.size = 4

-- Parse: Price
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.price.parse = TvbRange.uint

-- Display: Price
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.price.translate = function(raw)
  return raw/10000
end

-- Dissect: Price
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.price.parse(range)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.price.translate(raw)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: Trading Action reason.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reason = {}

-- Size: Reason
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reason.size = 4

-- Display: Reason
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reason.display = function(value)
  return "Reason: "..value
end

-- Dissect: Reason
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reg Sho Action: Denotes the Reg SHO Short Sale Price Test Restriction status for the issue at the
-- time of the message dissemination.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_action = {}

-- Size: Reg Sho Action
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_action.size = 1

-- Parse: Reg Sho Action
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_action.parse = TvbRange.string

-- Display: Reg Sho Action
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_action.labels = {
  ["0"] = "Reg Sho Action: No Price Test In Place (0)",
  ["1"] = "Reg Sho Action: Restriction In Effect (1)",
  ["2"] = "Reg Sho Action: Restriction Remains In Effect (2)",
}

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_action.display = function(value)
  return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_action.labels[value] or "Reg Sho Action: Unknown("..value..")"
end

-- Dissect: Reg Sho Action
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_action.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_action.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_action.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.reg_sho_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reject_reason_code = {}

-- Size: Reject Reason Code
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reject_reason_code.size = 1

-- Parse: Reject Reason Code
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reject_reason_code.display = function(value)
  return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reject_reason_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reject_reason_code.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.requested_sequence_number = {}

-- Size: Requested Sequence Number
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.requested_session = {}

-- Size: Requested Session
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.requested_session.size = 10

-- Display: Requested Session
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reserved_1 = {}

-- Size: Reserved 1
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reserved_1.size = 1

-- Parse: Reserved 1
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reserved_1.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reserved_1.parse(range):tohex(false, " ")
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Indicates the number of shares that represent a round lot for the issue

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lot_size = {}

-- Size: Round Lot Size
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lot_size.size = 4

-- Parse: Round Lot Size
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lot_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lot_size.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lots Only: Indicates if NASDAQ system limits order entry for issue

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lots_only = {}

-- Size: Round Lots Only
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lots_only.size = 1

-- Parse: Round Lots Only
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lots_only.parse = TvbRange.string

-- Display: Round Lots Only
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lots_only.labels = {
  ["Y"] = "Round Lots Only: Only Round Lots Accepted (Y)",
  ["N"] = "Round Lots Only: Odd And Mixed Lots Allowed (N)",
}

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lots_only.display = function(value)
  return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lots_only.labels[value] or "Round Lots Only: Unknown("..value..")"
end

-- Dissect: Round Lots Only
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lots_only.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lots_only.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lots_only.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lots_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.round_lots_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Value identifying sequenced message type

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_message_type = {}

-- Size: Sequenced Message Type
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_message_type.labels = {
  ["S"] = "Sequenced Message Type: System Event Message (S)",
  ["A"] = "Sequenced Message Type: Add Order Message (A)",
  ["F"] = "Sequenced Message Type: Add Order Mpid Attribution Message (F)",
  ["R"] = "Sequenced Message Type: Stock Directory Message (R)",
  ["H"] = "Sequenced Message Type: Stock Trading Action Message (H)",
  ["Y"] = "Sequenced Message Type: Reg Sho Restriction Message (Y)",
  ["N"] = "Sequenced Message Type: Retail Price Improvement Indicator Message (N)",
  ["G"] = "Sequenced Message Type: End Of Snapshot Message (G)",
}

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_message_type.display = function(value)
  return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_message_type.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type sent by the server

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_type = {}

-- Size: Server Packet Type
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_type.size = 1

-- Parse: Server Packet Type
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_type.display = function(value)
  return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_type.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares: The total number of shares associated with the order being added to the book.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.shares = {}

-- Size: Shares
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.shares.size = 4

-- Parse: Shares
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.shares.parse = TvbRange.uint

-- Display: Shares
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.shares.display = function(value)
  return "Shares: "..value
end

-- Dissect: Shares
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.shares.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.shares.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Threshold Indicator: Indicates if a security is subject to mandatory close-out of
-- short sales under SEC Rule 203(b)(3).

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.short_sale_threshold_indicator = {}

-- Size: Short Sale Threshold Indicator
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.short_sale_threshold_indicator.size = 1

-- Parse: Short Sale Threshold Indicator
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.short_sale_threshold_indicator.parse = TvbRange.string

-- Display: Short Sale Threshold Indicator
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.short_sale_threshold_indicator.display = function(value)
  if value == "Y" then
    return "Short Sale Threshold Indicator: Restricted (Y)"
  end
  if value == "N" then
    return "Short Sale Threshold Indicator: Not Restricted (N)"
  end
  if value == " " then
    return "Short Sale Threshold Indicator: Not Available (<whitespace>)"
  end

  return "Short Sale Threshold Indicator: Unknown("..value..")"
end

-- Dissect: Short Sale Threshold Indicator
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.short_sale_threshold_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.short_sale_threshold_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.short_sale_threshold_indicator.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.short_sale_threshold_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.short_sale_threshold_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock: Stock symbol, right padded with spaces

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock = {}

-- Size: Stock
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock.size = 8

-- Display: Stock
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock.display = function(value)
  return "Stock: "..value
end

-- Dissect: Stock
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.stock, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock Locate: Always 0

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate = {}

-- Size: Stock Locate
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.size = 2

-- Parse: Stock Locate
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.parse = TvbRange.uint

-- Display: Stock Locate
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.display = function(value)
  return "Stock Locate: "..value
end

-- Dissect: Stock Locate
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.stock_locate, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Nanoseconds since midnight.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp = {}

-- Size: Timestamp
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.size = 6

-- Parse: Timestamp
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tracking Number: NASDAQ OMX internal tracking number

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number = {}

-- Size: Tracking Number
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.size = 2

-- Parse: Tracking Number
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.parse = TvbRange.uint

-- Display: Tracking Number
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.display = function(value)
  return "Tracking Number: "..value
end

-- Dissect: Tracking Number
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.tracking_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading State: Indicates the trading state for the issue at the time of the GLIMPSE transmission.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.trading_state = {}

-- Size: Trading State
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.trading_state.size = 1

-- Parse: Trading State
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.trading_state.parse = TvbRange.string

-- Display: Trading State
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.trading_state.labels = {
  ["H"] = "Trading State: Halted Paused Across All Us Equity Markets (H)",
  ["Q"] = "Trading State: Quotation Only Period For Cross Market Halt Or Pause (Q)",
  ["T"] = "Trading State: Trading On Nasdaq (T)",
}

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.trading_state.display = function(value)
  return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.trading_state.labels[value] or "Trading State: Unknown("..value..")"
end

-- Dissect: Trading State
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.trading_state.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_message = {}

-- Display: Unsequenced Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect runtime sized field: Unsequenced Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_message.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.unsequenced_message, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Value identifying unsequenced message type

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_message_type.display = function(value)
  return "Unsequenced Message Type: "..value
end

-- Dissect: Unsequenced Message Type
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_message_type.parse(range)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.username = {}

-- Size: Username
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.username.size = 6

-- Display: Username
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.username.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NsmEquities TotalView Glimpse 5.0.2015
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session: SoupBinTCP server signals end of session; client may now disconnect. Carries no
-- payload

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.end_of_session = {}

-- Display: End Of Session
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_heartbeat = {}

-- Display: Server Heartbeat
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- End Of Snapshot Message: The Snapshot message reflects the NASDAQ TotalView-ITCH 5.0 sequence
-- number at the time that the NASDAQ GLIMPSE 5.0 spin was requested.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.end_of_snapshot_message = {}

-- Size: End Of Snapshot Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.end_of_snapshot_message.size =
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.itch_sequence_number.size

-- Display: End Of Snapshot Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.end_of_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Snapshot Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.end_of_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Itch Sequence Number: Numeric
  index, itch_sequence_number = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.itch_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Snapshot Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.end_of_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.end_of_snapshot_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.end_of_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.end_of_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.end_of_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Retail Price Improvement Indicator Message: Identifies a retail interest indication of the Bid,
-- Ask or both the Bid and Ask for NASDAQ-listed securities.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.retail_price_improvement_indicator_message = {}

-- Size: Retail Price Improvement Indicator Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.retail_price_improvement_indicator_message.size =
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.interest_flag.size

-- Display: Retail Price Improvement Indicator Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.retail_price_improvement_indicator_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retail Price Improvement Indicator Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.retail_price_improvement_indicator_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock.dissect(buffer, index, packet, parent)

  -- Interest Flag: Alpha
  index, interest_flag = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.interest_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retail Price Improvement Indicator Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.retail_price_improvement_indicator_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.retail_price_improvement_indicator_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.retail_price_improvement_indicator_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.retail_price_improvement_indicator_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.retail_price_improvement_indicator_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reg Sho Restriction Message: Reg SHO Short Sale Price Test Restricted Indicator

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_restriction_message = {}

-- Size: Reg Sho Restriction Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_restriction_message.size =
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_action.size

-- Display: Reg Sho Restriction Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_restriction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reg Sho Restriction Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_restriction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock.dissect(buffer, index, packet, parent)

  -- Reg Sho Action: Alpha
  index, reg_sho_action = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reg Sho Restriction Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_restriction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.reg_sho_restriction_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_restriction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_restriction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_restriction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Trading Action Message: In the GLIMPSE transmission, NASDAQ will send out a Stock Trading
-- Action message for only those NASDAQ, NYSE, NYSE Amex, NYSE Arca and BATS issues that were
-- eligible for trading during the current trading session.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_trading_action_message = {}

-- Size: Stock Trading Action Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_trading_action_message.size =
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.trading_state.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reserved_1.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reason.size

-- Display: Stock Trading Action Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Trading Action Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock.dissect(buffer, index, packet, parent)

  -- Trading State: Alpha
  index, trading_state = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.trading_state.dissect(buffer, index, packet, parent)

  -- Reserved 1: Alpha
  if show.padding then
    index, reserved_1 = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reserved_1.size
  end

  -- Reason: Alpha
  index, reason = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Trading Action Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.stock_trading_action_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Directory Message: At the start of each GLIMPSE transmission, NASDAQ will disseminate stock
-- directory messages for all symbols in NASDAQ execution system for the current trading day. Please
-- note that the Symbol Directory spin may include halted issues. Firms must process the Trading
-- Action message for current trading state information.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_directory_message = {}

-- Size: Stock Directory Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_directory_message.size =
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.market_category.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.financial_status_indicator.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lot_size.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lots_only.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.issue_classification.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.issue_sub_type.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.authenticity.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.short_sale_threshold_indicator.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.ipo_flag.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.luld_reference_price_tier.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.etp_flag.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.etp_leverage_factor.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.inverse_indicator.size

-- Display: Stock Directory Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Directory Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock.dissect(buffer, index, packet, parent)

  -- Market Category: Alpha
  index, market_category = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.market_category.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Alpha
  index, financial_status_indicator = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Integer
  index, round_lot_size = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lot_size.dissect(buffer, index, packet, parent)

  -- Round Lots Only: Alpha
  index, round_lots_only = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.round_lots_only.dissect(buffer, index, packet, parent)

  -- Issue Classification: Alpha
  index, issue_classification = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.issue_classification.dissect(buffer, index, packet, parent)

  -- Issue Sub Type: Alpha
  index, issue_sub_type = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.issue_sub_type.dissect(buffer, index, packet, parent)

  -- Authenticity: Alpha
  index, authenticity = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.authenticity.dissect(buffer, index, packet, parent)

  -- Short Sale Threshold Indicator: Alpha
  index, short_sale_threshold_indicator = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.short_sale_threshold_indicator.dissect(buffer, index, packet, parent)

  -- Ipo Flag: Alpha
  index, ipo_flag = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.ipo_flag.dissect(buffer, index, packet, parent)

  -- Luld Reference Price Tier: Alpha
  index, luld_reference_price_tier = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.luld_reference_price_tier.dissect(buffer, index, packet, parent)

  -- Etp Flag: Alpha
  index, etp_flag = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.etp_flag.dissect(buffer, index, packet, parent)

  -- Etp Leverage Factor: Integer
  index, etp_leverage_factor = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.etp_leverage_factor.dissect(buffer, index, packet, parent)

  -- Inverse Indicator: Alpha
  index, inverse_indicator = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.inverse_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Directory Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.stock_directory_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Mpid Attribution Message: Add Order with MPID Attribution Message. This message will be
-- generated for attributed orders and quotations accepted by the NASDAQ system.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.add_order_mpid_attribution_message = {}

-- Size: Add Order Mpid Attribution Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.add_order_mpid_attribution_message.size =
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.order_reference_number.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.buy_sell_indicator.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.shares.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.price.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.attribution.size

-- Display: Add Order Mpid Attribution Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.add_order_mpid_attribution_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Mpid Attribution Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.add_order_mpid_attribution_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.order_reference_number.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alpha
  index, buy_sell_indicator = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Shares: Integer
  index, shares = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.shares.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock.dissect(buffer, index, packet, parent)

  -- Price: Price (4)
  index, price = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.price.dissect(buffer, index, packet, parent)

  -- Attribution: Alpha
  index, attribution = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.attribution.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Mpid Attribution Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.add_order_mpid_attribution_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.add_order_mpid_attribution_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.add_order_mpid_attribution_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.add_order_mpid_attribution_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.add_order_mpid_attribution_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Message: Add Order - No MPID Attribution Message. This message will be generated for
-- unattributed orders accepted by the NASDAQ system.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.add_order_message = {}

-- Size: Add Order Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.add_order_message.size =
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.order_reference_number.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.buy_sell_indicator.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.shares.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.price.size

-- Display: Add Order Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.order_reference_number.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alpha
  index, buy_sell_indicator = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Shares: Integer
  index, shares = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.shares.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock.dissect(buffer, index, packet, parent)

  -- Price: Price (4)
  index, price = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.add_order_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: NASDAQ GLIMPSE product is designed to support the same system event
-- messages as the NASDAQ TotalView-ITCH feed. On GLIMPSE, NASDAQ will send out system event
-- messages for those events that occurred up to the time of the NASDAQ GLIMPSE snapshot request.

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.system_event_message = {}

-- Size: System Event Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.system_event_message.size =
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.event_code.size

-- Display: System Event Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_locate.dissect(buffer, index, packet, parent)

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_message = {}

-- Dispatch: Sequenced Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_message.dispatch = {
  ["S"] = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.system_event_message.dissect,
  ["A"] = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.add_order_message.dissect,
  ["F"] = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.add_order_mpid_attribution_message.dissect,
  ["R"] = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_directory_message.dissect,
  ["H"] = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stock_trading_action_message.dissect,
  ["Y"] = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reg_sho_restriction_message.dissect,
  ["N"] = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.retail_price_improvement_indicator_message.dissect,
  ["G"] = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.end_of_snapshot_message.dissect,
}

-- Dissect: Sequenced Message
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(nasdaq_nsmequities_totalview_glimpse_v5_0_2015.accepted_sequence_number.current)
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
          local sequence = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stream_frame ~= packet.number or nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stream_occurrence >= #memo then
          nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stream_frame = packet.number
          nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stream_occurrence = 0
        end
        nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stream_occurrence = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stream_occurrence + 1
        local value = memo[nasdaq_nsmequities_totalview_glimpse_v5_0_2015.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 8 values
  index, sequenced_message_type = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 8 branches
  index = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.sequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_rejected_packet = {}

-- Size: Login Rejected Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_rejected_packet.size =
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reject_reason_code.size

-- Display: Login Rejected Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.login_rejected_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_accepted_packet = {}

-- Size: Login Accepted Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_accepted_packet.size =
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.accepted_session.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.accepted_sequence_number.size

-- Display: Login Accepted Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    nasdaq_nsmequities_totalview_glimpse_v5_0_2015.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.login_accepted_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.debug_packet = {}

-- Calculate size of: Debug Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.debug_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_payload = {}

-- Dispatch: Server Payload
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_payload.dispatch = {
  ["+"] = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.debug_packet.dissect,
  ["A"] = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_accepted_packet.dissect,
  ["J"] = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_rejected_packet.dissect,
  ["S"] = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.sequenced_data_packet.dissect,
  ["H"] = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_heartbeat.dissect,
  ["Z"] = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.end_of_session.dissect,
}

-- Dissect: Server Payload
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: Packet header of a packet sent by the server

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_header = {}

-- Size: Server Packet Header
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_header.size =
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.packet_length.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_type.size

-- Display: Server Packet Header
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.server_packet_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_header.size then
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

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet = {}

-- Verify required size of Tcp packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet_header.size
end

-- Dissect Server Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
  end
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.logout_request = {}

-- Display: Logout Request
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_heartbeat = {}

-- Display: Client Heartbeat
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String
  index, unsequenced_message_type = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Unsequenced Message
  local size_of_unsequenced_message = packet_length - 2

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_message.dissect(buffer, index, packet, parent, size_of_unsequenced_message)

  return index
end

-- Dissect: Unsequenced Data Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_request_packet = {}

-- Size: Login Request Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_request_packet.size =
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.username.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.password.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.requested_session.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.requested_sequence_number.size

-- Display: Login Request Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.login_request_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_payload = {}

-- Dispatch: Client Payload
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_payload.dispatch = {
  ["+"] = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.debug_packet.dissect,
  ["L"] = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.login_request_packet.dissect,
  ["U"] = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.unsequenced_data_packet.dissect,
  ["R"] = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_heartbeat.dissect,
  ["O"] = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.logout_request.dissect,
}

-- Dissect: Client Payload
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: Packet header of a packet sent by the client

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_header = {}

-- Size: Client Packet Header
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_header.size =
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.packet_length.size + 
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_type.size

-- Display: Client Packet Header
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.client_packet_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_header.size then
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

nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet = {}

-- Verify required size of Tcp packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet_header.size
end

-- Dissect Client Packet
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.init()
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.accepted_sequence_number.current = nil
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.conversation.current = nil
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.conversation.flows = {}
end

-- Connection roles for Nasdaq NsmEquities TotalView Glimpse 5.0.2015: Client is the initiator, Server is the acceptor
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
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.role = function(packet, buffer)
  if omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.acceptor_port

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
    if buffer ~= nil and not nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet.fingerprint(buffer) and nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.prefs.swap_sides then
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
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nasdaq NsmEquities TotalView Glimpse 5.0.2015
function omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.name

  local role = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015, buffer(), omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.description, "("..buffer:len().." Bytes)")
    return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015, buffer(), omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.description, "("..buffer:len().." Bytes)")
  return nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet.fingerprint = function(buffer)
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
nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for Nasdaq NsmEquities TotalView Glimpse 5.0.2015 (Tcp)
local function omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nasdaq_nsmequities_totalview_glimpse_v5_0_2015.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015
  omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NsmEquities TotalView Glimpse 5.0.2015 (Tcp)
local function omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nasdaq_nsmequities_totalview_glimpse_v5_0_2015.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015
  omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NsmEquities TotalView Glimpse 5.0.2015 (Tcp): apply the heuristic of the sender's connection role
local function omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015_tcp_heuristic(buffer, packet, parent)
  local role = nasdaq_nsmequities_totalview_glimpse_v5_0_2015.role(packet)
  local initiator = omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015_tcp_initiator_heuristic
  local acceptor = omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nasdaq_nsmequities_totalview_glimpse_v5_0_2015.swap(packet)

  return false
end

-- Register Heuristics for Nasdaq NsmEquities TotalView Glimpse 5.0.2015
omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015:register_heuristic("tcp", omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015_tcp_heuristic)

-- Register Nasdaq NsmEquities TotalView Glimpse 5.0.2015 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_nsmequities_totalview_glimpse_v5_0_2015)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 5.0.2015
--   Date: Thursday, March 19, 2015
--   Specification: Nasdaq Glimpse (5.0 - 2015).pdf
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
