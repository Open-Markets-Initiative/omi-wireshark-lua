-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NsmEquities TotalView AsciiItch 3.1.f Protocol
local omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f = Proto("Omi.Nasdaq.NsmEquities.TotalView.AsciiItch.v3.1.f", "Nasdaq NsmEquities TotalView AsciiItch 3.1.f")

-- Protocol table
local nasdaq_nsmequities_totalview_asciiitch_v3_1_f = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NsmEquities TotalView AsciiItch 3.1.f Fields
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.accepted_session = ProtoField.new("Accepted Session", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.attribution = ProtoField.new("Attribution", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.attribution", ftypes.STRING, nil, nil, nil, "NASDAQ market participant identifier associated with the entered order.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.canceled_shares = ProtoField.new("Canceled Shares", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.canceledshares", ftypes.UINT24, nil, nil, nil, "The number of shares being removed from the display size of the order as the result of a cancellation.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.client_packet_type = ProtoField.new("Client Packet Type", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.cross_price = ProtoField.new("Cross Price", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.crossprice", ftypes.DOUBLE, nil, nil, nil, "The price at which the cross occurred. Refer to Data Types for field processing notes.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.cross_shares = ProtoField.new("Cross Shares", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.crossshares", ftypes.UINT32, nil, nil, nil, "The number of shares matched in the NASDAQ Cross.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.cross_type = ProtoField.new("Cross Type", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.crosstype", ftypes.STRING, nil, nil, nil, "The NASDAQ cross session for which the message is being generated.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.current_reference_price = ProtoField.new("Current Reference Price", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.currentreferenceprice", ftypes.DOUBLE, nil, nil, nil, "The price at which the NOII shares are being calculated.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.display = ProtoField.new("Display", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.display", ftypes.STRING, nil, nil, nil, "Indicates the Display code for the order.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.event_code = ProtoField.new("Event Code", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.eventcode", ftypes.STRING, nil, nil, nil, "See System Event Codes.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.executed_shares = ProtoField.new("Executed Shares", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.executedshares", ftypes.UINT24, nil, nil, nil, "The number of shares executed.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.execution_price = ProtoField.new("Execution Price", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.executionprice", ftypes.DOUBLE, nil, nil, nil, "The price at which the order execution occurred. Refer to Data Types for field processing notes.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.far_price = ProtoField.new("Far Price", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.farprice", ftypes.DOUBLE, nil, nil, nil, "A hypothetical auction-clearing price for cross orders only.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.financial_status_indicator = ProtoField.new("Financial Status Indicator", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.financialstatusindicator", ftypes.STRING, nil, nil, nil, "For NASDAQ-listed issues, this field indicates when a firm is not in compliance with NASDAQ continued listing requirements.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.imbalance_direction = ProtoField.new("Imbalance Direction", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.imbalancedirection", ftypes.STRING, nil, nil, nil, "The market side of the order imbalance.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.imbalance_shares = ProtoField.new("Imbalance Shares", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.imbalanceshares", ftypes.UINT32, nil, nil, nil, "The number of shares not paired at the Current Reference Price.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.market_category = ProtoField.new("Market Category", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.marketcategory", ftypes.STRING, nil, nil, nil, "Indicates Listing market or listing market tier for the issue.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.market_maker_mode = ProtoField.new("Market Maker Mode", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.marketmakermode", ftypes.STRING, nil, nil, nil, "Indicates the quoting participant's registration status in relation to SEC Rules 101 and 104 of Regulation M.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.market_participant_state = ProtoField.new("Market Participant State", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.marketparticipantstate", ftypes.STRING, nil, nil, nil, "Indicates the market participant's current registration status in the issue.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.match_number = ProtoField.new("Match Number", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.matchnumber", ftypes.UINT64, nil, nil, nil, "The NASDAQ generated day-unique Match Number of this execution. The match number is also referenced in the Trade Break Message.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.message_count = ProtoField.new("Message Count", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.message_length = ProtoField.new("Message Length", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.message_type = ProtoField.new("Message Type", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.millisecond = ProtoField.new("Millisecond", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.millisecond", ftypes.UINT16, nil, nil, nil, "Number of milliseconds since last second.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.mpid = ProtoField.new("Mpid", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.mpid", ftypes.STRING, nil, nil, nil, "Denotes the market participant identifier for which the position message is being generated.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.near_price = ProtoField.new("Near Price", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.nearprice", ftypes.DOUBLE, nil, nil, nil, "A hypothetical auction-clearing price for cross orders as well as continuous orders.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.new_order_reference_number = ProtoField.new("New Order Reference Number", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.neworderreferencenumber", ftypes.UINT64, nil, nil, nil, "The new reference number for this order. Note that new reference numbers mean new time priority, so this order belongs below other orders at the same price in priority.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.order_reference_number = ProtoField.new("Order Reference Number", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.orderreferencenumber", ftypes.UINT64, nil, nil, nil, "The unique reference number assigned to the new order.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.original_order_reference_number = ProtoField.new("Original Order Reference Number", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.originalorderreferencenumber", ftypes.UINT64, nil, nil, nil, "The original reference number of the order being replaced.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.paired_shares = ProtoField.new("Paired Shares", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.pairedshares", ftypes.UINT32, nil, nil, nil, "The total number of shares that are eligible to be matched at the Current Reference Price.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.password = ProtoField.new("Password", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.price = ProtoField.new("Price", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.price", ftypes.DOUBLE, nil, nil, nil, "The display price of the new order. Refer to Data Types for field processing notes.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.price_variation_indicator = ProtoField.new("Price Variation Indicator", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.pricevariationindicator", ftypes.STRING, nil, nil, nil, "This field indicates the absolute value of the percentage of deviation of the Near Indicative Clearing Price to the nearest Current Reference Price.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.primary_market_maker = ProtoField.new("Primary Market Maker", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.primarymarketmaker", ftypes.STRING, nil, nil, nil, "Indicates if the market participant firm qualifies as a Primary Market Maker in accordance with NASDAQ marketplace rules.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.printable = ProtoField.new("Printable", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.printable", ftypes.STRING, nil, nil, nil, "Indicates if the execution should be reflected on time and sale displays and volume calculations.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.reason = ProtoField.new("Reason", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.reason", ftypes.STRING, nil, nil, nil, "Trading Action reason. For the list of reason codes, please refer to Appendix C.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.requested_session = ProtoField.new("Requested Session", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.reserved_1 = ProtoField.new("Reserved 1", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.reserved1", ftypes.STRING, nil, nil, nil, "Reserved.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.round_lot_size = ProtoField.new("Round Lot Size", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.roundlotsize", ftypes.UINT24, nil, nil, nil, "Indicates the number of shares that represent a round lot for the issue.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.round_lots_only = ProtoField.new("Round Lots Only", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.roundlotsonly", ftypes.STRING, nil, nil, nil, "Indicates if NASDAQ system limits order entry for issue.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.second = ProtoField.new("Second", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.second", ftypes.UINT24, nil, nil, nil, "Number of seconds since midnight.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.server_packet_type = ProtoField.new("Server Packet Type", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.session = ProtoField.new("Session", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.shares = ProtoField.new("Shares", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.shares", ftypes.UINT24, nil, nil, nil, "The total number of shares associated with the order being added to the book.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.side = ProtoField.new("Side", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.side", ftypes.STRING, nil, nil, nil, "The type of order being added.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.soup_lf = ProtoField.new("Soup Lf", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.souplf", ftypes.UINT8, nil, nil, nil, "Terminating line feed character")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.stock = ProtoField.new("Stock", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.stock", ftypes.STRING, nil, nil, nil, "Denotes the security symbol for the issue in NASDAQ Single Book. Refer to Appendix B for NASDAQ Single Book stock symbol convention information.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.text = ProtoField.new("Text", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.text", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.trading_state = ProtoField.new("Trading State", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.tradingstate", ftypes.STRING, nil, nil, nil, "The current trading state for the stock. The 3.1f table gives only the allowable values for this field.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "Raw unsequenced message bytes")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.username = ProtoField.new("Username", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.username", ftypes.STRING, nil, nil, nil, "Session username")

-- Nasdaq NsmEquities TotalView AsciiItch 3.1.f Framing
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.client_frame = ProtoField.new("Client Frame", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.clientframe", ftypes.STRING, nil, nil, nil, "One SoupTcp packet sent by the client, closed by a line feed")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.client_packet = ProtoField.new("Client Packet", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.clientpacket", ftypes.STRING, nil, nil, nil, "SoupTcp Packet")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.client_packet_header = ProtoField.new("Client Packet Header", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.clientpacketheader", ftypes.STRING, nil, nil, nil, "SoupTcp Packet Header sent by the client")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.message = ProtoField.new("Message", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.message_header = ProtoField.new("Message Header", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.packet = ProtoField.new("Packet", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.sequenced_message_header = ProtoField.new("Sequenced Message Header", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.sequencedmessageheader", ftypes.STRING, nil, nil, nil, "Time and type carried ahead of every sequenced Itch message")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.server_frame = ProtoField.new("Server Frame", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.serverframe", ftypes.STRING, nil, nil, nil, "One SoupTcp packet sent by the server, closed by a line feed")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.server_packet = ProtoField.new("Server Packet", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.serverpacket", ftypes.STRING, nil, nil, nil, "SoupTcp Packet")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.server_packet_header = ProtoField.new("Server Packet Header", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.serverpacketheader", ftypes.STRING, nil, nil, nil, "SoupTcp Packet Header sent by the server")

-- Nasdaq NsmEquities TotalView 3.1.f Application Messages
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.add_order_message = ProtoField.new("Add Order Message", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.addordermessage", ftypes.STRING, nil, nil, nil, "An Add Order Message indicates that a new order has been accepted by the NASDAQ system and was added to the displayable book. The message includes a day-unique Order Reference Number used by NASDAQ to track the order. This message will be generated for unattributed orders in the NASDAQ Single Book system. This is the Add Order Anonymous format, which in 3.1f carries a Display field.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.add_order_with_mpid_message = ProtoField.new("Add Order With Mpid Message", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.addorderwithmpidmessage", ftypes.STRING, nil, nil, nil, "This message will be generated for attributed orders and quotations entered into the NASDAQ Single Book system.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.broken_trade_message = ProtoField.new("Broken Trade Message", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.brokentrademessage", ftypes.STRING, nil, nil, nil, "The Broken Trade Message is sent whenever an execution on NASDAQ is broken.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.cross_trade_message = ProtoField.new("Cross Trade Message", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.crosstrademessage", ftypes.STRING, nil, nil, nil, "Cross Trade message indicates that NASDAQ has completed its cross process for a specific security.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.market_participant_position_message = ProtoField.new("Market Participant Position Message", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.marketparticipantpositionmessage", ftypes.STRING, nil, nil, nil, "At the start of each trading day, NASDAQ disseminates a spin of market participant position messages. Throughout the day, NASDAQ will send out this message only if NASDAQ Operations changes the status of a market participant firm in an issue.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.milliseconds_message = ProtoField.new("Milliseconds Message", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.millisecondsmessage", ftypes.STRING, nil, nil, nil, "This message is sent every millisecond for which at least one TotalView-ITCH 3.1f message is being generated.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.net_order_imbalance_indicator_message = ProtoField.new("Net Order Imbalance Indicator Message", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.netorderimbalanceindicatormessage", ftypes.STRING, nil, nil, nil, "NASDAQ disseminates NOII data at 5-second intervals in the minutes leading up to the NASDAQ Opening Cross, NASDAQ Closing Cross and NASDAQ IPO/Halt Cross.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.order_cancel_message = ProtoField.new("Order Cancel Message", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.ordercancelmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order on the book is modified as a result of a partial cancellation.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.order_delete_message = ProtoField.new("Order Delete Message", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.orderdeletemessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order on the book is being cancelled. All remaining shares are no longer accessible so the order should be removed from the book.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.order_display_message = ProtoField.new("Order Display Message", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.orderdisplaymessage", ftypes.STRING, nil, nil, nil, "This message is disseminated to alert the TotalView-ITCH users that a Flash order has been added to the continuous order book for display on all NASDAQ data feeds.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.order_executed_message = ProtoField.new("Order Executed Message", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order on the book is executed in whole or in part.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.order_executed_with_price_message = ProtoField.new("Order Executed With Price Message", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.orderexecutedwithpricemessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order on the book is executed in whole or in part at a price different from the initial display price.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.order_replace_message = ProtoField.new("Order Replace Message", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.orderreplacemessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order on the book has been cancel and replaced. All remaining shares from the original order are no longer accessible, and must be removed. The new order details are provided for the replacement, along with a new order reference number which will be used henceforth. The side, stock, and attribution (if any) remain the same as the original order, so they are not given in this message.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.seconds_message = ProtoField.new("Seconds Message", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.secondsmessage", ftypes.STRING, nil, nil, nil, "This message is sent every second for which at least one TotalView-ITCH 3.1f message is being generated.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.stock_directory_message = ProtoField.new("Stock Directory Message", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.stockdirectorymessage", ftypes.STRING, nil, nil, nil, "At the start of each trading day, NASDAQ disseminates stock directory messages for all active symbols in Single Book.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.stock_trading_action_message = ProtoField.new("Stock Trading Action Message", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.stocktradingactionmessage", ftypes.STRING, nil, nil, nil, "NASDAQ uses this administrative message to indicate the current trading status of a security to the trading community.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.systemeventmessage", ftypes.STRING, nil, nil, nil, "The system event message type is used to signal a market or data feed handler event.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.trade_message = ProtoField.new("Trade Message", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.trademessage", ftypes.STRING, nil, nil, nil, "The Trade Message is designed to provide execution details for normal match events involving non-displayable order types.")

-- Nasdaq NsmEquities TotalView 3.1.f Session Messages
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.debug_packet = ProtoField.new("Debug Packet", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupTcp server sends a Login Accepted Packet in response to receiving a valid Login Request from the client.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupTcp server sends this packet in response to an invalid Login Request Packet from the client.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.login_request_packet = ProtoField.new("Login Request Packet", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupTcp client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server.")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server. These messages are not sequenced and may be lost in the event of a socket failure.")

-- Nasdaq NsmEquities TotalView AsciiItch 3.1.f Generated Fields
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.message_index = ProtoField.new("Message Index", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.messageindex", ftypes.UINT16)
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.messagesequencenumber", ftypes.UINT64)
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.nsmequities.totalview.asciiitch.v3.1.f.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number = ProtoExpert.new("nasdaq.nsmequities.totalview.asciiitch.v3.1.f.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.undecoded = ProtoExpert.new("nasdaq.nsmequities.totalview.asciiitch.v3.1.f.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.trailing_bytes = ProtoExpert.new("nasdaq.nsmequities.totalview.asciiitch.v3.1.f.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Nasdaq NsmEquities TotalView AsciiItch 3.1.f Formatting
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
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.timestamp_format = 3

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

-- Nasdaq NsmEquities TotalView AsciiItch 3.1.f Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.indexes = true
show.sequences = true

-- Register Nasdaq NsmEquities TotalView AsciiItch 3.1.f Show Options
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.show_headers then
    show.headers = omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.show_headers
  end
  if show.session_messages ~= omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.show_session_messages then
    show.session_messages = omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.show_session_messages
  end
  if show.structs ~= omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.show_structs then
    show.structs = omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.show_indexes then
    show.indexes = omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.show_sequences then
    show.sequences = omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.show_sequences
  end
  if nasdaq_nsmequities_totalview_asciiitch_v3_1_f.timestamp_format ~= omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.timestamp_format then
    nasdaq_nsmequities_totalview_asciiitch_v3_1_f.timestamp_format = omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.timestamp_format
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
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.conversation = {}
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.conversation.data = function(packet)
  local key = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.conversation.key(packet)
  local data = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.conversation.flows[key]
  if data == nil then
    data = { second = { last = nil, frames = {} } }
    nasdaq_nsmequities_totalview_asciiitch_v3_1_f.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.conversation.current = nil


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
-- Nasdaq NsmEquities TotalView AsciiItch 3.1.f Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.accepted_session = {}

-- Size: Accepted Session
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.accepted_session.size = 10

-- Display: Accepted Session
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Attribution: NASDAQ market participant identifier associated with the entered order.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.attribution = {}

-- Size: Attribution
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.attribution.size = 4

-- Display: Attribution
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.attribution.display = function(value)
  return "Attribution: "..value
end

-- Dissect: Attribution
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.attribution.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.attribution.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.attribution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.attribution, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Canceled Shares: The number of shares being removed from the display size of the order as the
-- result of a cancellation.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.canceled_shares = {}

-- Size: Canceled Shares
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.canceled_shares.size = 6

-- Display: Canceled Shares
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.canceled_shares.display = function(value)
  return "Canceled Shares: "..value
end

-- Dissect: Canceled Shares
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.canceled_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.canceled_shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.canceled_shares, range, value, "Canceled Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.canceled_shares, range, value, "Canceled Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "Canceled Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.canceled_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.canceled_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_type = {}

-- Size: Client Packet Type
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_type.size = 1

-- Parse: Client Packet Type
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_type.labels = {
  ["+"] = "Client Packet Type: Debug Packet (+)",
  ["L"] = "Client Packet Type: Login Request Packet (L)",
  ["U"] = "Client Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Client Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Client Packet Type: Logout Request Packet (O)",
}

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_type.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_type.labels[value] or "Client Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_type.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Price: The price at which the cross occurred. Refer to Data Types for field processing
-- notes.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_price = {}

-- Size: Cross Price
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_price.size = 10

-- Display: Cross Price
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_price.size):string(), 4)

  if text == nil then
    return "Cross Price: "..tostring(value)
  end

  return "Cross Price: "..text
end

-- Dissect: Cross Price
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.cross_price, range, value, "Cross Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.cross_price, range, value, "Cross Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "Cross Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.cross_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Shares: The number of shares matched in the NASDAQ Cross.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_shares = {}

-- Size: Cross Shares
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_shares.size = 9

-- Display: Cross Shares
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_shares.display = function(value)
  return "Cross Shares: "..value
end

-- Dissect: Cross Shares
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.cross_shares, range, value, "Cross Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.cross_shares, range, value, "Cross Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "Cross Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.cross_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Type: The NASDAQ cross session for which the message is being generated.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_type = {}

-- Size: Cross Type
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_type.size = 1

-- Parse: Cross Type
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_type.parse = TvbRange.string

-- Display: Cross Type
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_type.labels = {
  ["O"] = "Cross Type: Opening Cross (O)",
  ["C"] = "Cross Type: Closing Cross (C)",
  ["H"] = "Cross Type: Ipo And Halted Cross (H)",
  ["I"] = "Cross Type: Cross Network (I)",
}

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_type.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_type.labels[value] or "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_type.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.cross_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Reference Price: The price at which the NOII shares are being calculated.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.current_reference_price = {}

-- Size: Current Reference Price
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.current_reference_price.size = 10

-- Display: Current Reference Price
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.current_reference_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_totalview_asciiitch_v3_1_f.current_reference_price.size):string(), 4)

  if text == nil then
    return "Current Reference Price: "..tostring(value)
  end

  return "Current Reference Price: "..text
end

-- Dissect: Current Reference Price
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.current_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.current_reference_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.current_reference_price, range, value, "Current Reference Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.current_reference_price, range, value, "Current Reference Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "Current Reference Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.current_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.current_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display: Indicates the Display code for the order.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.display = {}

-- Size: Display
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.display.size = 1

-- Parse: Display
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.display.parse = TvbRange.string

-- Display: Display
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.display.labels = {
  ["Y"] = "Display: Displayable (Y)",
  ["S"] = "Display: Flash Order (S)",
}

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.display.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.display.labels[value] or "Display: Unknown("..value..")"
end

-- Dissect: Display
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.display.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.display.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.display.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.display.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.display, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: See System Event Codes.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.event_code = {}

-- Size: Event Code
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.event_code.size = 1

-- Parse: Event Code
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Market Hours (Q)",
  ["M"] = "Event Code: End Of Market Hours (M)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
  ["A"] = "Event Code: Emergency Market Condition Halt (A)",
  ["R"] = "Event Code: Emergency Market Condition Quote Only Period (R)",
  ["B"] = "Event Code: Emergency Market Condition Resumption (B)",
}

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.event_code.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.event_code.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Shares: The number of shares executed.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.executed_shares = {}

-- Size: Executed Shares
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.executed_shares.size = 6

-- Display: Executed Shares
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.executed_shares.display = function(value)
  return "Executed Shares: "..value
end

-- Dissect: Executed Shares
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.executed_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.executed_shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.executed_shares, range, value, "Executed Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.executed_shares, range, value, "Executed Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "Executed Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.executed_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.executed_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Price: The price at which the order execution occurred. Refer to Data Types for field
-- processing notes.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.execution_price = {}

-- Size: Execution Price
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.execution_price.size = 10

-- Display: Execution Price
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.execution_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_totalview_asciiitch_v3_1_f.execution_price.size):string(), 4)

  if text == nil then
    return "Execution Price: "..tostring(value)
  end

  return "Execution Price: "..text
end

-- Dissect: Execution Price
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.execution_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.execution_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.execution_price, range, value, "Execution Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.execution_price, range, value, "Execution Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "Execution Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.execution_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.execution_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Far Price: A hypothetical auction-clearing price for cross orders only.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.far_price = {}

-- Size: Far Price
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.far_price.size = 10

-- Display: Far Price
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.far_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_totalview_asciiitch_v3_1_f.far_price.size):string(), 4)

  if text == nil then
    return "Far Price: "..tostring(value)
  end

  return "Far Price: "..text
end

-- Dissect: Far Price
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.far_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.far_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.far_price, range, value, "Far Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.far_price, range, value, "Far Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "Far Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.far_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.far_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Status Indicator: For NASDAQ-listed issues, this field indicates when a firm is not in
-- compliance with NASDAQ continued listing requirements.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.financial_status_indicator = {}

-- Size: Financial Status Indicator
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.financial_status_indicator.size = 1

-- Parse: Financial Status Indicator
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.financial_status_indicator.parse = TvbRange.string

-- Display: Financial Status Indicator
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.financial_status_indicator.display = function(value)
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
  if value == " " then
    return "Financial Status Indicator: In Compliance (<whitespace>)"
  end

  return "Financial Status Indicator: Unknown("..value..")"
end

-- Dissect: Financial Status Indicator
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.financial_status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.financial_status_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.financial_status_indicator.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.financial_status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.financial_status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Direction: The market side of the order imbalance.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.imbalance_direction = {}

-- Size: Imbalance Direction
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.imbalance_direction.size = 1

-- Parse: Imbalance Direction
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.imbalance_direction.parse = TvbRange.string

-- Display: Imbalance Direction
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.imbalance_direction.labels = {
  ["B"] = "Imbalance Direction: Buy Imbalance (B)",
  ["S"] = "Imbalance Direction: Sell Imbalance (S)",
  ["N"] = "Imbalance Direction: No Imbalance (N)",
  ["O"] = "Imbalance Direction: Insufficient Orders (O)",
}

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.imbalance_direction.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.imbalance_direction.labels[value] or "Imbalance Direction: Unknown("..value..")"
end

-- Dissect: Imbalance Direction
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.imbalance_direction.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.imbalance_direction.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.imbalance_direction.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.imbalance_direction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.imbalance_direction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Shares: The number of shares not paired at the Current Reference Price.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.imbalance_shares = {}

-- Size: Imbalance Shares
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.imbalance_shares.size = 9

-- Display: Imbalance Shares
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.imbalance_shares.display = function(value)
  return "Imbalance Shares: "..value
end

-- Dissect: Imbalance Shares
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.imbalance_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.imbalance_shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.imbalance_shares, range, value, "Imbalance Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.imbalance_shares, range, value, "Imbalance Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "Imbalance Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.imbalance_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.imbalance_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Category: Indicates Listing market or listing market tier for the issue.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_category = {}

-- Size: Market Category
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_category.size = 1

-- Parse: Market Category
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_category.parse = TvbRange.string

-- Display: Market Category
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_category.labels = {
  ["T"] = "Market Category: Cqs (T)",
  ["Q"] = "Market Category: Nasdaq Global Select Market (Q)",
  ["G"] = "Market Category: Nasdaq Global Market (G)",
  ["S"] = "Market Category: Nasdaq Capital Market (S)",
}

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_category.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_category.labels[value] or "Market Category: Unknown("..value..")"
end

-- Dissect: Market Category
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_category.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_category.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_category.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.market_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Maker Mode: Indicates the quoting participant's registration status in relation to SEC
-- Rules 101 and 104 of Regulation M.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_maker_mode = {}

-- Size: Market Maker Mode
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_maker_mode.size = 1

-- Parse: Market Maker Mode
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_maker_mode.parse = TvbRange.string

-- Display: Market Maker Mode
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_maker_mode.labels = {
  ["N"] = "Market Maker Mode: Normal (N)",
  ["P"] = "Market Maker Mode: Passive (P)",
  ["S"] = "Market Maker Mode: Syndicate (S)",
  ["R"] = "Market Maker Mode: Pre Syndicate (R)",
  ["L"] = "Market Maker Mode: Penalty (L)",
}

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_maker_mode.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_maker_mode.labels[value] or "Market Maker Mode: Unknown("..value..")"
end

-- Dissect: Market Maker Mode
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_maker_mode.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_maker_mode.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_maker_mode.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_maker_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.market_maker_mode, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Participant State: Indicates the market participant's current registration status in the
-- issue.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_state = {}

-- Size: Market Participant State
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_state.size = 1

-- Parse: Market Participant State
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_state.parse = TvbRange.string

-- Display: Market Participant State
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_state.labels = {
  ["A"] = "Market Participant State: Active (A)",
  ["E"] = "Market Participant State: Excused (E)",
  ["W"] = "Market Participant State: Withdrawn (W)",
  ["S"] = "Market Participant State: Suspended (S)",
  ["D"] = "Market Participant State: Deleted (D)",
}

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_state.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_state.labels[value] or "Market Participant State: Unknown("..value..")"
end

-- Dissect: Market Participant State
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_state.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_state.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.market_participant_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: The NASDAQ generated day-unique Match Number of this execution. The match number is
-- also referenced in the Trade Break Message.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.match_number = {}

-- Size: Match Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.match_number.size = 12

-- Display: Match Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.match_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.match_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.match_number, range, value, "Match Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.match_number, range, value, "Match Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "Match Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_count = {}

-- Size: Message Count
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_count.size = 2

-- Parse: Message Count
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_count.parse = TvbRange.uint

-- Display: Message Count
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_count.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_length = {}

-- Size: Message Length
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_length.size = 2

-- Parse: Message Length
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_length.parse = TvbRange.uint

-- Display: Message Length
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_length.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_type = {}

-- Size: Message Type
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_type.size = 1

-- Parse: Message Type
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_type.labels = {
  ["T"] = "Message Type: Seconds Message (T)",
  ["M"] = "Message Type: Milliseconds Message (M)",
  ["S"] = "Message Type: System Event Message (S)",
  ["R"] = "Message Type: Stock Directory Message (R)",
  ["H"] = "Message Type: Stock Trading Action Message (H)",
  ["L"] = "Message Type: Market Participant Position Message (L)",
  ["A"] = "Message Type: Add Order Message (A)",
  ["F"] = "Message Type: Add Order With Mpid Message (F)",
  ["E"] = "Message Type: Order Executed Message (E)",
  ["C"] = "Message Type: Order Executed With Price Message (C)",
  ["X"] = "Message Type: Order Cancel Message (X)",
  ["D"] = "Message Type: Order Delete Message (D)",
  ["U"] = "Message Type: Order Replace Message (U)",
  ["V"] = "Message Type: Order Display Message (V)",
  ["P"] = "Message Type: Trade Message (P)",
  ["Q"] = "Message Type: Cross Trade Message (Q)",
  ["B"] = "Message Type: Broken Trade Message (B)",
  ["I"] = "Message Type: Net Order Imbalance Indicator Message (I)",
}

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_type.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_type.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Millisecond: Number of milliseconds since last second.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.millisecond = {}

-- Size: Millisecond
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.millisecond.size = 3

-- Display: Millisecond
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.millisecond.display = function(value)
  return "Millisecond: "..value
end

-- Dissect: Millisecond
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.millisecond.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.millisecond.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.millisecond, range, value, "Millisecond: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.millisecond, range, value, "Millisecond: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "Millisecond is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.millisecond.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.millisecond, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpid: Denotes the market participant identifier for which the position message is being
-- generated.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.mpid = {}

-- Size: Mpid
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.mpid.size = 4

-- Display: Mpid
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.mpid.display = function(value)
  return "Mpid: "..value
end

-- Dissect: Mpid
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.mpid.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.mpid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Near Price: A hypothetical auction-clearing price for cross orders as well as continuous orders.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.near_price = {}

-- Size: Near Price
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.near_price.size = 10

-- Display: Near Price
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.near_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_totalview_asciiitch_v3_1_f.near_price.size):string(), 4)

  if text == nil then
    return "Near Price: "..tostring(value)
  end

  return "Near Price: "..text
end

-- Dissect: Near Price
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.near_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.near_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.near_price, range, value, "Near Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.near_price, range, value, "Near Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "Near Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.near_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.near_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Order Reference Number: The new reference number for this order. Note that new reference
-- numbers mean new time priority, so this order belongs below other orders at the same price in
-- priority.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.new_order_reference_number = {}

-- Size: New Order Reference Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.new_order_reference_number.size = 12

-- Display: New Order Reference Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.new_order_reference_number.display = function(value)
  return "New Order Reference Number: "..value
end

-- Dissect: New Order Reference Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.new_order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.new_order_reference_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.new_order_reference_number, range, value, "New Order Reference Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.new_order_reference_number, range, value, "New Order Reference Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "New Order Reference Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.new_order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.new_order_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Reference Number: The unique reference number assigned to the new order.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number = {}

-- Size: Order Reference Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.size = 12

-- Display: Order Reference Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.display = function(value)
  return "Order Reference Number: "..value
end

-- Dissect: Order Reference Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.order_reference_number, range, value, "Order Reference Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.order_reference_number, range, value, "Order Reference Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "Order Reference Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.order_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Order Reference Number: The original reference number of the order being replaced.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.original_order_reference_number = {}

-- Size: Original Order Reference Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.original_order_reference_number.size = 12

-- Display: Original Order Reference Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.original_order_reference_number.display = function(value)
  return "Original Order Reference Number: "..value
end

-- Dissect: Original Order Reference Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.original_order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.original_order_reference_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.original_order_reference_number, range, value, "Original Order Reference Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.original_order_reference_number, range, value, "Original Order Reference Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "Original Order Reference Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.original_order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.original_order_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Paired Shares: The total number of shares that are eligible to be matched at the Current
-- Reference Price.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.paired_shares = {}

-- Size: Paired Shares
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.paired_shares.size = 9

-- Display: Paired Shares
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.paired_shares.display = function(value)
  return "Paired Shares: "..value
end

-- Dissect: Paired Shares
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.paired_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.paired_shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.paired_shares, range, value, "Paired Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.paired_shares, range, value, "Paired Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "Paired Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.paired_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.paired_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.password = {}

-- Size: Password
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.password.size = 10

-- Display: Password
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.password.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: The display price of the new order. Refer to Data Types for field processing notes.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price = {}

-- Size: Price
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price.size = 10

-- Display: Price
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price.size):string(), 4)

  if text == nil then
    return "Price: "..tostring(value)
  end

  return "Price: "..text
end

-- Dissect: Price
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.price, range, value, "Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.price, range, value, "Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Variation Indicator: This field indicates the absolute value of the percentage of deviation
-- of the Near Indicative Clearing Price to the nearest Current Reference Price.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price_variation_indicator = {}

-- Size: Price Variation Indicator
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price_variation_indicator.size = 1

-- Parse: Price Variation Indicator
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price_variation_indicator.parse = TvbRange.string

-- Display: Price Variation Indicator
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price_variation_indicator.display = function(value)
  if value == "L" then
    return "Price Variation Indicator: Less Than One Percent (L)"
  end
  if value == "1" then
    return "Price Variation Indicator: One To One Point Nine Nine Percent (1)"
  end
  if value == "2" then
    return "Price Variation Indicator: Two To Two Point Nine Nine Percent (2)"
  end
  if value == "3" then
    return "Price Variation Indicator: Three To Three Point Nine Nine Percent (3)"
  end
  if value == "4" then
    return "Price Variation Indicator: Four To Four Point Nine Nine Percent (4)"
  end
  if value == "5" then
    return "Price Variation Indicator: Five To Five Point Nine Nine Percent (5)"
  end
  if value == "6" then
    return "Price Variation Indicator: Six To Six Point Nine Nine Percent (6)"
  end
  if value == "7" then
    return "Price Variation Indicator: Seven To Seven Point Nine Nine Percent (7)"
  end
  if value == "8" then
    return "Price Variation Indicator: Eight To Eight Point Nine Nine Percent (8)"
  end
  if value == "9" then
    return "Price Variation Indicator: Nine To Nine Point Nine Nine Percent (9)"
  end
  if value == "A" then
    return "Price Variation Indicator: Ten To Nineteen Point Nine Nine Percent (A)"
  end
  if value == "B" then
    return "Price Variation Indicator: Twenty To Twenty Nine Point Nine Nine Percent (B)"
  end
  if value == "C" then
    return "Price Variation Indicator: Thirty Percent Or Greater (C)"
  end
  if value == " " then
    return "Price Variation Indicator: Cannot Be Calculated (<whitespace>)"
  end

  return "Price Variation Indicator: Unknown("..value..")"
end

-- Dissect: Price Variation Indicator
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price_variation_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price_variation_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price_variation_indicator.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price_variation_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.price_variation_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Market Maker: Indicates if the market participant firm qualifies as a Primary Market
-- Maker in accordance with NASDAQ marketplace rules.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.primary_market_maker = {}

-- Size: Primary Market Maker
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.primary_market_maker.size = 1

-- Parse: Primary Market Maker
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.primary_market_maker.parse = TvbRange.string

-- Display: Primary Market Maker
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.primary_market_maker.labels = {
  ["Y"] = "Primary Market Maker: Primary (Y)",
  ["N"] = "Primary Market Maker: Non Primary (N)",
}

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.primary_market_maker.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.primary_market_maker.labels[value] or "Primary Market Maker: Unknown("..value..")"
end

-- Dissect: Primary Market Maker
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.primary_market_maker.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.primary_market_maker.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.primary_market_maker.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.primary_market_maker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.primary_market_maker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Printable: Indicates if the execution should be reflected on time and sale displays and volume
-- calculations.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.printable = {}

-- Size: Printable
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.printable.size = 1

-- Parse: Printable
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.printable.parse = TvbRange.string

-- Display: Printable
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.printable.labels = {
  ["N"] = "Printable: Non Printable (N)",
  ["Y"] = "Printable: Printable (Y)",
}

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.printable.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.printable.labels[value] or "Printable: Unknown("..value..")"
end

-- Dissect: Printable
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.printable.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.printable.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.printable.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.printable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.printable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: Trading Action reason. For the list of reason codes, please refer to Appendix C.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reason = {}

-- Size: Reason
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reason.size = 4

-- Display: Reason
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reason.display = function(value)
  if value == "T1" then
    return "Reason: Halt News Pending (T1)"
  end
  if value == "T2" then
    return "Reason: Halt News Disseminated (T2)"
  end
  if value == "T6" then
    return "Reason: Regulatory Halt Extraordinary Market Activity (T6)"
  end
  if value == "T8" then
    return "Reason: Halt Etf (T8)"
  end
  if value == "T12" then
    return "Reason: Trading Halted For Information Requested By Listing Market (T12)"
  end
  if value == "H4" then
    return "Reason: Halt Non Compliance (H4)"
  end
  if value == "H9" then
    return "Reason: Halt Filings Not Current (H9)"
  end
  if value == "H10" then
    return "Reason: Halt Sec Trading Suspension (H10)"
  end
  if value == "H11" then
    return "Reason: Halt Regulatory Concern (H11)"
  end
  if value == "O1" then
    return "Reason: Operations Halt (O1)"
  end
  if value == "IPO1" then
    return "Reason: Ipo Issue Not Yet Trading (IPO1)"
  end
  if value == "M1" then
    return "Reason: Corporate Action (M1)"
  end
  if value == "M2" then
    return "Reason: Quotation Not Available (M2)"
  end
  if value == "T3" then
    return "Reason: News And Resumption Times (T3)"
  end
  if value == "R4" then
    return "Reason: Qualifications Issues Reviewed Resolved (R4)"
  end
  if value == "R9" then
    return "Reason: Filing Requirements Satisfied Resolved (R9)"
  end
  if value == "C3" then
    return "Reason: Issuer News Not Forthcoming (C3)"
  end
  if value == "C4" then
    return "Reason: Qualifications Halt Ended (C4)"
  end
  if value == "C9" then
    return "Reason: Qualifications Halt Concluded (C9)"
  end
  if value == "C11" then
    return "Reason: Trade Halt Concluded By Other Regulatory Authority (C11)"
  end
  if value == "R1" then
    return "Reason: New Issue Available (R1)"
  end
  if value == "R2" then
    return "Reason: Issue Available (R2)"
  end
  if value == "IPOQ" then
    return "Reason: Ipo Security Released For Quotation (IPOQ)"
  end
  if value == "IPOE" then
    return "Reason: Ipo Security Positioning Window Extension (IPOE)"
  end
  if value == "" then
    return "Reason: Reason Not Available (<whitespace>)"
  end

  return "Reason: Unknown("..value..")"
end

-- Dissect: Reason
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reject_reason_code = {}

-- Size: Reject Reason Code
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reject_reason_code.size = 1

-- Parse: Reject Reason Code
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reject_reason_code.display = function(value)
  return "Reject Reason Code: "..value
end

-- Dissect: Reject Reason Code
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reject_reason_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reject_reason_code.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.requested_sequence_number = {}

-- Size: Requested Sequence Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.requested_session = {}

-- Size: Requested Session
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.requested_session.size = 10

-- Display: Requested Session
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reserved_1 = {}

-- Size: Reserved 1
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reserved_1.size = 1

-- Parse: Reserved 1
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reserved_1.parse = TvbRange.string

-- Display: Reserved 1
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reserved_1.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reserved_1.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.reserved_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Indicates the number of shares that represent a round lot for the issue.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.round_lot_size = {}

-- Size: Round Lot Size
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.round_lot_size.size = 6

-- Display: Round Lot Size
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.round_lot_size.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.round_lot_size, range, value, "Round Lot Size: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.round_lot_size, range, value, "Round Lot Size: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "Round Lot Size is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lots Only: Indicates if NASDAQ system limits order entry for issue.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.round_lots_only = {}

-- Size: Round Lots Only
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.round_lots_only.size = 1

-- Parse: Round Lots Only
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.round_lots_only.parse = TvbRange.string

-- Display: Round Lots Only
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.round_lots_only.labels = {
  ["Y"] = "Round Lots Only: Round Lots Only (Y)",
  ["N"] = "Round Lots Only: Odd And Mixed Lots Allowed (N)",
}

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.round_lots_only.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.round_lots_only.labels[value] or "Round Lots Only: Unknown("..value..")"
end

-- Dissect: Round Lots Only
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.round_lots_only.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.round_lots_only.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.round_lots_only.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.round_lots_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.round_lots_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second: Number of seconds since midnight.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.second = {}

-- Size: Second
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.second.size = 5

-- Display: Second
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.second.display = function(value, buffer, offset, packet, parent)
  -- A field wide enough for a 64 bit ftype reads as a UInt64 object, a narrow one as a number
  local count = type(value) == "number" and value or tonumber(tostring(value))

  -- Digits no reader could make a number of
  if count == nil then
    return "Second: "..tostring(value)
  end

  if nasdaq_nsmequities_totalview_asciiitch_v3_1_f.timestamp_format == 0 then
    return "Second: "..value
  end

  local seconds = count

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_nsmequities_totalview_asciiitch_v3_1_f.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_nsmequities_totalview_asciiitch_v3_1_f.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Second: "..os.date("!%Y-%m-%d %H:%M:%S", day + seconds).." America/New York"
      end

      local format = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S" or "%Y-%m-%d %H:%M:%S"
      return "Second: "..os.date(format, settled + seconds)
    end
  end

  -- Time of day mode
  return "Second: "..os.date("!%H:%M:%S", seconds)
end

-- Dissect: Second
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.second.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.second.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.second, range, value, "Second: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.second, range, value, "Second: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "Second is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.second.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.second, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequence_number = {}

-- Size: Sequence Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequence_number.size = 8

-- Parse: Sequence Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequence_number.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_type = {}

-- Size: Server Packet Type
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_type.size = 1

-- Parse: Server Packet Type
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_type.labels = {
  ["+"] = "Server Packet Type: Debug Packet (+)",
  ["A"] = "Server Packet Type: Login Accepted Packet (A)",
  ["J"] = "Server Packet Type: Login Rejected Packet (J)",
  ["S"] = "Server Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Server Packet Type: Server Heartbeat Packet (H)",
}

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_type.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_type.labels[value] or "Server Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_type.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.session = {}

-- Size: Session
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.session.size = 10

-- Display: Session
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.session.size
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

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares: The total number of shares associated with the order being added to the book.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.shares = {}

-- Size: Shares
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.shares.size = 6

-- Display: Shares
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.shares.display = function(value)
  return "Shares: "..value
end

-- Dissect: Shares
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.shares, range, value, "Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.shares, range, value, "Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.not_a_number, "Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: The type of order being added.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.side = {}

-- Size: Side
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.side.size = 1

-- Parse: Side
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.side.parse = TvbRange.string

-- Display: Side
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
}

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.side.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.side.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.side.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Soup Lf: Terminating line feed character

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.soup_lf = {}

-- Size: Soup Lf
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.soup_lf.size = 1

-- Parse: Soup Lf
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.soup_lf.parse = TvbRange.uint

-- Display: Soup Lf
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.soup_lf.display = function(value)
  if value == 10 then
    return "Soup Lf: Line Feed (10)"
  end

  return "Soup Lf: Unknown("..value..")"
end

-- Dissect: Soup Lf
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.soup_lf.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.soup_lf.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.soup_lf.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.soup_lf.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.soup_lf, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock: Denotes the security symbol for the issue in NASDAQ Single Book. Refer to Appendix B for
-- NASDAQ Single Book stock symbol convention information.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock = {}

-- Size: Stock
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.size = 6

-- Display: Stock
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.display = function(value)
  return "Stock: "..value
end

-- Dissect: Stock
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.stock, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text: Free form human readable text

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.text = {}

-- Display: Text
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.text.display = function(value)
  return "Text: "..value
end

-- Dissect runtime sized field: Text
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.text.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Trading State: The current trading state for the stock. The 3.1f table gives only the allowable
-- values for this field.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trading_state = {}

-- Size: Trading State
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trading_state.size = 1

-- Parse: Trading State
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trading_state.parse = TvbRange.string

-- Display: Trading State
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trading_state.labels = {
  ["H"] = "Trading State: Halted (H)",
  ["Q"] = "Trading State: Quotation Only Period (Q)",
  ["T"] = "Trading State: Trading (T)",
}

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trading_state.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trading_state.labels[value] or "Trading State: Unknown("..value..")"
end

-- Dissect: Trading State
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trading_state.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message: Raw unsequenced message bytes

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.unsequenced_message = {}

-- Display: Unsequenced Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect runtime sized field: Unsequenced Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.unsequenced_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.unsequenced_message.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.unsequenced_message, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Username: Session username

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.username = {}

-- Size: Username
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.username.size = 6

-- Display: Username
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.username.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.timestamp = {}

-- Translate: Timestamp
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.timestamp.translate = function(millisecond, stored_second)
  return UInt64.new(stored_second) * 1000 + millisecond
end

-- Display: Timestamp
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.timestamp.display = function(millisecond, stored_second, packet)
  -- Raw display mode
  if nasdaq_nsmequities_totalview_asciiitch_v3_1_f.timestamp_format == 0 then
    return "Timestamp: "..(stored_second * 1000000000 + millisecond)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_second + math.floor(millisecond / 1000000000)
  local fraction = millisecond % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_nsmequities_totalview_asciiitch_v3_1_f.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.timestamp.composite = function(buffer, offset, stored_second, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.millisecond.size
  local range = buffer(offset, length)
  local millisecond = range:string()
  local value = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.timestamp.translate(millisecond, stored_second)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.timestamp.display(millisecond, stored_second, packet)
  parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.timestamp, range, value, display)

  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.second.generated(stored_second, range, packet, parent)

  display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.millisecond.display(millisecond)
  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.millisecond, range, millisecond, display)

  return offset + length, value
end

-- Dissect: Timestamp
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.timestamp.dissect = function(buffer, offset, packet, parent)
  if nasdaq_nsmequities_totalview_asciiitch_v3_1_f.timestamp_format ~= 0 then
    local stored_second = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.second.current

    if stored_second ~= nil then
      return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.timestamp.composite(buffer, offset, stored_second, packet, parent)
    end
  end

  return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.millisecond.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NsmEquities TotalView AsciiItch 3.1.f
-----------------------------------------------------------------------

-- ***********************************************************************
-- Net Order Imbalance Indicator Message: NASDAQ disseminates NOII data at 5-second intervals in the
-- minutes leading up to the NASDAQ Opening Cross, NASDAQ Closing Cross and NASDAQ IPO/Halt Cross.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.net_order_imbalance_indicator_message = {}

-- Size: Net Order Imbalance Indicator Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.net_order_imbalance_indicator_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.paired_shares.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.imbalance_shares.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.imbalance_direction.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.far_price.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.near_price.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.current_reference_price.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_type.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price_variation_indicator.size

-- Display: Net Order Imbalance Indicator Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.net_order_imbalance_indicator_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Net Order Imbalance Indicator Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.net_order_imbalance_indicator_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Paired Shares: Numeric
  index, paired_shares = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.paired_shares.dissect(buffer, index, packet, parent)

  -- Imbalance Shares: Numeric
  index, imbalance_shares = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.imbalance_shares.dissect(buffer, index, packet, parent)

  -- Imbalance Direction: Alpha
  index, imbalance_direction = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.imbalance_direction.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.dissect(buffer, index, packet, parent)

  -- Far Price: Numeric
  index, far_price = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.far_price.dissect(buffer, index, packet, parent)

  -- Near Price: Numeric
  index, near_price = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.near_price.dissect(buffer, index, packet, parent)

  -- Current Reference Price: Numeric
  index, current_reference_price = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.current_reference_price.dissect(buffer, index, packet, parent)

  -- Cross Type: Alpha
  index, cross_type = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_type.dissect(buffer, index, packet, parent)

  -- Price Variation Indicator: Alpha
  index, price_variation_indicator = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price_variation_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Net Order Imbalance Indicator Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.net_order_imbalance_indicator_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.net_order_imbalance_indicator_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.net_order_imbalance_indicator_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.net_order_imbalance_indicator_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.net_order_imbalance_indicator_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Broken Trade Message: The Broken Trade Message is sent whenever an execution on NASDAQ is broken.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.broken_trade_message = {}

-- Size: Broken Trade Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.broken_trade_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.match_number.size

-- Display: Broken Trade Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.broken_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broken Trade Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.broken_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Match Number: Numeric
  index, match_number = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broken Trade Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.broken_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.broken_trade_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.broken_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.broken_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.broken_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cross Trade Message: Cross Trade message indicates that NASDAQ has completed its cross process
-- for a specific security.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_trade_message = {}

-- Size: Cross Trade Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_trade_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_shares.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_price.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.match_number.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_type.size

-- Display: Cross Trade Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cross Trade Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cross Shares: Numeric
  index, cross_shares = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_shares.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.dissect(buffer, index, packet, parent)

  -- Cross Price: Numeric
  index, cross_price = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_price.dissect(buffer, index, packet, parent)

  -- Match Number: Numeric
  index, match_number = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.match_number.dissect(buffer, index, packet, parent)

  -- Cross Type: Alpha
  index, cross_type = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cross Trade Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.cross_trade_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message: The Trade Message is designed to provide execution details for normal match events
-- involving non-displayable order types.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trade_message = {}

-- Size: Trade Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trade_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.side.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.shares.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.match_number.size

-- Display: Trade Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference Number: Numeric
  index, order_reference_number = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.side.dissect(buffer, index, packet, parent)

  -- Shares: Numeric
  index, shares = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.shares.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.dissect(buffer, index, packet, parent)

  -- Price: Numeric
  index, price = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price.dissect(buffer, index, packet, parent)

  -- Match Number: Numeric
  index, match_number = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.trade_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Display Message: This message is disseminated to alert the TotalView-ITCH users that a
-- Flash order has been added to the continuous order book for display on all NASDAQ data feeds.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_display_message = {}

-- Size: Order Display Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_display_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.size

-- Display: Order Display Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_display_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Display Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_display_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference Number: Numeric
  index, order_reference_number = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Display Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_display_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.order_display_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_display_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_display_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_display_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Replace Message: This message is sent whenever an order on the book has been cancel and
-- replaced. All remaining shares from the original order are no longer accessible, and must be
-- removed. The new order details are provided for the replacement, along with a new order reference
-- number which will be used henceforth. The side, stock, and attribution (if any) remain the same
-- as the original order, so they are not given in this message.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_replace_message = {}

-- Size: Order Replace Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_replace_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.original_order_reference_number.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.new_order_reference_number.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.shares.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.display.size

-- Display: Order Replace Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_replace_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replace Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_replace_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Original Order Reference Number: Numeric
  index, original_order_reference_number = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.original_order_reference_number.dissect(buffer, index, packet, parent)

  -- New Order Reference Number: Numeric
  index, new_order_reference_number = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.new_order_reference_number.dissect(buffer, index, packet, parent)

  -- Shares: Numeric
  index, shares = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.shares.dissect(buffer, index, packet, parent)

  -- Price: Numeric
  index, price = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price.dissect(buffer, index, packet, parent)

  -- Display: Alpha
  index, display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.display.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replace Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_replace_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.order_replace_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_replace_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_replace_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_replace_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Delete Message: This message is sent whenever an order on the book is being cancelled. All
-- remaining shares are no longer accessible so the order should be removed from the book.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_delete_message = {}

-- Size: Order Delete Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_delete_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.size

-- Display: Order Delete Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Delete Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference Number: Numeric
  index, order_reference_number = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Delete Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.order_delete_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_delete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancel Message: This message is sent whenever an order on the book is modified as a result
-- of a partial cancellation.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_cancel_message = {}

-- Size: Order Cancel Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_cancel_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.canceled_shares.size

-- Display: Order Cancel Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference Number: Numeric
  index, order_reference_number = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.dissect(buffer, index, packet, parent)

  -- Canceled Shares: Numeric
  index, canceled_shares = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.canceled_shares.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.order_cancel_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed With Price Message: This message is sent whenever an order on the book is executed
-- in whole or in part at a price different from the initial display price.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_executed_with_price_message = {}

-- Size: Order Executed With Price Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_executed_with_price_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.executed_shares.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.match_number.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.printable.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.execution_price.size

-- Display: Order Executed With Price Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_executed_with_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed With Price Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_executed_with_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference Number: Numeric
  index, order_reference_number = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.dissect(buffer, index, packet, parent)

  -- Executed Shares: Numeric
  index, executed_shares = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.executed_shares.dissect(buffer, index, packet, parent)

  -- Match Number: Numeric
  index, match_number = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.match_number.dissect(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.printable.dissect(buffer, index, packet, parent)

  -- Execution Price: Numeric
  index, execution_price = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.execution_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed With Price Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_executed_with_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.order_executed_with_price_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_executed_with_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_executed_with_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_executed_with_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: This message is sent whenever an order on the book is executed in whole
-- or in part.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_executed_message = {}

-- Size: Order Executed Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_executed_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.executed_shares.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.match_number.size

-- Display: Order Executed Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference Number: Numeric
  index, order_reference_number = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.dissect(buffer, index, packet, parent)

  -- Executed Shares: Numeric
  index, executed_shares = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.executed_shares.dissect(buffer, index, packet, parent)

  -- Match Number: Numeric
  index, match_number = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.order_executed_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order With Mpid Message: This message will be generated for attributed orders and quotations
-- entered into the NASDAQ Single Book system.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.add_order_with_mpid_message = {}

-- Size: Add Order With Mpid Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.add_order_with_mpid_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.side.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.shares.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.attribution.size

-- Display: Add Order With Mpid Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.add_order_with_mpid_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order With Mpid Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.add_order_with_mpid_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference Number: Numeric
  index, order_reference_number = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.side.dissect(buffer, index, packet, parent)

  -- Shares: Numeric
  index, shares = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.shares.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.dissect(buffer, index, packet, parent)

  -- Price: Numeric
  index, price = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price.dissect(buffer, index, packet, parent)

  -- Attribution: Alpha
  index, attribution = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.attribution.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order With Mpid Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.add_order_with_mpid_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.add_order_with_mpid_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.add_order_with_mpid_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.add_order_with_mpid_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.add_order_with_mpid_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Message: An Add Order Message indicates that a new order has been accepted by the
-- NASDAQ system and was added to the displayable book. The message includes a day-unique Order
-- Reference Number used by NASDAQ to track the order. This message will be generated for
-- unattributed orders in the NASDAQ Single Book system. This is the Add Order Anonymous format,
-- which in 3.1f carries a Display field.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.add_order_message = {}

-- Size: Add Order Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.add_order_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.side.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.shares.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.display.size

-- Display: Add Order Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference Number: Numeric
  index, order_reference_number = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_reference_number.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.side.dissect(buffer, index, packet, parent)

  -- Shares: Numeric
  index, shares = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.shares.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.dissect(buffer, index, packet, parent)

  -- Price: Numeric
  index, price = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.price.dissect(buffer, index, packet, parent)

  -- Display: Alpha
  index, display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.display.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.add_order_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Participant Position Message: At the start of each trading day, NASDAQ disseminates a spin
-- of market participant position messages. Throughout the day, NASDAQ will send out this message
-- only if NASDAQ Operations changes the status of a market participant firm in an issue.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_position_message = {}

-- Size: Market Participant Position Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_position_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.mpid.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.primary_market_maker.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_maker_mode.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_state.size

-- Display: Market Participant Position Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_position_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Participant Position Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_position_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mpid: Alphabetic
  index, mpid = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.mpid.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.dissect(buffer, index, packet, parent)

  -- Primary Market Maker: Alphanumeric
  index, primary_market_maker = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.primary_market_maker.dissect(buffer, index, packet, parent)

  -- Market Maker Mode: Alphanumeric
  index, market_maker_mode = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_maker_mode.dissect(buffer, index, packet, parent)

  -- Market Participant State: Alphanumeric
  index, market_participant_state = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Participant Position Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_position_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.market_participant_position_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_position_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_position_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_position_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Trading Action Message: NASDAQ uses this administrative message to indicate the current
-- trading status of a security to the trading community.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock_trading_action_message = {}

-- Size: Stock Trading Action Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock_trading_action_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trading_state.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reserved_1.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reason.size

-- Display: Stock Trading Action Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Trading Action Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.dissect(buffer, index, packet, parent)

  -- Trading State: Alpha
  index, trading_state = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trading_state.dissect(buffer, index, packet, parent)

  -- Reserved 1: Alpha
  index, reserved_1 = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reserved_1.dissect(buffer, index, packet, parent)

  -- Reason: Alpha
  index, reason = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Trading Action Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.stock_trading_action_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Directory Message: At the start of each trading day, NASDAQ disseminates stock directory
-- messages for all active symbols in Single Book.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock_directory_message = {}

-- Size: Stock Directory Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock_directory_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_category.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.financial_status_indicator.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.round_lot_size.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.round_lots_only.size

-- Display: Stock Directory Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Directory Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock.dissect(buffer, index, packet, parent)

  -- Market Category: Alpha
  index, market_category = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_category.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Alpha
  index, financial_status_indicator = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Numeric
  index, round_lot_size = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.round_lot_size.dissect(buffer, index, packet, parent)

  -- Round Lots Only: Alpha
  index, round_lots_only = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.round_lots_only.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Directory Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.stock_directory_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The system event message type is used to signal a market or data feed
-- handler event.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.system_event_message = {}

-- Size: System Event Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.system_event_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.event_code.size

-- Display: System Event Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Event Code: Alpha
  index, event_code = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Milliseconds Message: This message is sent every millisecond for which at least one
-- TotalView-ITCH 3.1f message is being generated.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.milliseconds_message = {}

-- Size: Milliseconds Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.milliseconds_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.millisecond.size

-- Display: Milliseconds Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.milliseconds_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Milliseconds Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.milliseconds_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Millisecond: Numeric
  index, millisecond = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Milliseconds Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.milliseconds_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.milliseconds_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.milliseconds_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.milliseconds_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.milliseconds_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Seconds Message: This message is sent every second for which at least one TotalView-ITCH 3.1f
-- message is being generated.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.seconds_message = {}

-- Size: Seconds Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.seconds_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.second.size

-- Display: Seconds Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.seconds_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Seconds Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.seconds_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Second: Numeric
  index, second = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.second.dissect(buffer, index, packet, parent)

  -- Store Second Value
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.second.current = second

  if not packet.visited then
    nasdaq_nsmequities_totalview_asciiitch_v3_1_f.conversation.current.second.last = second
  end

  return index
end

-- Dissect: Seconds Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.seconds_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.seconds_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.seconds_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.seconds_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.seconds_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.payload = {}

-- Dispatch: Payload
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.payload.dispatch = {
  ["T"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.seconds_message.dissect,
  ["M"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.milliseconds_message.dissect,
  ["S"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.system_event_message.dissect,
  ["R"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock_directory_message.dissect,
  ["H"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock_trading_action_message.dissect,
  ["L"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_position_message.dissect,
  ["A"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.add_order_message.dissect,
  ["F"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.add_order_with_mpid_message.dissect,
  ["E"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_executed_message.dissect,
  ["C"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_executed_with_price_message.dissect,
  ["X"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_cancel_message.dissect,
  ["D"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_delete_message.dissect,
  ["U"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_replace_message.dissect,
  ["V"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_display_message.dissect,
  ["P"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trade_message.dissect,
  ["Q"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_trade_message.dissect,
  ["B"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.broken_trade_message.dissect,
  ["I"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.net_order_imbalance_indicator_message.dissect,
}

-- Dissect: Payload
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_header = {}

-- Size: Message Header
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_header.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_length.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_type.size

-- Display: Message Header
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 18 values
  index, message_type = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.message_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message = {}

-- Read runtime size of: Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_nsmequities_totalview_asciiitch_v3_1_f.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.message_sequence_number, UInt64.new(nasdaq_nsmequities_totalview_asciiitch_v3_1_f.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 18 branches
  index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.message, buffer(offset, 0))
    local current = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.end_of_session = {}

-- Display: End Of Session
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.heartbeat = {}

-- Display: Heartbeat
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.messages = {}

-- Dispatch: Messages
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.messages.dispatch = {
  [0] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.heartbeat.dissect,
  [65535] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.end_of_session.dissect,
}

-- Dissect: Messages
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.messages.dispatch[message_count]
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
    offset = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.packet_header = {}

-- Size: Packet Header
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.packet_header.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.session.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequence_number.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_count.size

-- Display: Packet Header
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.packet = {}

-- Verify required size of Udp packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nsmequities_totalview_asciiitch_v3_1_f.packet_header.size
end

-- Dissect Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.conversation.data(packet)
  if not packet.visited then
    data.second.frames[packet.number] = data.second.last
  end
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.second.current = data.second.frames[packet.number]
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end

-- ***********************************************************************
-- Sequenced Message: Branch

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_message = {}

-- Dispatch: Sequenced Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_message.dispatch = {
  ["T"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.seconds_message.dissect,
  ["M"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.milliseconds_message.dissect,
  ["S"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.system_event_message.dissect,
  ["R"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock_directory_message.dissect,
  ["H"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.stock_trading_action_message.dissect,
  ["L"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.market_participant_position_message.dissect,
  ["A"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.add_order_message.dissect,
  ["F"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.add_order_with_mpid_message.dissect,
  ["E"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_executed_message.dissect,
  ["C"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_executed_with_price_message.dissect,
  ["X"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_cancel_message.dissect,
  ["D"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_delete_message.dissect,
  ["U"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_replace_message.dissect,
  ["V"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.order_display_message.dissect,
  ["P"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.trade_message.dissect,
  ["Q"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.cross_trade_message.dissect,
  ["B"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.broken_trade_message.dissect,
  ["I"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.net_order_imbalance_indicator_message.dissect,
}

-- Dissect: Sequenced Message
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_message.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_message.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Message Header: Time and type carried ahead of every sequenced Itch message

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_message_header = {}

-- Size: Sequenced Message Header
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_message_header.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_type.size

-- Display: Sequenced Message Header
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Message Header
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: 1 Byte Ascii String Enum with 18 values
  index, message_type = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequenced Message Header
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.sequenced_message_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_data_packet = {}

-- Calculate size of: Sequenced Data Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_data_packet.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_message_header.size

  -- Calculate runtime size of Sequenced Message field
  local sequenced_message_offset = offset + index
  local sequenced_message_type = buffer(sequenced_message_offset - 1, 1):string()
  index = index + nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_message.size(buffer, sequenced_message_offset, sequenced_message_type)

  return index
end

-- Display: Sequenced Data Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_data_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequenced Message Header: Struct of 1 fields
  index, sequenced_message_header = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Sequenced Message: Runtime Type with 18 branches
  index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_message.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Sequenced Data Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_data_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.sequenced_data_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_data_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_data_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_data_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupTcp server sends this packet in response to an invalid Login
-- Request Packet from the client.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_rejected_packet = {}

-- Size: Login Rejected Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_rejected_packet.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reject_reason_code.size

-- Display: Login Rejected Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String
  index, reject_reason_code = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.login_rejected_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupTcp server sends a Login Accepted Packet in response to receiving
-- a valid Login Request from the client.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_accepted_packet = {}

-- Size: Login Accepted Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_accepted_packet.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.accepted_session.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.accepted_sequence_number.size

-- Display: Login Accepted Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.accepted_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Accepted Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.login_accepted_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.debug_packet = {}

-- Calculate size of: Debug Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Remaining size of: Text
  index = index + ((buffer:len() - (offset + index)) - 1)

  return index
end

-- Display: Debug Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Runtime Size Of: Text
  local size_of_text = buffer:len() - index - 1

  -- Text: 0 Byte Ascii String
  index, text = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.text.dissect(buffer, index, packet, parent, size_of_text)

  return index
end

-- Dissect: Debug Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.debug_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_payload = {}

-- Dispatch: Server Payload
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_payload.dispatch = {
  ["+"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.debug_packet.dissect,
  ["A"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_accepted_packet.dissect,
  ["J"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_rejected_packet.dissect,
  ["S"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.sequenced_data_packet.dissect,
}

-- Dissect: Server Payload
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: SoupTcp Packet Header sent by the server

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_header = {}

-- Size: Server Packet Header
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_header.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_type.size

-- Display: Server Packet Header
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Server Packet Type: 1 Byte Ascii String Enum with 5 values
  index, server_packet_type = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.server_packet_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Frame: One SoupTcp packet sent by the server, closed by a line feed

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_frame = {}

-- Display: Server Frame
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Frame
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_frame.fields = function(buffer, offset, packet, parent, size_of_server_frame)
  local index = offset

  -- Server Packet Header: Struct of 1 fields
  index, server_packet_header = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 4 branches
  index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  -- Soup Lf: 1 Byte Unsigned Fixed Width Integer Static
  index, soup_lf = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.soup_lf.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Frame
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_frame.dissect = function(buffer, offset, packet, parent, size_of_server_frame)
  local index = offset + size_of_server_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.server_frame, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_frame.fields, bounded, offset, packet, parent, size_of_server_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.undecoded, "Server Frame does not decode within its "..size_of_server_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Frame reads "..(failure - offset).." of its "..size_of_server_frame.." bytes")
    end
    tree.set_len(parent, size_of_server_frame)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_frame.fields, bounded, offset, packet, parent, size_of_server_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.undecoded, "Server Frame does not decode within its "..size_of_server_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Frame reads "..(failure - offset).." of its "..size_of_server_frame.." bytes")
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
-- Server Packet: SoupTcp Packet

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet = {}

-- Verify required size of Tcp packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet_header.size
end

-- Dissect Server Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.conversation.data(packet)
  if not packet.visited then
    data.second.frames[packet.number] = data.second.last
  end
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.second.current = data.second.frames[packet.number]
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.conversation.current = data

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
      index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_frame.dissect(frame, index, packet, parent, size_of_server_frame)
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
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server. These messages are not sequenced and
-- may be lost in the event of a socket failure.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.unsequenced_data_packet = {}

-- Calculate size of: Unsequenced Data Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.unsequenced_data_packet.size = function(buffer, offset)
  local index = 0

  -- Remaining size of: Unsequenced Message
  index = index + ((buffer:len() - (offset + index)) - 1)

  return index
end

-- Display: Unsequenced Data Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.unsequenced_data_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Runtime Size Of: Unsequenced Message
  local size_of_unsequenced_message = buffer:len() - index - 1

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.unsequenced_message.dissect(buffer, index, packet, parent, size_of_unsequenced_message)

  return index
end

-- Dissect: Unsequenced Data Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.unsequenced_data_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.unsequenced_data_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.unsequenced_data_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.unsequenced_data_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupTcp client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server.

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_request_packet = {}

-- Size: Login Request Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_request_packet.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.username.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.password.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.requested_session.size + 
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.requested_sequence_number.size

-- Display: Login Request Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.login_request_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_payload = {}

-- Dispatch: Client Payload
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_payload.dispatch = {
  ["+"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.debug_packet.dissect,
  ["L"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.login_request_packet.dissect,
  ["U"] = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.unsequenced_data_packet.dissect,
}

-- Dissect: Client Payload
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: SoupTcp Packet Header sent by the client

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_header = {}

-- Size: Client Packet Header
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_header.size =
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_type.size

-- Display: Client Packet Header
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.client_packet_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Frame: One SoupTcp packet sent by the client, closed by a line feed

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_frame = {}

-- Display: Client Frame
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Frame
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_frame.fields = function(buffer, offset, packet, parent, size_of_client_frame)
  local index = offset

  -- Client Packet Header: Struct of 1 fields
  index, client_packet_header = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 3 branches
  index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  -- Soup Lf: 1 Byte Unsigned Fixed Width Integer Static
  index, soup_lf = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.soup_lf.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Frame
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_frame.dissect = function(buffer, offset, packet, parent, size_of_client_frame)
  local index = offset + size_of_client_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.fields.client_frame, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_frame.fields, bounded, offset, packet, parent, size_of_client_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.undecoded, "Client Frame does not decode within its "..size_of_client_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Frame reads "..(failure - offset).." of its "..size_of_client_frame.." bytes")
    end
    tree.set_len(parent, size_of_client_frame)
    local display = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_frame.fields, bounded, offset, packet, parent, size_of_client_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.undecoded, "Client Frame does not decode within its "..size_of_client_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Frame reads "..(failure - offset).." of its "..size_of_client_frame.." bytes")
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
-- Client Packet: SoupTcp Packet

nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet = {}

-- Verify required size of Tcp packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet_header.size
end

-- Dissect Client Packet
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet.dissect = function(buffer, packet, parent)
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
      index = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_frame.dissect(frame, index, packet, parent, size_of_client_frame)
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
function omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.init()
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.second.current = nil
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.conversation.current = nil
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.conversation.flows = {}
end

-- Connection roles for Nasdaq NsmEquities TotalView AsciiItch 3.1.f: Client is the initiator, Server is the acceptor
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
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.role = function(packet, buffer)
  if omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.acceptor_port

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

  if omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.prefs.swap_sides then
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
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nasdaq NsmEquities TotalView AsciiItch 3.1.f
function omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.name

  if packet.port_type == 2 then
    local role = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.role(packet, buffer)

    if role == "initiator" then
      -- Dissect protocol
      local protocol = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f, buffer(), omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.description, "("..buffer:len().." Bytes)")
      return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet.dissect(buffer, packet, protocol)
    end

    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f, buffer(), omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.description, "("..buffer:len().." Bytes)")
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet.dissect(buffer, packet, protocol)
  end

  if packet.port_type == 3 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f, buffer(), omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.description, "("..buffer:len().." Bytes)")
    return nasdaq_nsmequities_totalview_asciiitch_v3_1_f.packet.dissect(buffer, packet, protocol)
  end
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet.fingerprint = function(buffer)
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

  -- Unsequenced Data Packet
  if client_packet_type == "U" then
    return true
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet.fingerprint = function(buffer)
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
    if buffer:len() < 2 then
      return false
    end

    local message_type = buffer(1, 1):string()

    -- Seconds Message
    if message_type == "T" then
      return true
    end

    -- Milliseconds Message
    if message_type == "M" then
      return true
    end

    -- System Event Message
    if message_type == "S" then
      return true
    end

    -- Stock Directory Message
    if message_type == "R" then
      return true
    end

    -- Stock Trading Action Message
    if message_type == "H" then
      return true
    end

    -- Market Participant Position Message
    if message_type == "L" then
      return true
    end

    -- Add Order Message
    if message_type == "A" then
      return true
    end

    -- Add Order With Mpid Message
    if message_type == "F" then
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

    -- Order Cancel Message
    if message_type == "X" then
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

    -- Order Display Message
    if message_type == "V" then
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

    -- Broken Trade Message
    if message_type == "B" then
      return true
    end

    -- Net Order Imbalance Indicator Message
    if message_type == "I" then
      return true
    end

    return false
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NsmEquities TotalView AsciiItch 3.1.f (Tcp)
local function omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nasdaq_nsmequities_totalview_asciiitch_v3_1_f.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f
  omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NsmEquities TotalView AsciiItch 3.1.f (Tcp)
local function omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nasdaq_nsmequities_totalview_asciiitch_v3_1_f.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f
  omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NsmEquities TotalView AsciiItch 3.1.f (Udp)
local function omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nsmequities_totalview_asciiitch_v3_1_f.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f
  omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NsmEquities TotalView AsciiItch 3.1.f (Tcp): apply the heuristic of the sender's connection role
local function omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f_tcp_heuristic(buffer, packet, parent)
  local role = nasdaq_nsmequities_totalview_asciiitch_v3_1_f.role(packet)
  local initiator = omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f_tcp_initiator_heuristic
  local acceptor = omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nasdaq_nsmequities_totalview_asciiitch_v3_1_f.swap(packet)

  return false
end

-- Register Heuristics for Nasdaq NsmEquities TotalView AsciiItch 3.1.f
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f:register_heuristic("tcp", omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f_tcp_heuristic)
omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f:register_heuristic("udp", omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f_udp_heuristic)

-- Register Nasdaq NsmEquities TotalView AsciiItch 3.1.f for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f)

-- Register Nasdaq NsmEquities TotalView AsciiItch 3.1.f for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_nsmequities_totalview_asciiitch_v3_1_f)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 3.1.f
--   Date: Wednesday, July 8, 2009
--   Specification: Nasdaq TotalView ITCH.pdf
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
