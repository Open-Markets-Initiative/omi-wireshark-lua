-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Tradelogiq OmegaAts TcpLevel2 Itch 2.01 Protocol
local omi_tradelogiq_omegaats_tcplevel2_itch_v2_01 = Proto("Omi.Tradelogiq.OmegaAts.TcpLevel2.Itch.v2.01", "Tradelogiq OmegaAts TcpLevel2 Itch 2.01")

-- Protocol table
local tradelogiq_omegaats_tcplevel2_itch_v2_01 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Tradelogiq OmegaAts TcpLevel2 Itch 2.01 Fields
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "tradelogiq.omegaats.tcplevel2.itch.v2.01.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number of the next Sequenced Message to be sent. Left padded with spaces")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.accepted_session = ProtoField.new("Accepted Session", "tradelogiq.omegaats.tcplevel2.itch.v2.01.acceptedsession", ftypes.STRING, nil, nil, nil, "Session ID of the session that is now logged into. Left padded with spaces")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.board_lot_size = ProtoField.new("Board Lot Size", "tradelogiq.omegaats.tcplevel2.itch.v2.01.boardlotsize", ftypes.UINT32, nil, nil, nil, "Indicates a board lot size")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.buy_broker_id = ProtoField.new("Buy Broker Id", "tradelogiq.omegaats.tcplevel2.itch.v2.01.buybrokerid", ftypes.UINT16, nil, nil, nil, "Buy broker number or '1' for anonymous")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.buy_sell_indicator = ProtoField.new("Buy Sell Indicator", "tradelogiq.omegaats.tcplevel2.itch.v2.01.buysellindicator", ftypes.STRING, nil, nil, nil, "Side of order")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.bypass = ProtoField.new("Bypass", "tradelogiq.omegaats.tcplevel2.itch.v2.01.bypass", ftypes.STRING, nil, nil, nil, "Whether the cross bypassed the order book")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.cancelled_shares = ProtoField.new("Cancelled Shares", "tradelogiq.omegaats.tcplevel2.itch.v2.01.cancelledshares", ftypes.UINT32, nil, nil, nil, "The number of shares to be removed from the display size of the order as the result of a cancellation")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.client_packet_type = ProtoField.new("Client Packet Type", "tradelogiq.omegaats.tcplevel2.itch.v2.01.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying the packet the client sends")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.contra_broker_id = ProtoField.new("Contra Broker Id", "tradelogiq.omegaats.tcplevel2.itch.v2.01.contrabrokerid", ftypes.UINT16, nil, nil, nil, "Broker number for contra side or '1' for anonymous")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.corrected_trade_price = ProtoField.new("Corrected Trade Price", "tradelogiq.omegaats.tcplevel2.itch.v2.01.correctedtradeprice", ftypes.DOUBLE, nil, nil, nil, "Price associated with the trade correction reported")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.corrected_trade_size = ProtoField.new("Corrected Trade Size", "tradelogiq.omegaats.tcplevel2.itch.v2.01.correctedtradesize", ftypes.UINT32, nil, nil, nil, "Number of shares with the trade correction")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.cross_type = ProtoField.new("Cross Type", "tradelogiq.omegaats.tcplevel2.itch.v2.01.crosstype", ftypes.STRING, nil, nil, nil, "The kind of cross being reported")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.currency = ProtoField.new("Currency", "tradelogiq.omegaats.tcplevel2.itch.v2.01.currency", ftypes.STRING, nil, nil, nil, "Indicates currency for the symbol")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.description = ProtoField.new("Description", "tradelogiq.omegaats.tcplevel2.itch.v2.01.description", ftypes.STRING, nil, nil, nil, "Description of Security")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.dividend_indicator = ProtoField.new("Dividend Indicator", "tradelogiq.omegaats.tcplevel2.itch.v2.01.dividendindicator", ftypes.STRING, nil, nil, nil, "Dividend frequency of the security")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.event_code = ProtoField.new("Event Code", "tradelogiq.omegaats.tcplevel2.itch.v2.01.eventcode", ftypes.STRING, nil, nil, nil, "See System Event Codes below")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.exec_broker_id = ProtoField.new("Exec Broker Id", "tradelogiq.omegaats.tcplevel2.itch.v2.01.execbrokerid", ftypes.UINT16, nil, nil, nil, "Firm number or '1' for anonymous orders")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.executed_shares = ProtoField.new("Executed Shares", "tradelogiq.omegaats.tcplevel2.itch.v2.01.executedshares", ftypes.UINT32, nil, nil, nil, "The number of shares executed")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.execution_price = ProtoField.new("Execution Price", "tradelogiq.omegaats.tcplevel2.itch.v2.01.executionprice", ftypes.DOUBLE, nil, nil, nil, "The display price of this execution if different from the original.")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.expiry_date = ProtoField.new("Expiry Date", "tradelogiq.omegaats.tcplevel2.itch.v2.01.expirydate", ftypes.STRING, nil, nil, nil, "Date of expiry in the format YYYYMMDD")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.frequency = ProtoField.new("Frequency", "tradelogiq.omegaats.tcplevel2.itch.v2.01.frequency", ftypes.STRING, nil, nil, nil, "Dividend frequency of the security")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.instrument_id = ProtoField.new("Instrument Id", "tradelogiq.omegaats.tcplevel2.itch.v2.01.instrumentid", ftypes.UINT16, nil, nil, nil, "Internal instrument identifier for Omega ATS and Lynx ATS")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.marker = ProtoField.new("Marker", "tradelogiq.omegaats.tcplevel2.itch.v2.01.marker", ftypes.STRING, nil, nil, nil, "Used to denote specialty markers")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.market = ProtoField.new("Market", "tradelogiq.omegaats.tcplevel2.itch.v2.01.market", ftypes.STRING, nil, nil, nil, "Indicates the listing market of security")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.match_number = ProtoField.new("Match Number", "tradelogiq.omegaats.tcplevel2.itch.v2.01.matchnumber", ftypes.UINT32, nil, nil, nil, "Day unique Match Number for this execution.")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.message_type = ProtoField.new("Message Type", "tradelogiq.omegaats.tcplevel2.itch.v2.01.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.midpoint_book_trade = ProtoField.new("Midpoint Book Trade", "tradelogiq.omegaats.tcplevel2.itch.v2.01.midpointbooktrade", ftypes.UINT32, nil, nil, nil, "Yes represents Midpoint Book trade on Lynx ATS")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.new_order_reference_number = ProtoField.new("New Order Reference Number", "tradelogiq.omegaats.tcplevel2.itch.v2.01.neworderreferencenumber", ftypes.UINT32, nil, nil, nil, "The order reference number for this order at time of replacement")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.order_reference_number = ProtoField.new("Order Reference Number", "tradelogiq.omegaats.tcplevel2.itch.v2.01.orderreferencenumber", ftypes.UINT32, nil, nil, nil, "Unique reference number assigned to the new order.")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.original_order_reference_number = ProtoField.new("Original Order Reference Number", "tradelogiq.omegaats.tcplevel2.itch.v2.01.originalorderreferencenumber", ftypes.UINT32, nil, nil, nil, "The original reference number of the order being replaced")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.original_trade_id = ProtoField.new("Original Trade Id", "tradelogiq.omegaats.tcplevel2.itch.v2.01.originaltradeid", ftypes.UINT32, nil, nil, nil, "Original internal number of the given trade transaction")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.original_trade_price = ProtoField.new("Original Trade Price", "tradelogiq.omegaats.tcplevel2.itch.v2.01.originaltradeprice", ftypes.DOUBLE, nil, nil, nil, "Original price associated with the trade transaction")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.original_trade_size = ProtoField.new("Original Trade Size", "tradelogiq.omegaats.tcplevel2.itch.v2.01.originaltradesize", ftypes.UINT32, nil, nil, nil, "Trade Size reported on the original trade transaction")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.packet_length = ProtoField.new("Packet Length", "tradelogiq.omegaats.tcplevel2.itch.v2.01.packetlength", ftypes.UINT16, nil, nil, nil, "Number of bytes after this field until the next packet")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.password = ProtoField.new("Password", "tradelogiq.omegaats.tcplevel2.itch.v2.01.password", ftypes.STRING, nil, nil, nil, "Password, case-insensitive and padded on the right with spaces")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.price = ProtoField.new("Price", "tradelogiq.omegaats.tcplevel2.itch.v2.01.price", ftypes.DOUBLE, nil, nil, nil, "The display price of the new order.")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.reason = ProtoField.new("Reason", "tradelogiq.omegaats.tcplevel2.itch.v2.01.reason", ftypes.STRING, nil, nil, nil, "Reason the security is halted. Note: Field may be blank")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "tradelogiq.omegaats.tcplevel2.itch.v2.01.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Why the login was rejected")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "tradelogiq.omegaats.tcplevel2.itch.v2.01.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number the client wants to receive upon connection or 0 to start receiving the most recently generated message")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.requested_session = ProtoField.new("Requested Session", "tradelogiq.omegaats.tcplevel2.itch.v2.01.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies session to log onto. All blanks to log onto the currently active session")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.reserved_1 = ProtoField.new("Reserved 1", "tradelogiq.omegaats.tcplevel2.itch.v2.01.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.reserved_2 = ProtoField.new("Reserved 2", "tradelogiq.omegaats.tcplevel2.itch.v2.01.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.reserved_3 = ProtoField.new("Reserved 3", "tradelogiq.omegaats.tcplevel2.itch.v2.01.reserved3", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.reserved_9 = ProtoField.new("Reserved 9", "tradelogiq.omegaats.tcplevel2.itch.v2.01.reserved9", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.security_type = ProtoField.new("Security Type", "tradelogiq.omegaats.tcplevel2.itch.v2.01.securitytype", ftypes.STRING, nil, nil, nil, "Instrument class of the security")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.sell_broker_id = ProtoField.new("Sell Broker Id", "tradelogiq.omegaats.tcplevel2.itch.v2.01.sellbrokerid", ftypes.UINT16, nil, nil, nil, "Sell broker number or '1' for anonymous")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.sequenced_message = ProtoField.new("Sequenced Message", "tradelogiq.omegaats.tcplevel2.itch.v2.01.sequencedmessage", ftypes.STRING, nil, nil, nil, "The higher-level protocol message carried by a Sequenced Data Packet")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.server_packet_type = ProtoField.new("Server Packet Type", "tradelogiq.omegaats.tcplevel2.itch.v2.01.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying the packet the server sends")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.settlement_type = ProtoField.new("Settlement Type", "tradelogiq.omegaats.tcplevel2.itch.v2.01.settlementtype", ftypes.STRING, nil, nil, nil, "Settlement terms of the cross")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.shares = ProtoField.new("Shares", "tradelogiq.omegaats.tcplevel2.itch.v2.01.shares", ftypes.UINT32, nil, nil, nil, "Total number of shares associated with the order being added to the book")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.shortable = ProtoField.new("Shortable", "tradelogiq.omegaats.tcplevel2.itch.v2.01.shortable", ftypes.STRING, nil, nil, nil, "Indicates the short status of a security")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.side = ProtoField.new("Side", "tradelogiq.omegaats.tcplevel2.itch.v2.01.side", ftypes.STRING, nil, nil, nil, "Side of execution. Note: side will always be 'B'")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.stock = ProtoField.new("Stock", "tradelogiq.omegaats.tcplevel2.itch.v2.01.stock", ftypes.STRING, nil, nil, nil, "Denotes the security symbol on Omega ATS and Lynx ATS")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.timestamp = ProtoField.new("Timestamp", "tradelogiq.omegaats.tcplevel2.itch.v2.01.timestamp", ftypes.UINT64, nil, nil, nil, "Nanoseconds since midnight.")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.trading_state = ProtoField.new("Trading State", "tradelogiq.omegaats.tcplevel2.itch.v2.01.tradingstate", ftypes.STRING, nil, nil, nil, "The current trading state for the issue")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "tradelogiq.omegaats.tcplevel2.itch.v2.01.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "Data defined by a higher protocol")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.username = ProtoField.new("Username", "tradelogiq.omegaats.tcplevel2.itch.v2.01.username", ftypes.STRING, nil, nil, nil, "Username, case-insensitive and padded on the right with spaces")

-- Tradelogiq OmegaAts TcpLevel2 Itch 2.01 Framing
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.client_packet = ProtoField.new("Packet", "tradelogiq.omegaats.tcplevel2.itch.v2.01.clientpacket", ftypes.STRING, nil, nil, nil, "Tradelogiq SoupTcp Packet sent by the client")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.client_packet_header = ProtoField.new("Client Packet Header", "tradelogiq.omegaats.tcplevel2.itch.v2.01.clientpacketheader", ftypes.STRING, nil, nil, nil, "Tradelogiq SoupTcp Client Packet Header")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.client_soup_tcp_packet = ProtoField.new("Soup Tcp Packet", "tradelogiq.omegaats.tcplevel2.itch.v2.01.clientsouptcppacket", ftypes.STRING, nil, nil, nil, "Soup Tcp Packet sent by the client")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "tradelogiq.omegaats.tcplevel2.itch.v2.01.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets carry a higher-level protocol message; zero message bytes indicate no more messages available")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.server_packet = ProtoField.new("Packet", "tradelogiq.omegaats.tcplevel2.itch.v2.01.serverpacket", ftypes.STRING, nil, nil, nil, "Tradelogiq SoupTcp Packet sent by the server")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.server_packet_header = ProtoField.new("Server Packet Header", "tradelogiq.omegaats.tcplevel2.itch.v2.01.serverpacketheader", ftypes.STRING, nil, nil, nil, "Tradelogiq SoupTcp Server Packet Header")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.server_soup_tcp_packet = ProtoField.new("Soup Tcp Packet", "tradelogiq.omegaats.tcplevel2.itch.v2.01.serversouptcppacket", ftypes.STRING, nil, nil, nil, "Soup Tcp Packet sent by the server")

-- Tradelogiq OmegaAts TcpLevel2 2.01 Application Messages
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.add_order_message = ProtoField.new("Add Order Message", "tradelogiq.omegaats.tcplevel2.itch.v2.01.addordermessage", ftypes.STRING, nil, nil, nil, "An Add Order Message indicates that a new order has been accepted by Omega ATS or Lynx ATS and was added to the visible order book.")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.cross_trade_message = ProtoField.new("Cross Trade Message", "tradelogiq.omegaats.tcplevel2.itch.v2.01.crosstrademessage", ftypes.STRING, nil, nil, nil, "Cross trades are only accepted on Omega ATS.")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.extended_stock_directory_message = ProtoField.new("Extended Stock Directory Message", "tradelogiq.omegaats.tcplevel2.itch.v2.01.extendedstockdirectorymessage", ftypes.STRING, nil, nil, nil, "Extended Stock Directory messages carry the additional reference data of bonds, debentures, rights, notes and warrants.")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.order_cancel_message = ProtoField.new("Order Cancel Message", "tradelogiq.omegaats.tcplevel2.itch.v2.01.ordercancelmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order on the book is modified as a result of a partial cancellation.")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.order_delete_message = ProtoField.new("Order Delete Message", "tradelogiq.omegaats.tcplevel2.itch.v2.01.orderdeletemessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order on the book is being cancelled.")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.order_executed_message = ProtoField.new("Order Executed Message", "tradelogiq.omegaats.tcplevel2.itch.v2.01.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order on the book is executed in whole or in part.")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.order_executed_with_price_message = ProtoField.new("Order Executed With Price Message", "tradelogiq.omegaats.tcplevel2.itch.v2.01.orderexecutedwithpricemessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order on the book is executed at a display price different from the original.")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.order_replace_message = ProtoField.new("Order Replace Message", "tradelogiq.omegaats.tcplevel2.itch.v2.01.orderreplacemessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order on the book has been cancelled and replaced.")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.stock_directory_message = ProtoField.new("Stock Directory Message", "tradelogiq.omegaats.tcplevel2.itch.v2.01.stockdirectorymessage", ftypes.STRING, nil, nil, nil, "At the start of each trading day, Tradelogiq disseminates stock directory messages for all supported securities.")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.stock_trading_action_message = ProtoField.new("Stock Trading Action Message", "tradelogiq.omegaats.tcplevel2.itch.v2.01.stocktradingactionmessage", ftypes.STRING, nil, nil, nil, "Tradelogiq uses this administrative message to indicate the current trading status of a security.")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.system_event_message = ProtoField.new("System Event Message", "tradelogiq.omegaats.tcplevel2.itch.v2.01.systemeventmessage", ftypes.STRING, nil, nil, nil, "The system event message type is used to signal a market or data feed handler event.")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.trade_amend_message = ProtoField.new("Trade Amend Message", "tradelogiq.omegaats.tcplevel2.itch.v2.01.tradeamendmessage", ftypes.STRING, nil, nil, nil, "The Trade Amend/Correction message is sent whenever an execution on Omega ATS or Lynx ATS is amended.")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.trade_bust_message = ProtoField.new("Trade Bust Message", "tradelogiq.omegaats.tcplevel2.itch.v2.01.tradebustmessage", ftypes.STRING, nil, nil, nil, "The Trade Bust message is sent whenever an execution on Omega ATS or Lynx ATS is cancelled.")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.trade_message = ProtoField.new("Trade Message", "tradelogiq.omegaats.tcplevel2.itch.v2.01.trademessage", ftypes.STRING, nil, nil, nil, "The Trade Message is designed to provide execution details for normal match events involving non-displayed order types.")

-- Tradelogiq OmegaAts TcpLevel2 2.01 Session Messages
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "tradelogiq.omegaats.tcplevel2.itch.v2.01.clientheartbeat", ftypes.BYTES, nil, nil, nil, "The client should send a Client Heartbeat Packet anytime more than 1 second passes where no data has been sent to the server")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "tradelogiq.omegaats.tcplevel2.itch.v2.01.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "tradelogiq.omegaats.tcplevel2.itch.v2.01.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The server sends this packet in response to an invalid Login Request Packet from the client and closes the socket connection")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.login_request_packet = ProtoField.new("Login Request Packet", "tradelogiq.omegaats.tcplevel2.itch.v2.01.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.logout_request = ProtoField.new("Logout Request", "tradelogiq.omegaats.tcplevel2.itch.v2.01.logoutrequest", ftypes.BYTES, nil, nil, nil, "The client may send a Logout Request Packet to request the connection be terminated")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "tradelogiq.omegaats.tcplevel2.itch.v2.01.serverheartbeat", ftypes.BYTES, nil, nil, nil, "The server should send a Server Heartbeat Packet anytime more than 1 second passes where no data has been sent to the client")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "tradelogiq.omegaats.tcplevel2.itch.v2.01.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Tradelogiq OmegaAts TcpLevel2 Itch 2.01 Generated Fields
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "tradelogiq.omegaats.tcplevel2.itch.v2.01.sequenceddatapacketsequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.experts.not_a_number = ProtoExpert.new("tradelogiq.omegaats.tcplevel2.itch.v2.01.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.experts.undecoded = ProtoExpert.new("tradelogiq.omegaats.tcplevel2.itch.v2.01.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.experts.trailing_bytes = ProtoExpert.new("tradelogiq.omegaats.tcplevel2.itch.v2.01.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.experts.packet_length_too_small = ProtoExpert.new("tradelogiq.omegaats.tcplevel2.itch.v2.01.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Tradelogiq OmegaAts TcpLevel2 Itch 2.01 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp_format = 3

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

-- Tradelogiq OmegaAts TcpLevel2 Itch 2.01 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.padding = false
show.sequences = true

-- Register Tradelogiq OmegaAts TcpLevel2 Itch 2.01 Show Options
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.show_application_messages then
    show.application_messages = omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.show_application_messages
  end
  if show.headers ~= omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.show_headers then
    show.headers = omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.show_headers
  end
  if show.padding ~= omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.show_padding then
    show.padding = omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.show_padding
  end
  if show.session_messages ~= omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.show_session_messages then
    show.session_messages = omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.show_session_messages
  end
  if show.structs ~= omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.show_structs then
    show.structs = omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.show_structs
  end
  if show.sequences ~= omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.show_sequences then
    show.sequences = omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.show_sequences
  end
  if tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp_format ~= omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.timestamp_format then
    tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp_format = omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.timestamp_format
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
tradelogiq_omegaats_tcplevel2_itch_v2_01.conversation = {}
tradelogiq_omegaats_tcplevel2_itch_v2_01.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
tradelogiq_omegaats_tcplevel2_itch_v2_01.stream_frame = nil
tradelogiq_omegaats_tcplevel2_itch_v2_01.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
tradelogiq_omegaats_tcplevel2_itch_v2_01.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
tradelogiq_omegaats_tcplevel2_itch_v2_01.conversation.data = function(packet)
  local key = tradelogiq_omegaats_tcplevel2_itch_v2_01.conversation.key(packet)
  local data = tradelogiq_omegaats_tcplevel2_itch_v2_01.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    tradelogiq_omegaats_tcplevel2_itch_v2_01.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
tradelogiq_omegaats_tcplevel2_itch_v2_01.conversation.current = nil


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
-- Tradelogiq OmegaAts TcpLevel2 Itch 2.01 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number of the next Sequenced Message to be sent. Left
-- padded with spaces

tradelogiq_omegaats_tcplevel2_itch_v2_01.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: Session ID of the session that is now logged into. Left padded with spaces

tradelogiq_omegaats_tcplevel2_itch_v2_01.accepted_session = {}

-- Size: Accepted Session
tradelogiq_omegaats_tcplevel2_itch_v2_01.accepted_session.size = 10

-- Display: Accepted Session
tradelogiq_omegaats_tcplevel2_itch_v2_01.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
tradelogiq_omegaats_tcplevel2_itch_v2_01.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Board Lot Size: Indicates a board lot size

tradelogiq_omegaats_tcplevel2_itch_v2_01.board_lot_size = {}

-- Size: Board Lot Size
tradelogiq_omegaats_tcplevel2_itch_v2_01.board_lot_size.size = 4

-- Parse: Board Lot Size
tradelogiq_omegaats_tcplevel2_itch_v2_01.board_lot_size.parse = TvbRange.uint

-- Display: Board Lot Size
tradelogiq_omegaats_tcplevel2_itch_v2_01.board_lot_size.display = function(value)
  return "Board Lot Size: "..value
end

-- Dissect: Board Lot Size
tradelogiq_omegaats_tcplevel2_itch_v2_01.board_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.board_lot_size.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.board_lot_size.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.board_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.board_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Broker Id: Buy broker number or '1' for anonymous

tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_broker_id = {}

-- Size: Buy Broker Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_broker_id.size = 2

-- Parse: Buy Broker Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_broker_id.parse = TvbRange.uint

-- Display: Buy Broker Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_broker_id.display = function(value)
  return "Buy Broker Id: "..value
end

-- Dissect: Buy Broker Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_broker_id.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_broker_id.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_broker_id.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_broker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.buy_broker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Sell Indicator: Side of order

tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_sell_indicator = {}

-- Size: Buy Sell Indicator
tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_sell_indicator.size = 1

-- Parse: Buy Sell Indicator
tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_sell_indicator.parse = TvbRange.string

-- Display: Buy Sell Indicator
tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_sell_indicator.labels = {
  ["B"] = "Buy Sell Indicator: Buy Order (B)",
  ["S"] = "Buy Sell Indicator: Sell Order (S)",
}

tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_sell_indicator.display = function(value)
  return tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_sell_indicator.labels[value] or "Buy Sell Indicator: Unknown("..value..")"
end

-- Dissect: Buy Sell Indicator
tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_sell_indicator.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_sell_indicator.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_sell_indicator.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_sell_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.buy_sell_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bypass: Whether the cross bypassed the order book

tradelogiq_omegaats_tcplevel2_itch_v2_01.bypass = {}

-- Size: Bypass
tradelogiq_omegaats_tcplevel2_itch_v2_01.bypass.size = 1

-- Parse: Bypass
tradelogiq_omegaats_tcplevel2_itch_v2_01.bypass.parse = TvbRange.string

-- Display: Bypass
tradelogiq_omegaats_tcplevel2_itch_v2_01.bypass.labels = {
  ["Y"] = "Bypass: Bypass (Y)",
  ["N"] = "Bypass: Non Bypass (N)",
}

tradelogiq_omegaats_tcplevel2_itch_v2_01.bypass.display = function(value)
  return tradelogiq_omegaats_tcplevel2_itch_v2_01.bypass.labels[value] or "Bypass: Unknown("..value..")"
end

-- Dissect: Bypass
tradelogiq_omegaats_tcplevel2_itch_v2_01.bypass.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.bypass.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.bypass.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.bypass.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.bypass, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancelled Shares: The number of shares to be removed from the display size of the order as the
-- result of a cancellation

tradelogiq_omegaats_tcplevel2_itch_v2_01.cancelled_shares = {}

-- Size: Cancelled Shares
tradelogiq_omegaats_tcplevel2_itch_v2_01.cancelled_shares.size = 4

-- Parse: Cancelled Shares
tradelogiq_omegaats_tcplevel2_itch_v2_01.cancelled_shares.parse = TvbRange.uint

-- Display: Cancelled Shares
tradelogiq_omegaats_tcplevel2_itch_v2_01.cancelled_shares.display = function(value)
  return "Cancelled Shares: "..value
end

-- Dissect: Cancelled Shares
tradelogiq_omegaats_tcplevel2_itch_v2_01.cancelled_shares.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.cancelled_shares.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.cancelled_shares.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.cancelled_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.cancelled_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying the packet the client sends

tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_type = {}

-- Size: Client Packet Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_type.size = 1

-- Parse: Client Packet Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_type.labels = {
  ["L"] = "Client Packet Type: Login Request Packet (L)",
  ["U"] = "Client Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Client Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Client Packet Type: Logout Request Packet (O)",
}

tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_type.display = function(value)
  return tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_type.labels[value] or "Client Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_type.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_type.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Broker Id: Broker number for contra side or '1' for anonymous

tradelogiq_omegaats_tcplevel2_itch_v2_01.contra_broker_id = {}

-- Size: Contra Broker Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.contra_broker_id.size = 2

-- Parse: Contra Broker Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.contra_broker_id.parse = TvbRange.uint

-- Display: Contra Broker Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.contra_broker_id.display = function(value)
  return "Contra Broker Id: "..value
end

-- Dissect: Contra Broker Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.contra_broker_id.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.contra_broker_id.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.contra_broker_id.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.contra_broker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.contra_broker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Trade Price: Price associated with the trade correction reported

tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_price = {}

-- Size: Corrected Trade Price
tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_price.size = 8

-- Parse: Corrected Trade Price
tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_price.parse = TvbRange.uint64

-- Display: Corrected Trade Price
tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_price.display = function(value)
  return "Corrected Trade Price: "..value
end

-- Translate: Corrected Trade Price
tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Corrected Trade Price
tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_price.size
  local range = buffer(offset, length)
  local raw = tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_price.parse(range)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_price.translate(raw)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.corrected_trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Trade Size: Number of shares with the trade correction

tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_size = {}

-- Size: Corrected Trade Size
tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_size.size = 4

-- Parse: Corrected Trade Size
tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_size.parse = TvbRange.uint

-- Display: Corrected Trade Size
tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_size.display = function(value)
  return "Corrected Trade Size: "..value
end

-- Dissect: Corrected Trade Size
tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_size.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_size.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_size.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.corrected_trade_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Type: The kind of cross being reported

tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_type = {}

-- Size: Cross Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_type.size = 1

-- Parse: Cross Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_type.parse = TvbRange.string

-- Display: Cross Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_type.labels = {
  ["D"] = "Cross Type: Derivatives Cross (D)",
  ["I"] = "Cross Type: Internal Cross (I)",
  ["M"] = "Cross Type: Intentional Cross (M)",
  ["N"] = "Cross Type: Net Asset Value Cross (N)",
}

tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_type.display = function(value)
  return tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_type.labels[value] or "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_type.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_type.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.cross_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: Indicates currency for the symbol

tradelogiq_omegaats_tcplevel2_itch_v2_01.currency = {}

-- Size: Currency
tradelogiq_omegaats_tcplevel2_itch_v2_01.currency.size = 3

-- Display: Currency
tradelogiq_omegaats_tcplevel2_itch_v2_01.currency.labels = {
  ["CAD"] = "Currency: Canadian Dollars (CAD)",
  ["USD"] = "Currency: Us Dollars (USD)",
}

tradelogiq_omegaats_tcplevel2_itch_v2_01.currency.display = function(value)
  return tradelogiq_omegaats_tcplevel2_itch_v2_01.currency.labels[value] or "Currency: Unknown("..value..")"
end

-- Dissect: Currency
tradelogiq_omegaats_tcplevel2_itch_v2_01.currency.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Description: Description of Security

tradelogiq_omegaats_tcplevel2_itch_v2_01.description = {}

-- Size: Description
tradelogiq_omegaats_tcplevel2_itch_v2_01.description.size = 20

-- Display: Description
tradelogiq_omegaats_tcplevel2_itch_v2_01.description.display = function(value)
  return "Description: "..value
end

-- Dissect: Description
tradelogiq_omegaats_tcplevel2_itch_v2_01.description.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.description.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.description.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.description, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dividend Indicator: Dividend frequency of the security

tradelogiq_omegaats_tcplevel2_itch_v2_01.dividend_indicator = {}

-- Size: Dividend Indicator
tradelogiq_omegaats_tcplevel2_itch_v2_01.dividend_indicator.size = 1

-- Parse: Dividend Indicator
tradelogiq_omegaats_tcplevel2_itch_v2_01.dividend_indicator.parse = TvbRange.string

-- Display: Dividend Indicator
tradelogiq_omegaats_tcplevel2_itch_v2_01.dividend_indicator.labels = {
  ["A"] = "Dividend Indicator: Annual (A)",
  ["S"] = "Dividend Indicator: Semi Annual (S)",
  ["Q"] = "Dividend Indicator: Quarterly (Q)",
  ["M"] = "Dividend Indicator: Monthly (M)",
}

tradelogiq_omegaats_tcplevel2_itch_v2_01.dividend_indicator.display = function(value)
  return tradelogiq_omegaats_tcplevel2_itch_v2_01.dividend_indicator.labels[value] or "Dividend Indicator: Unknown("..value..")"
end

-- Dissect: Dividend Indicator
tradelogiq_omegaats_tcplevel2_itch_v2_01.dividend_indicator.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.dividend_indicator.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.dividend_indicator.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.dividend_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.dividend_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: See System Event Codes below

tradelogiq_omegaats_tcplevel2_itch_v2_01.event_code = {}

-- Size: Event Code
tradelogiq_omegaats_tcplevel2_itch_v2_01.event_code.size = 1

-- Parse: Event Code
tradelogiq_omegaats_tcplevel2_itch_v2_01.event_code.parse = TvbRange.string

-- Display: Event Code
tradelogiq_omegaats_tcplevel2_itch_v2_01.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Market Hours (Q)",
  ["M"] = "Event Code: End Of Market Hours (M)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
  ["B"] = "Event Code: Trading Halted (B)",
  ["R"] = "Event Code: Trading Resumed (R)",
}

tradelogiq_omegaats_tcplevel2_itch_v2_01.event_code.display = function(value)
  return tradelogiq_omegaats_tcplevel2_itch_v2_01.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
tradelogiq_omegaats_tcplevel2_itch_v2_01.event_code.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.event_code.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.event_code.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Broker Id: Firm number or '1' for anonymous orders

tradelogiq_omegaats_tcplevel2_itch_v2_01.exec_broker_id = {}

-- Size: Exec Broker Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.exec_broker_id.size = 2

-- Parse: Exec Broker Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.exec_broker_id.parse = TvbRange.uint

-- Display: Exec Broker Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.exec_broker_id.display = function(value)
  return "Exec Broker Id: "..value
end

-- Dissect: Exec Broker Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.exec_broker_id.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.exec_broker_id.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.exec_broker_id.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.exec_broker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.exec_broker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Shares: The number of shares executed

tradelogiq_omegaats_tcplevel2_itch_v2_01.executed_shares = {}

-- Size: Executed Shares
tradelogiq_omegaats_tcplevel2_itch_v2_01.executed_shares.size = 4

-- Parse: Executed Shares
tradelogiq_omegaats_tcplevel2_itch_v2_01.executed_shares.parse = TvbRange.uint

-- Display: Executed Shares
tradelogiq_omegaats_tcplevel2_itch_v2_01.executed_shares.display = function(value)
  return "Executed Shares: "..value
end

-- Dissect: Executed Shares
tradelogiq_omegaats_tcplevel2_itch_v2_01.executed_shares.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.executed_shares.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.executed_shares.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.executed_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.executed_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Price: The display price of this execution if different from the original.

tradelogiq_omegaats_tcplevel2_itch_v2_01.execution_price = {}

-- Size: Execution Price
tradelogiq_omegaats_tcplevel2_itch_v2_01.execution_price.size = 4

-- Parse: Execution Price
tradelogiq_omegaats_tcplevel2_itch_v2_01.execution_price.parse = TvbRange.uint

-- Display: Execution Price
tradelogiq_omegaats_tcplevel2_itch_v2_01.execution_price.display = function(value)
  return "Execution Price: "..value
end

-- Translate: Execution Price
tradelogiq_omegaats_tcplevel2_itch_v2_01.execution_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Execution Price
tradelogiq_omegaats_tcplevel2_itch_v2_01.execution_price.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.execution_price.size
  local range = buffer(offset, length)
  local raw = tradelogiq_omegaats_tcplevel2_itch_v2_01.execution_price.parse(range)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.execution_price.translate(raw)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.execution_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.execution_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiry Date: Date of expiry in the format YYYYMMDD

tradelogiq_omegaats_tcplevel2_itch_v2_01.expiry_date = {}

-- Size: Expiry Date
tradelogiq_omegaats_tcplevel2_itch_v2_01.expiry_date.size = 8

-- Display: Expiry Date
tradelogiq_omegaats_tcplevel2_itch_v2_01.expiry_date.display = function(value)
  if #value < 8 then
    return "Expiry Date: "..value
  end

  return "Expiry Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Expiry Date
tradelogiq_omegaats_tcplevel2_itch_v2_01.expiry_date.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.expiry_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.expiry_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.expiry_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Frequency: Dividend frequency of the security

tradelogiq_omegaats_tcplevel2_itch_v2_01.frequency = {}

-- Size: Frequency
tradelogiq_omegaats_tcplevel2_itch_v2_01.frequency.size = 1

-- Parse: Frequency
tradelogiq_omegaats_tcplevel2_itch_v2_01.frequency.parse = TvbRange.string

-- Display: Frequency
tradelogiq_omegaats_tcplevel2_itch_v2_01.frequency.labels = {
  ["A"] = "Frequency: Annual (A)",
  ["S"] = "Frequency: Semi Annual (S)",
  ["Q"] = "Frequency: Quarterly (Q)",
  ["M"] = "Frequency: Monthly (M)",
}

tradelogiq_omegaats_tcplevel2_itch_v2_01.frequency.display = function(value)
  return tradelogiq_omegaats_tcplevel2_itch_v2_01.frequency.labels[value] or "Frequency: Unknown("..value..")"
end

-- Dissect: Frequency
tradelogiq_omegaats_tcplevel2_itch_v2_01.frequency.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.frequency.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.frequency.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.frequency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.frequency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id: Internal instrument identifier for Omega ATS and Lynx ATS

tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id = {}

-- Size: Instrument Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.size = 2

-- Parse: Instrument Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.parse = TvbRange.uint

-- Display: Instrument Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Marker: Used to denote specialty markers

tradelogiq_omegaats_tcplevel2_itch_v2_01.marker = {}

-- Size: Marker
tradelogiq_omegaats_tcplevel2_itch_v2_01.marker.size = 1

-- Parse: Marker
tradelogiq_omegaats_tcplevel2_itch_v2_01.marker.parse = TvbRange.string

-- Display: Marker
tradelogiq_omegaats_tcplevel2_itch_v2_01.marker.display = function(value)
  return "Marker: "..value
end

-- Dissect: Marker
tradelogiq_omegaats_tcplevel2_itch_v2_01.marker.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.marker.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.marker.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.marker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.marker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market: Indicates the listing market of security

tradelogiq_omegaats_tcplevel2_itch_v2_01.market = {}

-- Size: Market
tradelogiq_omegaats_tcplevel2_itch_v2_01.market.size = 1

-- Parse: Market
tradelogiq_omegaats_tcplevel2_itch_v2_01.market.parse = TvbRange.string

-- Display: Market
tradelogiq_omegaats_tcplevel2_itch_v2_01.market.labels = {
  ["t"] = "Market: Tsx (t)",
  ["v"] = "Market: Tsx Venture (v)",
  ["c"] = "Market: Cse (c)",
  ["q"] = "Market: Nasdaq Canada (q)",
  ["o"] = "Market: Omega Ats (o)",
  ["z"] = "Market: Cboe Canada (z)",
}

tradelogiq_omegaats_tcplevel2_itch_v2_01.market.display = function(value)
  return tradelogiq_omegaats_tcplevel2_itch_v2_01.market.labels[value] or "Market: Unknown("..value..")"
end

-- Dissect: Market
tradelogiq_omegaats_tcplevel2_itch_v2_01.market.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.market.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.market.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: Day unique Match Number for this execution.

tradelogiq_omegaats_tcplevel2_itch_v2_01.match_number = {}

-- Size: Match Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.match_number.size = 4

-- Parse: Match Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.match_number.parse = TvbRange.uint

-- Display: Match Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.match_number.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.match_number.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.match_number.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

tradelogiq_omegaats_tcplevel2_itch_v2_01.message_type = {}

-- Size: Message Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.message_type.size = 1

-- Parse: Message Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.message_type.parse = TvbRange.string

-- Display: Message Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.message_type.labels = {
  ["S"] = "Message Type: System Event Message (S)",
  ["R"] = "Message Type: Stock Directory Message (R)",
  ["r"] = "Message Type: Extended Stock Directory Message (r)",
  ["H"] = "Message Type: Stock Trading Action Message (H)",
  ["A"] = "Message Type: Add Order Message (A)",
  ["E"] = "Message Type: Order Executed Message (E)",
  ["C"] = "Message Type: Order Executed With Price Message (C)",
  ["D"] = "Message Type: Order Delete Message (D)",
  ["U"] = "Message Type: Order Replace Message (U)",
  ["X"] = "Message Type: Order Cancel Message (X)",
  ["P"] = "Message Type: Trade Message (P)",
  ["Q"] = "Message Type: Cross Trade Message (Q)",
  ["B"] = "Message Type: Trade Bust Message (B)",
  ["M"] = "Message Type: Trade Amend Message (M)",
}

tradelogiq_omegaats_tcplevel2_itch_v2_01.message_type.display = function(value)
  return tradelogiq_omegaats_tcplevel2_itch_v2_01.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.message_type.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.message_type.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.message_type.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Midpoint Book Trade: Yes represents Midpoint Book trade on Lynx ATS

tradelogiq_omegaats_tcplevel2_itch_v2_01.midpoint_book_trade = {}

-- Size: Midpoint Book Trade
tradelogiq_omegaats_tcplevel2_itch_v2_01.midpoint_book_trade.size = 4

-- Parse: Midpoint Book Trade
tradelogiq_omegaats_tcplevel2_itch_v2_01.midpoint_book_trade.parse = TvbRange.uint

-- Display: Midpoint Book Trade
tradelogiq_omegaats_tcplevel2_itch_v2_01.midpoint_book_trade.labels = {
  [0] = "Midpoint Book Trade: No (0)",
  [1] = "Midpoint Book Trade: Yes (1)",
}

tradelogiq_omegaats_tcplevel2_itch_v2_01.midpoint_book_trade.display = function(value)
  return tradelogiq_omegaats_tcplevel2_itch_v2_01.midpoint_book_trade.labels[value] or "Midpoint Book Trade: Unknown("..value..")"
end

-- Dissect: Midpoint Book Trade
tradelogiq_omegaats_tcplevel2_itch_v2_01.midpoint_book_trade.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.midpoint_book_trade.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.midpoint_book_trade.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.midpoint_book_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.midpoint_book_trade, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Order Reference Number: The order reference number for this order at time of replacement

tradelogiq_omegaats_tcplevel2_itch_v2_01.new_order_reference_number = {}

-- Size: New Order Reference Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.new_order_reference_number.size = 4

-- Parse: New Order Reference Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.new_order_reference_number.parse = TvbRange.uint

-- Display: New Order Reference Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.new_order_reference_number.display = function(value)
  return "New Order Reference Number: "..value
end

-- Dissect: New Order Reference Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.new_order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.new_order_reference_number.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.new_order_reference_number.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.new_order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.new_order_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Reference Number: Unique reference number assigned to the new order.

tradelogiq_omegaats_tcplevel2_itch_v2_01.order_reference_number = {}

-- Size: Order Reference Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_reference_number.size = 4

-- Parse: Order Reference Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_reference_number.parse = TvbRange.uint

-- Display: Order Reference Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_reference_number.display = function(value)
  return "Order Reference Number: "..value
end

-- Dissect: Order Reference Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_reference_number.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_reference_number.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.order_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Order Reference Number: The original reference number of the order being replaced

tradelogiq_omegaats_tcplevel2_itch_v2_01.original_order_reference_number = {}

-- Size: Original Order Reference Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.original_order_reference_number.size = 4

-- Parse: Original Order Reference Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.original_order_reference_number.parse = TvbRange.uint

-- Display: Original Order Reference Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.original_order_reference_number.display = function(value)
  return "Original Order Reference Number: "..value
end

-- Dissect: Original Order Reference Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.original_order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.original_order_reference_number.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.original_order_reference_number.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.original_order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.original_order_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Id: Original internal number of the given trade transaction

tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_id = {}

-- Size: Original Trade Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_id.size = 4

-- Parse: Original Trade Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_id.parse = TvbRange.uint

-- Display: Original Trade Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_id.display = function(value)
  return "Original Trade Id: "..value
end

-- Dissect: Original Trade Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_id.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_id.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_id.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.original_trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Price: Original price associated with the trade transaction

tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_price = {}

-- Size: Original Trade Price
tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_price.size = 8

-- Parse: Original Trade Price
tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_price.parse = TvbRange.uint64

-- Display: Original Trade Price
tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_price.display = function(value)
  return "Original Trade Price: "..value
end

-- Translate: Original Trade Price
tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Original Trade Price
tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_price.size
  local range = buffer(offset, length)
  local raw = tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_price.parse(range)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_price.translate(raw)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.original_trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Size: Trade Size reported on the original trade transaction

tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_size = {}

-- Size: Original Trade Size
tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_size.size = 4

-- Parse: Original Trade Size
tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_size.parse = TvbRange.uint

-- Display: Original Trade Size
tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_size.display = function(value)
  return "Original Trade Size: "..value
end

-- Dissect: Original Trade Size
tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_size.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_size.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_size.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.original_trade_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Number of bytes after this field until the next packet

tradelogiq_omegaats_tcplevel2_itch_v2_01.packet_length = {}

-- Size: Packet Length
tradelogiq_omegaats_tcplevel2_itch_v2_01.packet_length.size = 2

-- Parse: Packet Length
tradelogiq_omegaats_tcplevel2_itch_v2_01.packet_length.parse = TvbRange.uint

-- Display: Packet Length
tradelogiq_omegaats_tcplevel2_itch_v2_01.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
tradelogiq_omegaats_tcplevel2_itch_v2_01.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.packet_length.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.packet_length.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Password, case-insensitive and padded on the right with spaces

tradelogiq_omegaats_tcplevel2_itch_v2_01.password = {}

-- Size: Password
tradelogiq_omegaats_tcplevel2_itch_v2_01.password.size = 10

-- Display: Password
tradelogiq_omegaats_tcplevel2_itch_v2_01.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
tradelogiq_omegaats_tcplevel2_itch_v2_01.password.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: The display price of the new order.

tradelogiq_omegaats_tcplevel2_itch_v2_01.price = {}

-- Size: Price
tradelogiq_omegaats_tcplevel2_itch_v2_01.price.size = 4

-- Parse: Price
tradelogiq_omegaats_tcplevel2_itch_v2_01.price.parse = TvbRange.uint

-- Display: Price
tradelogiq_omegaats_tcplevel2_itch_v2_01.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
tradelogiq_omegaats_tcplevel2_itch_v2_01.price.translate = function(raw)
  return raw/10000
end

-- Dissect: Price
tradelogiq_omegaats_tcplevel2_itch_v2_01.price.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.price.size
  local range = buffer(offset, length)
  local raw = tradelogiq_omegaats_tcplevel2_itch_v2_01.price.parse(range)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.price.translate(raw)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: Reason the security is halted. Note: Field may be blank

tradelogiq_omegaats_tcplevel2_itch_v2_01.reason = {}

-- Size: Reason
tradelogiq_omegaats_tcplevel2_itch_v2_01.reason.size = 4

-- Display: Reason
tradelogiq_omegaats_tcplevel2_itch_v2_01.reason.labels = {
  ["R"] = "Reason: Regulatory Halt (R)",
  ["B"] = "Reason: Business Halt (B)",
}

tradelogiq_omegaats_tcplevel2_itch_v2_01.reason.display = function(value)
  return tradelogiq_omegaats_tcplevel2_itch_v2_01.reason.labels[value] or "Reason: Unknown("..value..")"
end

-- Dissect: Reason
tradelogiq_omegaats_tcplevel2_itch_v2_01.reason.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Why the login was rejected

tradelogiq_omegaats_tcplevel2_itch_v2_01.reject_reason_code = {}

-- Size: Reject Reason Code
tradelogiq_omegaats_tcplevel2_itch_v2_01.reject_reason_code.size = 1

-- Parse: Reject Reason Code
tradelogiq_omegaats_tcplevel2_itch_v2_01.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
tradelogiq_omegaats_tcplevel2_itch_v2_01.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

tradelogiq_omegaats_tcplevel2_itch_v2_01.reject_reason_code.display = function(value)
  return tradelogiq_omegaats_tcplevel2_itch_v2_01.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
tradelogiq_omegaats_tcplevel2_itch_v2_01.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.reject_reason_code.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.reject_reason_code.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number the client wants to receive upon
-- connection or 0 to start receiving the most recently generated message

tradelogiq_omegaats_tcplevel2_itch_v2_01.requested_sequence_number = {}

-- Size: Requested Sequence Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
tradelogiq_omegaats_tcplevel2_itch_v2_01.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies session to log onto. All blanks to log onto the currently active
-- session

tradelogiq_omegaats_tcplevel2_itch_v2_01.requested_session = {}

-- Size: Requested Session
tradelogiq_omegaats_tcplevel2_itch_v2_01.requested_session.size = 10

-- Display: Requested Session
tradelogiq_omegaats_tcplevel2_itch_v2_01.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
tradelogiq_omegaats_tcplevel2_itch_v2_01.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.requested_session.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved

tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1 = {}

-- Size: Reserved 1
tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.size = 1

-- Parse: Reserved 1
tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.parse(range):tohex(false, " ")
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 2: Reserved

tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2 = {}

-- Size: Reserved 2
tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.size = 2

-- Parse: Reserved 2
tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.parse(range):tohex(false, " ")
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 3: Reserved

tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_3 = {}

-- Size: Reserved 3
tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_3.size = 3

-- Parse: Reserved 3
tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_3.parse = TvbRange.bytes

-- Display: Reserved 3
tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_3.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_3.parse(range):tohex(false, " ")
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.reserved_3, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 9: Reserved for future use

tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_9 = {}

-- Size: Reserved 9
tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_9.size = 9

-- Parse: Reserved 9
tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_9.parse = TvbRange.bytes

-- Display: Reserved 9
tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_9.display = function(value)
  return "Reserved 9: "..value
end

-- Dissect: Reserved 9
tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_9.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_9.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_9.parse(range):tohex(false, " ")
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_9.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.reserved_9, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Type: Instrument class of the security

tradelogiq_omegaats_tcplevel2_itch_v2_01.security_type = {}

-- Size: Security Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.security_type.size = 1

-- Parse: Security Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.security_type.parse = TvbRange.string

-- Display: Security Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.security_type.labels = {
  ["b"] = "Security Type: Bonds (b)",
  ["d"] = "Security Type: Debentures (d)",
  ["r"] = "Security Type: Rights (r)",
  ["n"] = "Security Type: Notes (n)",
  ["w"] = "Security Type: Warrants (w)",
}

tradelogiq_omegaats_tcplevel2_itch_v2_01.security_type.display = function(value)
  return tradelogiq_omegaats_tcplevel2_itch_v2_01.security_type.labels[value] or "Security Type: Unknown("..value..")"
end

-- Dissect: Security Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.security_type.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.security_type.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.security_type.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Broker Id: Sell broker number or '1' for anonymous

tradelogiq_omegaats_tcplevel2_itch_v2_01.sell_broker_id = {}

-- Size: Sell Broker Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.sell_broker_id.size = 2

-- Parse: Sell Broker Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.sell_broker_id.parse = TvbRange.uint

-- Display: Sell Broker Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.sell_broker_id.display = function(value)
  return "Sell Broker Id: "..value
end

-- Dissect: Sell Broker Id
tradelogiq_omegaats_tcplevel2_itch_v2_01.sell_broker_id.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.sell_broker_id.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.sell_broker_id.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.sell_broker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.sell_broker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying the packet the server sends

tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_type = {}

-- Size: Server Packet Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_type.size = 1

-- Parse: Server Packet Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_type.labels = {
  ["A"] = "Server Packet Type: Login Accepted Packet (A)",
  ["J"] = "Server Packet Type: Login Rejected Packet (J)",
  ["S"] = "Server Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Server Packet Type: Server Heartbeat Packet (H)",
}

tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_type.display = function(value)
  return tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_type.labels[value] or "Server Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_type.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_type.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Type: Settlement terms of the cross

tradelogiq_omegaats_tcplevel2_itch_v2_01.settlement_type = {}

-- Size: Settlement Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.settlement_type.size = 1

-- Parse: Settlement Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.settlement_type.parse = TvbRange.string

-- Display: Settlement Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.settlement_type.labels = {
  ["0"] = "Settlement Type: Regular Settlement (0)",
  ["1"] = "Settlement Type: Cash (1)",
  ["2"] = "Settlement Type: Next Day (2)",
  ["3"] = "Settlement Type: Delayed Delivery (3)",
}

tradelogiq_omegaats_tcplevel2_itch_v2_01.settlement_type.display = function(value)
  return tradelogiq_omegaats_tcplevel2_itch_v2_01.settlement_type.labels[value] or "Settlement Type: Unknown("..value..")"
end

-- Dissect: Settlement Type
tradelogiq_omegaats_tcplevel2_itch_v2_01.settlement_type.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.settlement_type.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.settlement_type.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.settlement_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.settlement_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares: Total number of shares associated with the order being added to the book

tradelogiq_omegaats_tcplevel2_itch_v2_01.shares = {}

-- Size: Shares
tradelogiq_omegaats_tcplevel2_itch_v2_01.shares.size = 4

-- Parse: Shares
tradelogiq_omegaats_tcplevel2_itch_v2_01.shares.parse = TvbRange.uint

-- Display: Shares
tradelogiq_omegaats_tcplevel2_itch_v2_01.shares.display = function(value)
  return "Shares: "..value
end

-- Dissect: Shares
tradelogiq_omegaats_tcplevel2_itch_v2_01.shares.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.shares.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.shares.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shortable: Indicates the short status of a security

tradelogiq_omegaats_tcplevel2_itch_v2_01.shortable = {}

-- Size: Shortable
tradelogiq_omegaats_tcplevel2_itch_v2_01.shortable.size = 1

-- Parse: Shortable
tradelogiq_omegaats_tcplevel2_itch_v2_01.shortable.parse = TvbRange.string

-- Display: Shortable
tradelogiq_omegaats_tcplevel2_itch_v2_01.shortable.labels = {
  ["E"] = "Shortable: Short Exempt (E)",
  ["S"] = "Shortable: Shortable (S)",
  ["N"] = "Shortable: Not Shortable (N)",
}

tradelogiq_omegaats_tcplevel2_itch_v2_01.shortable.display = function(value)
  return tradelogiq_omegaats_tcplevel2_itch_v2_01.shortable.labels[value] or "Shortable: Unknown("..value..")"
end

-- Dissect: Shortable
tradelogiq_omegaats_tcplevel2_itch_v2_01.shortable.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.shortable.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.shortable.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.shortable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.shortable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Side of execution. Note: side will always be 'B'

tradelogiq_omegaats_tcplevel2_itch_v2_01.side = {}

-- Size: Side
tradelogiq_omegaats_tcplevel2_itch_v2_01.side.size = 1

-- Parse: Side
tradelogiq_omegaats_tcplevel2_itch_v2_01.side.parse = TvbRange.string

-- Display: Side
tradelogiq_omegaats_tcplevel2_itch_v2_01.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
}

tradelogiq_omegaats_tcplevel2_itch_v2_01.side.display = function(value)
  return tradelogiq_omegaats_tcplevel2_itch_v2_01.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
tradelogiq_omegaats_tcplevel2_itch_v2_01.side.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.side.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.side.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock: Denotes the security symbol on Omega ATS and Lynx ATS

tradelogiq_omegaats_tcplevel2_itch_v2_01.stock = {}

-- Size: Stock
tradelogiq_omegaats_tcplevel2_itch_v2_01.stock.size = 10

-- Display: Stock
tradelogiq_omegaats_tcplevel2_itch_v2_01.stock.display = function(value)
  return "Stock: "..value
end

-- Dissect: Stock
tradelogiq_omegaats_tcplevel2_itch_v2_01.stock.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.stock.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.stock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.stock, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Nanoseconds since midnight.

tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp = {}

-- Size: Timestamp
tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.size = 8

-- Parse: Timestamp
tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading State: The current trading state for the issue

tradelogiq_omegaats_tcplevel2_itch_v2_01.trading_state = {}

-- Size: Trading State
tradelogiq_omegaats_tcplevel2_itch_v2_01.trading_state.size = 1

-- Parse: Trading State
tradelogiq_omegaats_tcplevel2_itch_v2_01.trading_state.parse = TvbRange.string

-- Display: Trading State
tradelogiq_omegaats_tcplevel2_itch_v2_01.trading_state.labels = {
  ["H"] = "Trading State: Halted (H)",
  ["T"] = "Trading State: Trading (T)",
}

tradelogiq_omegaats_tcplevel2_itch_v2_01.trading_state.display = function(value)
  return tradelogiq_omegaats_tcplevel2_itch_v2_01.trading_state.labels[value] or "Trading State: Unknown("..value..")"
end

-- Dissect: Trading State
tradelogiq_omegaats_tcplevel2_itch_v2_01.trading_state.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.trading_state.size
  local range = buffer(offset, length)
  local value = tradelogiq_omegaats_tcplevel2_itch_v2_01.trading_state.parse(range)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message: Data defined by a higher protocol

tradelogiq_omegaats_tcplevel2_itch_v2_01.unsequenced_message = {}

-- Display: Unsequenced Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect runtime sized field: Unsequenced Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.unsequenced_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.unsequenced_message.display(value, packet, parent, size)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.unsequenced_message, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Username: Username, case-insensitive and padded on the right with spaces

tradelogiq_omegaats_tcplevel2_itch_v2_01.username = {}

-- Size: Username
tradelogiq_omegaats_tcplevel2_itch_v2_01.username.size = 6

-- Display: Username
tradelogiq_omegaats_tcplevel2_itch_v2_01.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
tradelogiq_omegaats_tcplevel2_itch_v2_01.username.dissect = function(buffer, offset, packet, parent)
  local length = tradelogiq_omegaats_tcplevel2_itch_v2_01.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Tradelogiq OmegaAts TcpLevel2 Itch 2.01
-----------------------------------------------------------------------

-- ***********************************************************************
-- Trade Amend Message: The Trade Amend/Correction message is sent whenever an execution on Omega
-- ATS or Lynx ATS is amended.

tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_amend_message = {}

-- Size: Trade Amend Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_amend_message.size =
  tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_id.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_price.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_size.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_price.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_size.size

-- Display: Trade Amend Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_amend_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Amend Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_amend_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 1: Alpha
  if show.padding then
    index, reserved_1 = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.size
  end

  -- Instrument Id: Integer
  index, instrument_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.dissect(buffer, index, packet, parent)

  -- Original Trade Id: Integer
  index, original_trade_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_id.dissect(buffer, index, packet, parent)

  -- Original Trade Price: Price
  index, original_trade_price = tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_price.dissect(buffer, index, packet, parent)

  -- Original Trade Size: Integer
  index, original_trade_size = tradelogiq_omegaats_tcplevel2_itch_v2_01.original_trade_size.dissect(buffer, index, packet, parent)

  -- Corrected Trade Price: Price
  index, corrected_trade_price = tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_price.dissect(buffer, index, packet, parent)

  -- Corrected Trade Size: Integer
  index, corrected_trade_size = tradelogiq_omegaats_tcplevel2_itch_v2_01.corrected_trade_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Amend Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_amend_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.trade_amend_message, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_amend_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_amend_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_amend_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Bust Message: The Trade Bust message is sent whenever an execution on Omega ATS or Lynx ATS
-- is cancelled.

tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_bust_message = {}

-- Size: Trade Bust Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_bust_message.size =
  tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.match_number.size

-- Display: Trade Bust Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_bust_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Bust Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_bust_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 1: Alpha
  if show.padding then
    index, reserved_1 = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.size
  end

  -- Instrument Id: Integer
  index, instrument_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = tradelogiq_omegaats_tcplevel2_itch_v2_01.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Bust Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_bust_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.trade_bust_message, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_bust_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_bust_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_bust_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cross Trade Message: Cross trades are only accepted on Omega ATS.

tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_trade_message = {}

-- Size: Cross Trade Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_trade_message.size =
  tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_type.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.shares.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.price.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.match_number.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_broker_id.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.sell_broker_id.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.bypass.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.settlement_type.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.size

-- Display: Cross Trade Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cross Trade Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cross Type: Alpha
  index, cross_type = tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_type.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.dissect(buffer, index, packet, parent)

  -- Shares: Integer
  index, shares = tradelogiq_omegaats_tcplevel2_itch_v2_01.shares.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = tradelogiq_omegaats_tcplevel2_itch_v2_01.price.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = tradelogiq_omegaats_tcplevel2_itch_v2_01.match_number.dissect(buffer, index, packet, parent)

  -- Buy Broker Id: Integer
  index, buy_broker_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_broker_id.dissect(buffer, index, packet, parent)

  -- Sell Broker Id: Integer
  index, sell_broker_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.sell_broker_id.dissect(buffer, index, packet, parent)

  -- Bypass: Alpha
  index, bypass = tradelogiq_omegaats_tcplevel2_itch_v2_01.bypass.dissect(buffer, index, packet, parent)

  -- Settlement Type: ASCII
  index, settlement_type = tradelogiq_omegaats_tcplevel2_itch_v2_01.settlement_type.dissect(buffer, index, packet, parent)

  -- Reserved 2: Alpha
  if show.padding then
    index, reserved_2 = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.size
  end

  return index
end

-- Dissect: Cross Trade Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.cross_trade_message, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message: The Trade Message is designed to provide execution details for normal match events
-- involving non-displayed order types.

tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_message = {}

-- Size: Trade Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_message.size =
  tradelogiq_omegaats_tcplevel2_itch_v2_01.side.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.midpoint_book_trade.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.shares.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.price.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.match_number.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_broker_id.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.sell_broker_id.size

-- Display: Trade Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Side: Alpha
  index, side = tradelogiq_omegaats_tcplevel2_itch_v2_01.side.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.dissect(buffer, index, packet, parent)

  -- Midpoint Book Trade: Integer
  index, midpoint_book_trade = tradelogiq_omegaats_tcplevel2_itch_v2_01.midpoint_book_trade.dissect(buffer, index, packet, parent)

  -- Shares: Integer
  index, shares = tradelogiq_omegaats_tcplevel2_itch_v2_01.shares.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = tradelogiq_omegaats_tcplevel2_itch_v2_01.price.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = tradelogiq_omegaats_tcplevel2_itch_v2_01.match_number.dissect(buffer, index, packet, parent)

  -- Buy Broker Id: Integer
  index, buy_broker_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_broker_id.dissect(buffer, index, packet, parent)

  -- Sell Broker Id: Integer
  index, sell_broker_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.sell_broker_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.trade_message, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancel Message: This message is sent whenever an order on the book is modified as a result
-- of a partial cancellation.

tradelogiq_omegaats_tcplevel2_itch_v2_01.order_cancel_message = {}

-- Size: Order Cancel Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_cancel_message.size =
  tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.order_reference_number.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.cancelled_shares.size

-- Display: Order Cancel Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 1: Alpha
  if show.padding then
    index, reserved_1 = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.size
  end

  -- Instrument Id: Integer
  index, instrument_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_reference_number.dissect(buffer, index, packet, parent)

  -- Cancelled Shares: Integer
  index, cancelled_shares = tradelogiq_omegaats_tcplevel2_itch_v2_01.cancelled_shares.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.order_cancel_message, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.order_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Replace Message: This message is sent whenever an order on the book has been cancelled and
-- replaced.

tradelogiq_omegaats_tcplevel2_itch_v2_01.order_replace_message = {}

-- Size: Order Replace Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_replace_message.size =
  tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.original_order_reference_number.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.new_order_reference_number.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.shares.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.price.size

-- Display: Order Replace Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_replace_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replace Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_replace_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 1: Alpha
  if show.padding then
    index, reserved_1 = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.size
  end

  -- Instrument Id: Integer
  index, instrument_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.dissect(buffer, index, packet, parent)

  -- Original Order Reference Number: Integer
  index, original_order_reference_number = tradelogiq_omegaats_tcplevel2_itch_v2_01.original_order_reference_number.dissect(buffer, index, packet, parent)

  -- New Order Reference Number: Integer
  index, new_order_reference_number = tradelogiq_omegaats_tcplevel2_itch_v2_01.new_order_reference_number.dissect(buffer, index, packet, parent)

  -- Shares: Integer
  index, shares = tradelogiq_omegaats_tcplevel2_itch_v2_01.shares.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = tradelogiq_omegaats_tcplevel2_itch_v2_01.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replace Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_replace_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.order_replace_message, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_replace_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_replace_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.order_replace_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Delete Message: This message is sent whenever an order on the book is being cancelled.

tradelogiq_omegaats_tcplevel2_itch_v2_01.order_delete_message = {}

-- Size: Order Delete Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_delete_message.size =
  tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.order_reference_number.size

-- Display: Order Delete Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Delete Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 1: Alpha
  if show.padding then
    index, reserved_1 = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_1.size
  end

  -- Instrument Id: Integer
  index, instrument_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Delete Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.order_delete_message, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.order_delete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed With Price Message: This message is sent whenever an order on the book is executed
-- at a display price different from the original.

tradelogiq_omegaats_tcplevel2_itch_v2_01.order_executed_with_price_message = {}

-- Size: Order Executed With Price Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_executed_with_price_message.size =
  tradelogiq_omegaats_tcplevel2_itch_v2_01.marker.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.order_reference_number.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.executed_shares.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.execution_price.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.match_number.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.contra_broker_id.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.size

-- Display: Order Executed With Price Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_executed_with_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed With Price Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_executed_with_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Marker: Alphanumeric
  index, marker = tradelogiq_omegaats_tcplevel2_itch_v2_01.marker.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_reference_number.dissect(buffer, index, packet, parent)

  -- Executed Shares: Integer
  index, executed_shares = tradelogiq_omegaats_tcplevel2_itch_v2_01.executed_shares.dissect(buffer, index, packet, parent)

  -- Execution Price: Integer
  index, execution_price = tradelogiq_omegaats_tcplevel2_itch_v2_01.execution_price.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = tradelogiq_omegaats_tcplevel2_itch_v2_01.match_number.dissect(buffer, index, packet, parent)

  -- Contra Broker Id: Integer
  index, contra_broker_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.contra_broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: Alpha
  if show.padding then
    index, reserved_2 = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.size
  end

  return index
end

-- Dissect: Order Executed With Price Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_executed_with_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.order_executed_with_price_message, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_executed_with_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_executed_with_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.order_executed_with_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: This message is sent whenever an order on the book is executed in whole
-- or in part.

tradelogiq_omegaats_tcplevel2_itch_v2_01.order_executed_message = {}

-- Size: Order Executed Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_executed_message.size =
  tradelogiq_omegaats_tcplevel2_itch_v2_01.marker.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.order_reference_number.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.executed_shares.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.match_number.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.contra_broker_id.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.size

-- Display: Order Executed Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Marker: Alphanumeric
  index, marker = tradelogiq_omegaats_tcplevel2_itch_v2_01.marker.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_reference_number.dissect(buffer, index, packet, parent)

  -- Executed Shares: Integer
  index, executed_shares = tradelogiq_omegaats_tcplevel2_itch_v2_01.executed_shares.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = tradelogiq_omegaats_tcplevel2_itch_v2_01.match_number.dissect(buffer, index, packet, parent)

  -- Contra Broker Id: Integer
  index, contra_broker_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.contra_broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: Alpha
  if show.padding then
    index, reserved_2 = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.size
  end

  return index
end

-- Dissect: Order Executed Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.order_executed_message, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Message: An Add Order Message indicates that a new order has been accepted by Omega ATS
-- or Lynx ATS and was added to the visible order book.

tradelogiq_omegaats_tcplevel2_itch_v2_01.add_order_message = {}

-- Size: Add Order Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.add_order_message.size =
  tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_sell_indicator.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.order_reference_number.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.shares.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.price.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.exec_broker_id.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.size

-- Display: Add Order Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Buy Sell Indicator: Alphabetic
  index, buy_sell_indicator = tradelogiq_omegaats_tcplevel2_itch_v2_01.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_reference_number.dissect(buffer, index, packet, parent)

  -- Shares: Integer
  index, shares = tradelogiq_omegaats_tcplevel2_itch_v2_01.shares.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = tradelogiq_omegaats_tcplevel2_itch_v2_01.price.dissect(buffer, index, packet, parent)

  -- Exec Broker Id: Integer
  index, exec_broker_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.exec_broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: Alpha
  if show.padding then
    index, reserved_2 = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.size
  end

  return index
end

-- Dissect: Add Order Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.add_order_message, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Trading Action Message: Tradelogiq uses this administrative message to indicate the current
-- trading status of a security.

tradelogiq_omegaats_tcplevel2_itch_v2_01.stock_trading_action_message = {}

-- Size: Stock Trading Action Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.stock_trading_action_message.size =
  tradelogiq_omegaats_tcplevel2_itch_v2_01.trading_state.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.reason.size

-- Display: Stock Trading Action Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.stock_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Trading Action Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.stock_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trading State: Alpha
  index, trading_state = tradelogiq_omegaats_tcplevel2_itch_v2_01.trading_state.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.dissect(buffer, index, packet, parent)

  -- Reason: Alphanumeric
  index, reason = tradelogiq_omegaats_tcplevel2_itch_v2_01.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Trading Action Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.stock_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.stock_trading_action_message, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.stock_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.stock_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.stock_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Extended Stock Directory Message: Extended Stock Directory messages carry the additional
-- reference data of bonds, debentures, rights, notes and warrants.

tradelogiq_omegaats_tcplevel2_itch_v2_01.extended_stock_directory_message = {}

-- Size: Extended Stock Directory Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.extended_stock_directory_message.size =
  tradelogiq_omegaats_tcplevel2_itch_v2_01.market.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.stock.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.board_lot_size.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.shortable.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.frequency.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_9.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.currency.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.security_type.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.expiry_date.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.description.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_3.size

-- Display: Extended Stock Directory Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.extended_stock_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Extended Stock Directory Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.extended_stock_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market: Alphanumeric
  index, market = tradelogiq_omegaats_tcplevel2_itch_v2_01.market.dissect(buffer, index, packet, parent)

  -- Stock: Alphanumeric & '.'
  index, stock = tradelogiq_omegaats_tcplevel2_itch_v2_01.stock.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.dissect(buffer, index, packet, parent)

  -- Board Lot Size: Integer
  index, board_lot_size = tradelogiq_omegaats_tcplevel2_itch_v2_01.board_lot_size.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.dissect(buffer, index, packet, parent)

  -- Shortable: Alpha
  index, shortable = tradelogiq_omegaats_tcplevel2_itch_v2_01.shortable.dissect(buffer, index, packet, parent)

  -- Frequency: Alpha
  index, frequency = tradelogiq_omegaats_tcplevel2_itch_v2_01.frequency.dissect(buffer, index, packet, parent)

  -- Reserved 9: Alphanumeric
  if show.padding then
    index, reserved_9 = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_9.dissect(buffer, index, packet, parent)
  else
    index = index + tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_9.size
  end

  -- Currency: Alpha
  index, currency = tradelogiq_omegaats_tcplevel2_itch_v2_01.currency.dissect(buffer, index, packet, parent)

  -- Security Type: Alpha
  index, security_type = tradelogiq_omegaats_tcplevel2_itch_v2_01.security_type.dissect(buffer, index, packet, parent)

  -- Expiry Date: Date
  index, expiry_date = tradelogiq_omegaats_tcplevel2_itch_v2_01.expiry_date.dissect(buffer, index, packet, parent)

  -- Description: Alphanumeric
  index, description = tradelogiq_omegaats_tcplevel2_itch_v2_01.description.dissect(buffer, index, packet, parent)

  -- Reserved 3: Alpha
  if show.padding then
    index, reserved_3 = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_3.size
  end

  return index
end

-- Dissect: Extended Stock Directory Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.extended_stock_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.extended_stock_directory_message, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.extended_stock_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.extended_stock_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.extended_stock_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Directory Message: At the start of each trading day, Tradelogiq disseminates stock
-- directory messages for all supported securities.

tradelogiq_omegaats_tcplevel2_itch_v2_01.stock_directory_message = {}

-- Size: Stock Directory Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.stock_directory_message.size =
  tradelogiq_omegaats_tcplevel2_itch_v2_01.market.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.stock.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.board_lot_size.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.shortable.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.dividend_indicator.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_9.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.currency.size

-- Display: Stock Directory Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.stock_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Directory Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.stock_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market: Alphanumeric
  index, market = tradelogiq_omegaats_tcplevel2_itch_v2_01.market.dissect(buffer, index, packet, parent)

  -- Stock: Alphanumeric & '.'
  index, stock = tradelogiq_omegaats_tcplevel2_itch_v2_01.stock.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.dissect(buffer, index, packet, parent)

  -- Board Lot Size: Integer
  index, board_lot_size = tradelogiq_omegaats_tcplevel2_itch_v2_01.board_lot_size.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = tradelogiq_omegaats_tcplevel2_itch_v2_01.instrument_id.dissect(buffer, index, packet, parent)

  -- Shortable: Alpha
  index, shortable = tradelogiq_omegaats_tcplevel2_itch_v2_01.shortable.dissect(buffer, index, packet, parent)

  -- Dividend Indicator: Alpha
  index, dividend_indicator = tradelogiq_omegaats_tcplevel2_itch_v2_01.dividend_indicator.dissect(buffer, index, packet, parent)

  -- Reserved 9: Alphanumeric
  if show.padding then
    index, reserved_9 = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_9.dissect(buffer, index, packet, parent)
  else
    index = index + tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_9.size
  end

  -- Currency: Alpha
  index, currency = tradelogiq_omegaats_tcplevel2_itch_v2_01.currency.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Directory Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.stock_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.stock_directory_message, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.stock_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.stock_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.stock_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The system event message type is used to signal a market or data feed
-- handler event.

tradelogiq_omegaats_tcplevel2_itch_v2_01.system_event_message = {}

-- Size: System Event Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.system_event_message.size =
  tradelogiq_omegaats_tcplevel2_itch_v2_01.event_code.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.size

-- Display: System Event Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Event Code: Alpha
  index, event_code = tradelogiq_omegaats_tcplevel2_itch_v2_01.event_code.dissect(buffer, index, packet, parent)

  -- Reserved 2: Alpha
  if show.padding then
    index, reserved_2 = tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + tradelogiq_omegaats_tcplevel2_itch_v2_01.reserved_2.size
  end

  -- Timestamp: Integer
  index, timestamp = tradelogiq_omegaats_tcplevel2_itch_v2_01.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.system_event_message, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

tradelogiq_omegaats_tcplevel2_itch_v2_01.payload = {}

-- Dispatch: Payload
tradelogiq_omegaats_tcplevel2_itch_v2_01.payload.dispatch = {
  ["S"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.system_event_message.dissect,
  ["R"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.stock_directory_message.dissect,
  ["r"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.extended_stock_directory_message.dissect,
  ["H"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.stock_trading_action_message.dissect,
  ["A"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.add_order_message.dissect,
  ["E"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_executed_message.dissect,
  ["C"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_executed_with_price_message.dissect,
  ["D"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_delete_message.dissect,
  ["U"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_replace_message.dissect,
  ["X"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.order_cancel_message.dissect,
  ["P"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_message.dissect,
  ["Q"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.cross_trade_message.dissect,
  ["B"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_bust_message.dissect,
  ["M"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.trade_amend_message.dissect,
}

-- Dissect: Payload
tradelogiq_omegaats_tcplevel2_itch_v2_01.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = tradelogiq_omegaats_tcplevel2_itch_v2_01.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Message: The higher-level protocol message carried by a Sequenced Data Packet

tradelogiq_omegaats_tcplevel2_itch_v2_01.sequenced_message = {}

-- Calculate size of: Sequenced Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.sequenced_message.size = function(buffer, offset)
  local index = 0

  index = index + tradelogiq_omegaats_tcplevel2_itch_v2_01.message_type.size

  -- Parse runtime size of: Payload
  local packet_length = buffer(offset + index - 4, 2):uint()
  index = index + packet_length - 2

  return index
end

-- Display: Sequenced Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.sequenced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.sequenced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: 1 Byte Ascii String Enum with 14 values
  index, message_type = tradelogiq_omegaats_tcplevel2_itch_v2_01.message_type.dissect(buffer, index, packet, parent)

  -- Payload: Runtime Type with 14 branches
  index = tradelogiq_omegaats_tcplevel2_itch_v2_01.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Sequenced Message
tradelogiq_omegaats_tcplevel2_itch_v2_01.sequenced_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.sequenced_message, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.sequenced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.sequenced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.sequenced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets carry a higher-level protocol message; zero
-- message bytes indicate no more messages available

tradelogiq_omegaats_tcplevel2_itch_v2_01.sequenced_data_packet = {}

-- Calculate size of: Sequenced Data Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.sequenced_data_packet.size = function(buffer, offset)
  local index = 0

  local packet_length = buffer(offset - 3, 2):uint()

  if packet_length > 1 then
    index = index + tradelogiq_omegaats_tcplevel2_itch_v2_01.sequenced_message.size(buffer, offset + index)

  end

  return index
end

-- Display: Sequenced Data Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.sequenced_data_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = tradelogiq_omegaats_tcplevel2_itch_v2_01.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(tradelogiq_omegaats_tcplevel2_itch_v2_01.accepted_sequence_number.current)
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
          local sequence = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if tradelogiq_omegaats_tcplevel2_itch_v2_01.stream_frame ~= packet.number or tradelogiq_omegaats_tcplevel2_itch_v2_01.stream_occurrence >= #memo then
          tradelogiq_omegaats_tcplevel2_itch_v2_01.stream_frame = packet.number
          tradelogiq_omegaats_tcplevel2_itch_v2_01.stream_occurrence = 0
        end
        tradelogiq_omegaats_tcplevel2_itch_v2_01.stream_occurrence = tradelogiq_omegaats_tcplevel2_itch_v2_01.stream_occurrence + 1
        local value = memo[tradelogiq_omegaats_tcplevel2_itch_v2_01.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime optional field: Sequenced Message
  local sequenced_message = nil

  local sequenced_message_exists = packet_length > 1

  if sequenced_message_exists then
    index, sequenced_message = tradelogiq_omegaats_tcplevel2_itch_v2_01.sequenced_message.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Sequenced Data Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.sequenced_data_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.sequenced_data_packet, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.sequenced_data_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.sequenced_data_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.sequenced_data_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Heartbeat: The server should send a Server Heartbeat Packet anytime more than 1 second
-- passes where no data has been sent to the client

tradelogiq_omegaats_tcplevel2_itch_v2_01.server_heartbeat = {}

-- Display: Server Heartbeat
tradelogiq_omegaats_tcplevel2_itch_v2_01.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
tradelogiq_omegaats_tcplevel2_itch_v2_01.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Login Rejected Packet: The server sends this packet in response to an invalid Login Request
-- Packet from the client and closes the socket connection

tradelogiq_omegaats_tcplevel2_itch_v2_01.login_rejected_packet = {}

-- Size: Login Rejected Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.login_rejected_packet.size =
  tradelogiq_omegaats_tcplevel2_itch_v2_01.reject_reason_code.size

-- Display: Login Rejected Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = tradelogiq_omegaats_tcplevel2_itch_v2_01.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.login_rejected_packet, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The server sends a Login Accepted Packet in response to receiving a valid
-- Login Request from the client

tradelogiq_omegaats_tcplevel2_itch_v2_01.login_accepted_packet = {}

-- Size: Login Accepted Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.login_accepted_packet.size =
  tradelogiq_omegaats_tcplevel2_itch_v2_01.accepted_session.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.accepted_sequence_number.size

-- Display: Login Accepted Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = tradelogiq_omegaats_tcplevel2_itch_v2_01.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = tradelogiq_omegaats_tcplevel2_itch_v2_01.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  tradelogiq_omegaats_tcplevel2_itch_v2_01.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    tradelogiq_omegaats_tcplevel2_itch_v2_01.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.login_accepted_packet, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

tradelogiq_omegaats_tcplevel2_itch_v2_01.server_payload = {}

-- Dispatch: Server Payload
tradelogiq_omegaats_tcplevel2_itch_v2_01.server_payload.dispatch = {
  ["A"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.login_accepted_packet.dissect,
  ["J"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.login_rejected_packet.dissect,
  ["H"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.server_heartbeat.dissect,
  ["S"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.sequenced_data_packet.dissect,
}

-- Dissect: Server Payload
tradelogiq_omegaats_tcplevel2_itch_v2_01.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = tradelogiq_omegaats_tcplevel2_itch_v2_01.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: Tradelogiq SoupTcp Server Packet Header

tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_header = {}

-- Size: Server Packet Header
tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_header.size =
  tradelogiq_omegaats_tcplevel2_itch_v2_01.packet_length.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_type.size

-- Display: Server Packet Header
tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = tradelogiq_omegaats_tcplevel2_itch_v2_01.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 4 values
  index, server_packet_type = tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.server_packet_header, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Soup Tcp Packet: Soup Tcp Packet sent by the server

tradelogiq_omegaats_tcplevel2_itch_v2_01.server_soup_tcp_packet = {}

-- Display: Server Soup Tcp Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.server_soup_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Tcp Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.server_soup_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 4 branches
  index = tradelogiq_omegaats_tcplevel2_itch_v2_01.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Tcp Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.server_soup_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_tcp_packet)
  local index = offset + size_of_server_soup_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.server_soup_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(tradelogiq_omegaats_tcplevel2_itch_v2_01.server_soup_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.experts.undecoded, "Server Soup Tcp Packet does not decode within its "..size_of_server_soup_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_tcp_packet)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.server_soup_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(tradelogiq_omegaats_tcplevel2_itch_v2_01.server_soup_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.experts.undecoded, "Server Soup Tcp Packet does not decode within its "..size_of_server_soup_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Tcp Packet
local server_soup_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_header.size then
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
-- Server Packet: Tradelogiq SoupTcp Packet sent by the server

tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet = {}

-- Verify required size of Tcp packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet.requiredsize = function(buffer)
  return buffer:len() >= tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet_header.size
end

-- Dissect Server Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = tradelogiq_omegaats_tcplevel2_itch_v2_01.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
  end
  tradelogiq_omegaats_tcplevel2_itch_v2_01.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  tradelogiq_omegaats_tcplevel2_itch_v2_01.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_tcp_packet = server_soup_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.experts.packet_length_too_small, "Server Soup Tcp Packet of "..size_of_server_soup_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_tcp_packet):tvb()
      index = tradelogiq_omegaats_tcplevel2_itch_v2_01.server_soup_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_tcp_packet)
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
-- Logout Request: The client may send a Logout Request Packet to request the connection be
-- terminated

tradelogiq_omegaats_tcplevel2_itch_v2_01.logout_request = {}

-- Display: Logout Request
tradelogiq_omegaats_tcplevel2_itch_v2_01.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
tradelogiq_omegaats_tcplevel2_itch_v2_01.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat: The client should send a Client Heartbeat Packet anytime more than 1 second
-- passes where no data has been sent to the server

tradelogiq_omegaats_tcplevel2_itch_v2_01.client_heartbeat = {}

-- Display: Client Heartbeat
tradelogiq_omegaats_tcplevel2_itch_v2_01.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
tradelogiq_omegaats_tcplevel2_itch_v2_01.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

tradelogiq_omegaats_tcplevel2_itch_v2_01.unsequenced_data_packet = {}

-- Calculate size of: Unsequenced Data Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.unsequenced_data_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Unsequenced Message
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Unsequenced Data Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.unsequenced_data_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Unsequenced Message
  local size_of_unsequenced_message = packet_length - 1

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = tradelogiq_omegaats_tcplevel2_itch_v2_01.unsequenced_message.dissect(buffer, index, packet, parent, size_of_unsequenced_message)

  return index
end

-- Dissect: Unsequenced Data Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.unsequenced_data_packet, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.unsequenced_data_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.unsequenced_data_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.unsequenced_data_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Request Packet: The client must send a Login Request Packet immediately upon establishing a
-- new TCP/IP socket connection

tradelogiq_omegaats_tcplevel2_itch_v2_01.login_request_packet = {}

-- Size: Login Request Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.login_request_packet.size =
  tradelogiq_omegaats_tcplevel2_itch_v2_01.username.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.password.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.requested_session.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.requested_sequence_number.size

-- Display: Login Request Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = tradelogiq_omegaats_tcplevel2_itch_v2_01.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = tradelogiq_omegaats_tcplevel2_itch_v2_01.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = tradelogiq_omegaats_tcplevel2_itch_v2_01.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = tradelogiq_omegaats_tcplevel2_itch_v2_01.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.login_request_packet, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

tradelogiq_omegaats_tcplevel2_itch_v2_01.client_payload = {}

-- Dispatch: Client Payload
tradelogiq_omegaats_tcplevel2_itch_v2_01.client_payload.dispatch = {
  ["L"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.login_request_packet.dissect,
  ["U"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.unsequenced_data_packet.dissect,
  ["R"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.client_heartbeat.dissect,
  ["O"] = tradelogiq_omegaats_tcplevel2_itch_v2_01.logout_request.dissect,
}

-- Dissect: Client Payload
tradelogiq_omegaats_tcplevel2_itch_v2_01.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = tradelogiq_omegaats_tcplevel2_itch_v2_01.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: Tradelogiq SoupTcp Client Packet Header

tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_header = {}

-- Size: Client Packet Header
tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_header.size =
  tradelogiq_omegaats_tcplevel2_itch_v2_01.packet_length.size + 
  tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_type.size

-- Display: Client Packet Header
tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = tradelogiq_omegaats_tcplevel2_itch_v2_01.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 4 values
  index, client_packet_type = tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.client_packet_header, buffer(offset, 0))
    local index = tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Soup Tcp Packet: Soup Tcp Packet sent by the client

tradelogiq_omegaats_tcplevel2_itch_v2_01.client_soup_tcp_packet = {}

-- Display: Client Soup Tcp Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.client_soup_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Tcp Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.client_soup_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 4 branches
  index = tradelogiq_omegaats_tcplevel2_itch_v2_01.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Tcp Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.client_soup_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_tcp_packet)
  local index = offset + size_of_client_soup_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.fields.client_soup_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(tradelogiq_omegaats_tcplevel2_itch_v2_01.client_soup_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.experts.undecoded, "Client Soup Tcp Packet does not decode within its "..size_of_client_soup_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_tcp_packet)
    local display = tradelogiq_omegaats_tcplevel2_itch_v2_01.client_soup_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(tradelogiq_omegaats_tcplevel2_itch_v2_01.client_soup_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.experts.undecoded, "Client Soup Tcp Packet does not decode within its "..size_of_client_soup_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Tcp Packet
local client_soup_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_header.size then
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
-- Client Packet: Tradelogiq SoupTcp Packet sent by the client

tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet = {}

-- Verify required size of Tcp packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet.requiredsize = function(buffer)
  return buffer:len() >= tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet_header.size
end

-- Dissect Client Packet
tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_tcp_packet = client_soup_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.experts.packet_length_too_small, "Client Soup Tcp Packet of "..size_of_client_soup_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_tcp_packet):tvb()
      index = tradelogiq_omegaats_tcplevel2_itch_v2_01.client_soup_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_tcp_packet)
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
function omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.init()
  tradelogiq_omegaats_tcplevel2_itch_v2_01.accepted_sequence_number.current = nil
  tradelogiq_omegaats_tcplevel2_itch_v2_01.conversation.current = nil
  tradelogiq_omegaats_tcplevel2_itch_v2_01.conversation.flows = {}
end

-- Connection roles for Tradelogiq OmegaAts TcpLevel2 Itch 2.01: Client is the initiator, Server is the acceptor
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
tradelogiq_omegaats_tcplevel2_itch_v2_01.role = function(packet, buffer)
  if omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.acceptor_port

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
    if buffer ~= nil and not tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet.fingerprint(buffer) and tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.prefs.swap_sides then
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
tradelogiq_omegaats_tcplevel2_itch_v2_01.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Tradelogiq OmegaAts TcpLevel2 Itch 2.01
function omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.name

  local role = tradelogiq_omegaats_tcplevel2_itch_v2_01.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01, buffer(), omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.description, "("..buffer:len().." Bytes)")
    return tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_tradelogiq_omegaats_tcplevel2_itch_v2_01, buffer(), omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.description, "("..buffer:len().." Bytes)")
  return tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet.fingerprint = function(buffer)
  if buffer:len() < 3 then
    return false
  end

  local client_packet_type = buffer(2, 1):string()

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
tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet.fingerprint = function(buffer)
  if buffer:len() < 3 then
    return false
  end

  local server_packet_type = buffer(2, 1):string()

  -- Login Accepted Packet
  if server_packet_type == "A" then
    return true
  end

  -- Login Rejected Packet
  if server_packet_type == "J" then
    return true
  end

  -- Server Heartbeat
  if server_packet_type == "H" then
    return true
  end

  -- Sequenced Data Packet: carries the application messages, which tell this protocol from others sharing the session framing
  if server_packet_type == "S" then
    if buffer:len() < 4 then
      return false
    end

    local message_type = buffer(3, 1):string()

    -- System Event Message
    if message_type == "S" then
      return true
    end

    -- Stock Directory Message
    if message_type == "R" then
      return true
    end

    -- Extended Stock Directory Message
    if message_type == "r" then
      return true
    end

    -- Stock Trading Action Message
    if message_type == "H" then
      return true
    end

    -- Add Order Message
    if message_type == "A" then
      return true
    end

    -- Order Executed Message
    if message_type == "E" then
      return true
    end

    -- Order Executed With Price Message
    if message_type == "C" then
      return true
    end

    -- Order Delete Message
    if message_type == "D" then
      return true
    end

    -- Order Replace Message
    if message_type == "U" then
      return true
    end

    -- Order Cancel Message
    if message_type == "X" then
      return true
    end

    -- Trade Message
    if message_type == "P" then
      return true
    end

    -- Cross Trade Message
    if message_type == "Q" then
      return true
    end

    -- Trade Bust Message
    if message_type == "B" then
      return true
    end

    -- Trade Amend Message
    if message_type == "M" then
      return true
    end

    return false
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Tradelogiq OmegaAts TcpLevel2 Itch 2.01 (Tcp)
local function omi_tradelogiq_omegaats_tcplevel2_itch_v2_01_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not tradelogiq_omegaats_tcplevel2_itch_v2_01.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_tradelogiq_omegaats_tcplevel2_itch_v2_01
  omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Tradelogiq OmegaAts TcpLevel2 Itch 2.01 (Tcp)
local function omi_tradelogiq_omegaats_tcplevel2_itch_v2_01_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not tradelogiq_omegaats_tcplevel2_itch_v2_01.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_tradelogiq_omegaats_tcplevel2_itch_v2_01
  omi_tradelogiq_omegaats_tcplevel2_itch_v2_01.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Tradelogiq OmegaAts TcpLevel2 Itch 2.01 (Tcp): apply the heuristic of the sender's connection role
local function omi_tradelogiq_omegaats_tcplevel2_itch_v2_01_tcp_heuristic(buffer, packet, parent)
  local role = tradelogiq_omegaats_tcplevel2_itch_v2_01.role(packet)
  local initiator = omi_tradelogiq_omegaats_tcplevel2_itch_v2_01_tcp_initiator_heuristic
  local acceptor = omi_tradelogiq_omegaats_tcplevel2_itch_v2_01_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  tradelogiq_omegaats_tcplevel2_itch_v2_01.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  tradelogiq_omegaats_tcplevel2_itch_v2_01.swap(packet)

  return false
end

-- Register Heuristics for Tradelogiq OmegaAts TcpLevel2 Itch 2.01
omi_tradelogiq_omegaats_tcplevel2_itch_v2_01:register_heuristic("tcp", omi_tradelogiq_omegaats_tcplevel2_itch_v2_01_tcp_heuristic)

-- Register Tradelogiq OmegaAts TcpLevel2 Itch 2.01 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_tradelogiq_omegaats_tcplevel2_itch_v2_01)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Tradelogiq Markets Inc.
--   Version: 2.01
--   Date: Tuesday, January 13, 2026
--   Specification: Tradelogiq-Level-2-ITCH-5.0-Specification-v2.01.pdf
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
