-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe CxeEquities TcpDepthOfBook AsciiPitch 4.16 Protocol
local omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16 = Proto("Omi.Cboe.CxeEquities.TcpDepthOfBook.AsciiPitch.v4.16", "Cboe CxeEquities TcpDepthOfBook AsciiPitch 4.16")

-- Protocol table
local cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe CxeEquities TcpDepthOfBook AsciiPitch 4.16 Fields
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.auction_type = ProtoField.new("Auction Type", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.auctiontype", ftypes.STRING, nil, nil, nil, "\"O\" = Opening Auction \"C\" = Closing Auction \"H\" = Halt Auction \"V\" = Volatility Auction \"P\" = Periodic Auction")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.cancelled_shares_long = ProtoField.new("Cancelled Shares Long", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.cancelledshareslong", ftypes.UINT64, nil, nil, nil, "Number of shares cancelled.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.cancelled_shares_short = ProtoField.new("Cancelled Shares Short", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.cancelledsharesshort", ftypes.UINT24, nil, nil, nil, "Number of shares cancelled.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.cboe_trade_timing_indicator = ProtoField.new("Cboe Trade Timing Indicator", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.cboetradetimingindicator", ftypes.STRING, nil, nil, nil, "'1' The trade was reported to Cboe 'late', '2' The trade was reported to Cboe out of the Main Session, '3' The trade was reported to Cboe late and out of the Main Session, '-' otherwise.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.currency = ProtoField.new("Currency", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.currency", ftypes.STRING, nil, nil, nil, "Traded currency.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.debug_packet = ProtoField.new("Debug Packet", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.display = ProtoField.new("Display", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.display", ftypes.STRING, nil, nil, nil, "Always \"Y\". Maintained for compatibility reasons.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.executed_shares_long = ProtoField.new("Executed Shares Long", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.executedshareslong", ftypes.UINT64, nil, nil, nil, "Number of shares executed.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.executed_shares_short = ProtoField.new("Executed Shares Short", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.executedsharesshort", ftypes.UINT24, nil, nil, nil, "Number of shares executed.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.execution_flags = ProtoField.new("Execution Flags", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.executionflags", ftypes.STRING, nil, nil, nil, "Type flags based on MMT v3.04 standard")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.execution_id = ProtoField.new("Execution Id", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.executionid", ftypes.STRING, nil, nil, nil, "Cboe generated day-unique execution identifier of this execution. Execution ID is also reference in the Trade Break Message.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.execution_venue = ProtoField.new("Execution Venue", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.executionvenue", ftypes.STRING, nil, nil, nil, "The venue on which the trade executed, when applicable. This will contain the MIC representing the venue on which the trade occurred, where applicable. e.g. for Cboe NT trades, this shall be the segment MIC BATF for BXE off-book trades, CHIO for CXE off-book trades and BARO for REGM off-book trades. This will contain SINT if the trade occurred on a Systematic Internaliser or XOFF if OTC. Cboe LIS trades have the value LISX.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.extended_trade_flags = ProtoField.new("Extended Trade Flags", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.extendedtradeflags", ftypes.STRING, nil, nil, nil, "Type flags based on the MMT v3.04 standard.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.includes_primary = ProtoField.new("Includes Primary", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.includesprimary", ftypes.STRING, nil, nil, nil, "Indicates whether the Cboe EBBO used to collar this update includes the Primary Market quotes: \"P\" = Includes Primary \"N\" = Excludes Primary \"-\" = Not specified")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.indicative_price = ProtoField.new("Indicative Price", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.indicativeprice", ftypes.DOUBLE, nil, nil, nil, "Price at which the auction would match if executed at the time of the message")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.indicative_shares = ProtoField.new("Indicative Shares", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.indicativeshares", ftypes.UINT64, nil, nil, nil, "Number of shares at the Indicative Price")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The Soup 2.0 server sends a Login Accepted Packet in response to receiving a valid Login Request from the client.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The Soup 2.0 server sends this packet in response to an invalid Login Request Packet from the client.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.login_request_packet = ProtoField.new("Login Request Packet", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The Soup 2.0 client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.order_id = ProtoField.new("Order Id", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.orderid", ftypes.STRING, nil, nil, nil, "Day-specific identifier assigned to this order.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.outside_tolerance = ProtoField.new("Outside Tolerance", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.outsidetolerance", ftypes.STRING, nil, nil, nil, "Indicates whether the price on this update is outside the Cboe EBBO collar: \"O\" = Outside tolerance \"I\" = Inside tolerance \"-\" = Not specified")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.packet_type = ProtoField.new("Packet Type", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.packettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.participant_id = ProtoField.new("Participant Id", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.participantid", ftypes.STRING, nil, nil, nil, "Attributes this quote to a particular participant.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.password = ProtoField.new("Password", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.price_determination = ProtoField.new("Price Determination", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.pricedetermination", ftypes.STRING, nil, nil, nil, "\"0\" = Normal \"1\" = Manual (Price override by Market Supervision)")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.price_long = ProtoField.new("Price Long", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.pricelong", ftypes.DOUBLE, nil, nil, nil, "Order price (long format).")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.price_short = ProtoField.new("Price Short", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.priceshort", ftypes.DOUBLE, nil, nil, nil, "Order price.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.quantity = ProtoField.new("Quantity", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.quantity", ftypes.UINT64, nil, nil, nil, "Number of shares applicable to this quote.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.reference_price = ProtoField.new("Reference Price", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.referenceprice", ftypes.DOUBLE, nil, nil, nil, "Reference price used in tie-breaker situations")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.requestedsequencenumber", ftypes.STRING, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.requested_session = ProtoField.new("Requested Session", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.reserved = ProtoField.new("Reserved", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.reserved", ftypes.STRING)
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.sequence_number = ProtoField.new("Sequence Number", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.sequencenumber", ftypes.STRING, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Single ASCII character identifying the sequenced message type")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.session = ProtoField.new("Session", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.session", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.shares_extended = ProtoField.new("Shares Extended", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.sharesextended", ftypes.UINT64, nil, nil, nil, "Number of shares executed.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.shares_long = ProtoField.new("Shares Long", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.shareslong", ftypes.UINT64, nil, nil, nil, "Number of shares being added to the book (may be less than the number of shares entered).")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.shares_short = ProtoField.new("Shares Short", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.sharesshort", ftypes.UINT24, nil, nil, nil, "Number of shares being added to the book (may be less than the number of shares entered).")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.side_indicator = ProtoField.new("Side Indicator", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.sideindicator", ftypes.STRING, nil, nil, nil, "B = Buy S = Sell")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.soup_lf = ProtoField.new("Soup Lf", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.souplf", ftypes.UINT8, nil, nil, nil, "Terminating line feed character")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.statistic_type = ProtoField.new("Statistic Type", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.statistictype", ftypes.STRING, nil, nil, nil, "\"C\" = Closing Price \"H\" = High Price \"L\" = Low Price \"O\" = Opening Price \"P\" = Previous Closing Price")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.status = ProtoField.new("Status", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.status", ftypes.STRING, nil, nil, nil, "\"T\" = Trading \"R\" = Off-Book Reporting \"C\" = Closed \"S\" = Suspended \"N\" = No Reference Price \"V\" = Volatility Interruption \"O\" = Opening Auction \"E\" = Closing Auction \"H\" = Halt \"M\" = Market Order Imbalance \"P\" = Price Monitoring Extension")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.symbol_extended = ProtoField.new("Symbol Extended", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.symbolextended", ftypes.STRING, nil, nil, nil, "Symbol in ISIN")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.symbol_long = ProtoField.new("Symbol Long", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.symbollong", ftypes.STRING, nil, nil, nil, "Symbol, right padded with spaces.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.symbol_short = ProtoField.new("Symbol Short", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.symbolshort", ftypes.STRING, nil, nil, nil, "Symbol, right padded with spaces.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.text = ProtoField.new("Text", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.text", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.timestamp = ProtoField.new("Timestamp", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.timestamp", ftypes.STRING, nil, nil, nil, "Milliseconds past midnight London time, ASCII numeric, left-padded")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.trade_date = ProtoField.new("Trade Date", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.tradedate", ftypes.STRING, nil, nil, nil, "Date on which the trade occurred, in the form YYYYMMDD.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.trade_flags = ProtoField.new("Trade Flags", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.tradeflags", ftypes.STRING, nil, nil, nil, "Type flags based on MMT v3.04 standard")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.trade_id = ProtoField.new("Trade Id", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.tradeid", ftypes.STRING, nil, nil, nil, "Cboe generated identifier of this trade. This identifier is guaranteed to be unique for at least 7 calendar days.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.trade_time = ProtoField.new("Trade Time", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.tradetime", ftypes.UINT32, nil, nil, nil, "Time at which the trade occurred, encoded as the number of milliseconds since midnight, on the day represented by Trade date, London time.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.type = ProtoField.new("Type", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.type", ftypes.STRING, nil, nil, nil, "Attributed order type indicator. Currently defined values: S - 'SI' Quote")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server. These messages are not sequenced and may be lost in the event of a socket failure.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "Raw unsequenced message bytes")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.username = ProtoField.new("Username", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.username", ftypes.STRING, nil, nil, nil, "Session username")

-- Cboe CxeEquities TcpDepthOfBook AsciiPitch 4.16 Framing
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.frame = ProtoField.new("Frame", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.frame", ftypes.STRING, nil, nil, nil, "Soup 2.0 Lf terminated record")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.packet = ProtoField.new("Packet", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.packet", ftypes.STRING, nil, nil, nil, "Soup 2.0 Packet")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.sequenced_message_header = ProtoField.new("Sequenced Message Header", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.sequencedmessageheader", ftypes.STRING, nil, nil, nil, "Cboe Europe ASCII Soup sequenced message header")

-- Cboe CxeEquities TcpDepthOfBook 4.16 Application Messages
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.add_order_expanded = ProtoField.new("Add Order Expanded", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.addorderexpanded", ftypes.STRING, nil, nil, nil, "The Expanded Add Order is used on the Cboe Europe TRF platform to provide visibility of Systematic Internalizer quotes. (SI Quotes are not executable via the TRF platform.)")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.add_order_message = ProtoField.new("Add Order Message", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.addordermessage", ftypes.STRING, nil, nil, nil, "An add order message represents a newly accepted visible order on the Cboe book. It includes a day-specific Order ID assigned by Cboe to the order.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.add_order_message_long_form = ProtoField.new("Add Order Message Long Form", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.addordermessagelongform", ftypes.STRING, nil, nil, nil, "Only used on the Cboe European platform. As Add Order Message above, but with longer fields for Shares, Price and Symbol.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.auction_summary_message = ProtoField.new("Auction Summary Message", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.auctionsummarymessage", ftypes.STRING, nil, nil, nil, "Auction Summary messages are used to disseminate the results of an auction in a Cboe auction eligible security.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.auction_update_message = ProtoField.new("Auction Update Message", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.auctionupdatemessage", ftypes.STRING, nil, nil, nil, "Auction Update messages are used to disseminate indicative price and size information during auctions for Cboe auction eligible securities. For Opening and Closing auctions, Auction Update messages are published periodically during the call and extension phases of the auction process.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.order_cancel_message = ProtoField.new("Order Cancel Message", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.ordercancelmessage", ftypes.STRING, nil, nil, nil, "Order Cancel Messages are sent when a visible order on the Cboe book is cancelled in whole or in part.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.order_cancel_message_long_form = ProtoField.new("Order Cancel Message Long Form", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.ordercancelmessagelongform", ftypes.STRING, nil, nil, nil, "Only used on the Cboe European platform. As Order Cancel Message above, but with a longer field for Cancelled Shares.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.order_executed_message = ProtoField.new("Order Executed Message", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.orderexecutedmessage", ftypes.STRING)
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.order_executed_message_long_form = ProtoField.new("Order Executed Message Long Form", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.orderexecutedmessagelongform", ftypes.STRING, nil, nil, nil, "Only used on the Cboe European platform. As Order Executed Message above, but with a longer field for Executed Shares.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.statistics_message = ProtoField.new("Statistics Message", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.statisticsmessage", ftypes.STRING, nil, nil, nil, "Only used on the Cboe European platform. The Statistics Message is used to disseminate the statistics prices: opening, closing, high, low.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.symbol_clear_message = ProtoField.new("Symbol Clear Message", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.symbolclearmessage", ftypes.STRING, nil, nil, nil, "The Symbol Clear message instructs feed recipients to clear all orders for the Cboe book in the specified symbol. This message will be sent at startup each day.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.trade_message = ProtoField.new("Trade Message", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.trademessage", ftypes.STRING)
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.trade_message_extended_form = ProtoField.new("Trade Message Extended Form", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.trademessageextendedform", ftypes.STRING, nil, nil, nil, "Only used on the Cboe European platform. This provides extended details of trades reported to or executed by Cboe.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.trade_message_long_form = ProtoField.new("Trade Message Long Form", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.trademessagelongform", ftypes.STRING, nil, nil, nil, "Only used on the Cboe European platform. As Trade Message above, but with longer fields for Shares and Price.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.trade_message_unknown_symbol = ProtoField.new("Trade Message Unknown Symbol", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.trademessageunknownsymbol", ftypes.STRING, nil, nil, nil, "Only used on the Cboe European Trade Reporting Facility. This provides details of trades reported to Cboe, but traded on a symbol not currently known to Cboe.")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.trading_status_message = ProtoField.new("Trading Status Message", "cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "The Trading Status Message is used to indicate the current trading status of a security. A Trading Status Message will be sent whenever a security's trading status changes.")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.not_a_number = ProtoExpert.new("cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.undecoded = ProtoExpert.new("cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.trailing_bytes = ProtoExpert.new("cboe.cxeequities.tcpdepthofbook.asciipitch.v4.16.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Cboe CxeEquities TcpDepthOfBook AsciiPitch 4.16 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 },
  { 5, "DateTime Europe/London", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe CxeEquities TcpDepthOfBook AsciiPitch 4.16 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true

-- Register Cboe CxeEquities TcpDepthOfBook AsciiPitch 4.16 Show Options
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")

omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.prefs.show_application_messages then
    show.application_messages = omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.prefs.show_headers then
    show.headers = omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.prefs.show_headers
  end
  if show.structs ~= omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.prefs.show_structs then
    show.structs = omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.prefs.show_structs
  end
  if cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.timestamp_format ~= omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.prefs.timestamp_format then
    cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.timestamp_format = omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.prefs.timestamp_format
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
-- Cboe CxeEquities TcpDepthOfBook AsciiPitch 4.16 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction Type: "O" = Opening Auction "C" = Closing Auction "H" = Halt Auction "V" = Volatility
-- Auction "P" = Periodic Auction

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_type = {}

-- Size: Auction Type
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_type.size = 1

-- Parse: Auction Type
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_type.parse = TvbRange.string

-- Display: Auction Type
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_type.display = function(value)
  return "Auction Type: "..value
end

-- Dissect: Auction Type
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_type.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_type.parse(range)
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancelled Shares Long: Number of shares cancelled.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cancelled_shares_long = {}

-- Size: Cancelled Shares Long
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cancelled_shares_long.size = 10

-- Display: Cancelled Shares Long
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cancelled_shares_long.display = function(value)
  return "Cancelled Shares Long: "..value
end

-- Dissect: Cancelled Shares Long
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cancelled_shares_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cancelled_shares_long.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.cancelled_shares_long, range, value, "Cancelled Shares Long: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.cancelled_shares_long, range, value, "Cancelled Shares Long: Not Applicable")
    item:add_proto_expert_info(omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.not_a_number, "Cancelled Shares Long is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cancelled_shares_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.cancelled_shares_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancelled Shares Short: Number of shares cancelled.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cancelled_shares_short = {}

-- Size: Cancelled Shares Short
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cancelled_shares_short.size = 6

-- Display: Cancelled Shares Short
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cancelled_shares_short.display = function(value)
  return "Cancelled Shares Short: "..value
end

-- Dissect: Cancelled Shares Short
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cancelled_shares_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cancelled_shares_short.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.cancelled_shares_short, range, value, "Cancelled Shares Short: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.cancelled_shares_short, range, value, "Cancelled Shares Short: Not Applicable")
    item:add_proto_expert_info(omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.not_a_number, "Cancelled Shares Short is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cancelled_shares_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.cancelled_shares_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cboe Trade Timing Indicator: '1' The trade was reported to Cboe 'late', '2' The trade was
-- reported to Cboe out of the Main Session, '3' The trade was reported to Cboe late and out of the
-- Main Session, '-' otherwise.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cboe_trade_timing_indicator = {}

-- Size: Cboe Trade Timing Indicator
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cboe_trade_timing_indicator.size = 1

-- Parse: Cboe Trade Timing Indicator
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cboe_trade_timing_indicator.parse = TvbRange.string

-- Display: Cboe Trade Timing Indicator
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cboe_trade_timing_indicator.display = function(value)
  return "Cboe Trade Timing Indicator: "..value
end

-- Dissect: Cboe Trade Timing Indicator
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cboe_trade_timing_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cboe_trade_timing_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cboe_trade_timing_indicator.parse(range)
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cboe_trade_timing_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.cboe_trade_timing_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: Traded currency.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.currency = {}

-- Size: Currency
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.currency.size = 3

-- Display: Currency
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.currency.display = function(value)
  return "Currency: "..value
end

-- Dissect: Currency
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.currency.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display: Always "Y". Maintained for compatibility reasons.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.display = {}

-- Size: Display
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.display.size = 1

-- Parse: Display
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.display.parse = TvbRange.string

-- Display: Display
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.display.display = function(value)
  return "Display: "..value
end

-- Dissect: Display
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.display.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.display.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.display.parse(range)
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.display.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.display, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Shares Long: Number of shares executed.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.executed_shares_long = {}

-- Size: Executed Shares Long
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.executed_shares_long.size = 10

-- Display: Executed Shares Long
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.executed_shares_long.display = function(value)
  return "Executed Shares Long: "..value
end

-- Dissect: Executed Shares Long
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.executed_shares_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.executed_shares_long.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.executed_shares_long, range, value, "Executed Shares Long: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.executed_shares_long, range, value, "Executed Shares Long: Not Applicable")
    item:add_proto_expert_info(omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.not_a_number, "Executed Shares Long is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.executed_shares_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.executed_shares_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Shares Short: Number of shares executed.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.executed_shares_short = {}

-- Size: Executed Shares Short
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.executed_shares_short.size = 6

-- Display: Executed Shares Short
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.executed_shares_short.display = function(value)
  return "Executed Shares Short: "..value
end

-- Dissect: Executed Shares Short
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.executed_shares_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.executed_shares_short.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.executed_shares_short, range, value, "Executed Shares Short: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.executed_shares_short, range, value, "Executed Shares Short: Not Applicable")
    item:add_proto_expert_info(omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.not_a_number, "Executed Shares Short is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.executed_shares_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.executed_shares_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Flags: Type flags based on MMT v3.04 standard

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_flags = {}

-- Size: Execution Flags
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_flags.size = 4

-- Display: Execution Flags
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_flags.display = function(value)
  return "Execution Flags: "..value
end

-- Dissect: Execution Flags
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_flags.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_flags.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_flags.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.execution_flags, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Id: Cboe generated day-unique execution identifier of this execution. Execution ID is
-- also reference in the Trade Break Message.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_id = {}

-- Size: Execution Id
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_id.size = 12

-- Parse: Execution Id
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_id.parse = TvbRange.string

-- Display: Execution Id
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_id.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_id.parse(range)
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Venue: The venue on which the trade executed, when applicable. This will contain the
-- MIC representing the venue on which the trade occurred, where applicable. e.g. for Cboe NT
-- trades, this shall be the segment MIC BATF for BXE off-book trades, CHIO for CXE off-book trades
-- and BARO for REGM off-book trades. This will contain SINT if the trade occurred on a Systematic
-- Internaliser or XOFF if OTC. Cboe LIS trades have the value LISX.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_venue = {}

-- Size: Execution Venue
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_venue.size = 4

-- Display: Execution Venue
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_venue.display = function(value)
  return "Execution Venue: "..value
end

-- Dissect: Execution Venue
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_venue.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_venue.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_venue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.execution_venue, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Extended Trade Flags: Type flags based on the MMT v3.04 standard.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.extended_trade_flags = {}

-- Size: Extended Trade Flags
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.extended_trade_flags.size = 14

-- Display: Extended Trade Flags
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.extended_trade_flags.display = function(value)
  return "Extended Trade Flags: "..value
end

-- Dissect: Extended Trade Flags
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.extended_trade_flags.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.extended_trade_flags.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.extended_trade_flags.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.extended_trade_flags, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Includes Primary: Indicates whether the Cboe EBBO used to collar this update includes the Primary
-- Market quotes: "P" = Includes Primary "N" = Excludes Primary "-" = Not specified

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.includes_primary = {}

-- Size: Includes Primary
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.includes_primary.size = 1

-- Parse: Includes Primary
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.includes_primary.parse = TvbRange.string

-- Display: Includes Primary
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.includes_primary.display = function(value)
  return "Includes Primary: "..value
end

-- Dissect: Includes Primary
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.includes_primary.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.includes_primary.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.includes_primary.parse(range)
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.includes_primary.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.includes_primary, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Price: Price at which the auction would match if executed at the time of the message

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.indicative_price = {}

-- Size: Indicative Price
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.indicative_price.size = 19

-- Display: Indicative Price
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.indicative_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.indicative_price.size):string(), 6)

  if text == nil then
    return "Indicative Price: "..tostring(value)
  end

  return "Indicative Price: "..text
end

-- Dissect: Indicative Price
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.indicative_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.indicative_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.indicative_price, range, value, "Indicative Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.indicative_price, range, value, "Indicative Price: Not Applicable")
    item:add_proto_expert_info(omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.not_a_number, "Indicative Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/1000000

  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.indicative_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.indicative_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Shares: Number of shares at the Indicative Price

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.indicative_shares = {}

-- Size: Indicative Shares
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.indicative_shares.size = 10

-- Display: Indicative Shares
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.indicative_shares.display = function(value)
  return "Indicative Shares: "..value
end

-- Dissect: Indicative Shares
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.indicative_shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.indicative_shares.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.indicative_shares, range, value, "Indicative Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.indicative_shares, range, value, "Indicative Shares: Not Applicable")
    item:add_proto_expert_info(omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.not_a_number, "Indicative Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.indicative_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.indicative_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Day-specific identifier assigned to this order.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id = {}

-- Size: Order Id
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.size = 12

-- Parse: Order Id
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.parse = TvbRange.string

-- Display: Order Id
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.parse(range)
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Outside Tolerance: Indicates whether the price on this update is outside the Cboe EBBO collar:
-- "O" = Outside tolerance "I" = Inside tolerance "-" = Not specified

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.outside_tolerance = {}

-- Size: Outside Tolerance
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.outside_tolerance.size = 1

-- Parse: Outside Tolerance
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.outside_tolerance.parse = TvbRange.string

-- Display: Outside Tolerance
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.outside_tolerance.display = function(value)
  return "Outside Tolerance: "..value
end

-- Dissect: Outside Tolerance
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.outside_tolerance.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.outside_tolerance.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.outside_tolerance.parse(range)
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.outside_tolerance.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.outside_tolerance, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Type: Code identifying this packet type

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.packet_type = {}

-- Size: Packet Type
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.packet_type.size = 1

-- Parse: Packet Type
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.packet_type.parse = TvbRange.string

-- Display: Packet Type
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.packet_type.display = function(value)
  return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Packet Type
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.packet_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.packet_type.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.packet_type.parse(range)
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Attributes this quote to a particular participant.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.participant_id = {}

-- Size: Participant Id
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.participant_id.size = 4

-- Display: Participant Id
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.participant_id.display = function(value)
  return "Participant Id: "..value
end

-- Dissect: Participant Id
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.password = {}

-- Size: Password
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.password.size = 10

-- Display: Password
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.password.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Determination: "0" = Normal "1" = Manual (Price override by Market Supervision)

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_determination = {}

-- Size: Price Determination
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_determination.size = 1

-- Parse: Price Determination
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_determination.parse = TvbRange.string

-- Display: Price Determination
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_determination.display = function(value)
  return "Price Determination: "..value
end

-- Dissect: Price Determination
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_determination.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_determination.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_determination.parse(range)
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_determination.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.price_determination, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Long: Order price (long format).

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long = {}

-- Size: Price Long
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long.size = 19

-- Display: Price Long
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long.size):string(), 6)

  if text == nil then
    return "Price Long: "..tostring(value)
  end

  return "Price Long: "..text
end

-- Dissect: Price Long
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.price_long, range, value, "Price Long: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.price_long, range, value, "Price Long: Not Applicable")
    item:add_proto_expert_info(omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.not_a_number, "Price Long is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/1000000

  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Short: Order price.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_short = {}

-- Size: Price Short
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_short.size = 10

-- Display: Price Short
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_short.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_short.size):string(), 4)

  if text == nil then
    return "Price Short: "..tostring(value)
  end

  return "Price Short: "..text
end

-- Dissect: Price Short
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_short.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.price_short, range, value, "Price Short: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.price_short, range, value, "Price Short: Not Applicable")
    item:add_proto_expert_info(omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.not_a_number, "Price Short is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Number of shares applicable to this quote.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.quantity = {}

-- Size: Quantity
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.quantity.size = 10

-- Display: Quantity
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.quantity.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.quantity, range, value, "Quantity: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.quantity, range, value, "Quantity: Not Applicable")
    item:add_proto_expert_info(omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.not_a_number, "Quantity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price: Reference price used in tie-breaker situations

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reference_price = {}

-- Size: Reference Price
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reference_price.size = 19

-- Display: Reference Price
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reference_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reference_price.size):string(), 6)

  if text == nil then
    return "Reference Price: "..tostring(value)
  end

  return "Reference Price: "..text
end

-- Dissect: Reference Price
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reference_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.reference_price, range, value, "Reference Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.reference_price, range, value, "Reference Price: Not Applicable")
    item:add_proto_expert_info(omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.not_a_number, "Reference Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/1000000

  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reject_reason_code = {}

-- Size: Reject Reason Code
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reject_reason_code.size = 1

-- Parse: Reject Reason Code
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reject_reason_code.display = function(value)
  return "Reject Reason Code: "..value
end

-- Dissect: Reject Reason Code
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reject_reason_code.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reject_reason_code.parse(range)
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.requested_sequence_number = {}

-- Size: Requested Sequence Number
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.requested_sequence_number.size = 10

-- Display: Requested Sequence Number
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.requested_session = {}

-- Size: Requested Session
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.requested_session.size = 10

-- Display: Requested Session
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reserved = {}

-- Size: Reserved
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reserved.size = 3

-- Display: Reserved
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reserved.display = function(value)
  return "Reserved: "..value
end

-- Dissect: Reserved
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reserved.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reserved.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.reserved, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent. Left
-- padded with spaces.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequence_number = {}

-- Size: Sequence Number
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequence_number.size = 10

-- Display: Sequence Number
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequence_number.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Single ASCII character identifying the sequenced message type

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_type = {}

-- Size: Sequenced Message Type
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_type.labels = {
  ["s"] = "Sequenced Message Type: Symbol Clear Message (s)",
  ["A"] = "Sequenced Message Type: Add Order Message (A)",
  ["c"] = "Sequenced Message Type: Add Order Message Long Form (c)",
  ["t"] = "Sequenced Message Type: Add Order Expanded (t)",
  ["E"] = "Sequenced Message Type: Order Executed Message (E)",
  ["e"] = "Sequenced Message Type: Order Executed Message Long Form (e)",
  ["X"] = "Sequenced Message Type: Order Cancel Message (X)",
  ["x"] = "Sequenced Message Type: Order Cancel Message Long Form (x)",
  ["P"] = "Sequenced Message Type: Trade Message (P)",
  ["q"] = "Sequenced Message Type: Trade Message Long Form (q)",
  ["O"] = "Sequenced Message Type: Trade Message Extended Form (O)",
  ["k"] = "Sequenced Message Type: Trade Message Unknown Symbol (k)",
  ["H"] = "Sequenced Message Type: Trading Status Message (H)",
  ["Z"] = "Sequenced Message Type: Statistics Message (Z)",
  ["l"] = "Sequenced Message Type: Auction Update Message (l)",
  ["j"] = "Sequenced Message Type: Auction Summary Message (j)",
}

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_type.display = function(value)
  return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_type.parse(range)
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: The session ID of the session that is now logged into. Left padded with spaces.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.session = {}

-- Size: Session
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.session.size = 10

-- Display: Session
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.session.display = function(value)
  return "Session: "..value
end

-- Dissect: Session
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.session.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares Extended: Number of shares executed.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_extended = {}

-- Size: Shares Extended
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_extended.size = 12

-- Display: Shares Extended
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_extended.display = function(value)
  return "Shares Extended: "..value
end

-- Dissect: Shares Extended
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_extended.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_extended.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.shares_extended, range, value, "Shares Extended: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.shares_extended, range, value, "Shares Extended: Not Applicable")
    item:add_proto_expert_info(omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.not_a_number, "Shares Extended is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_extended.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.shares_extended, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares Long: Number of shares being added to the book (may be less than the number of shares
-- entered).

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_long = {}

-- Size: Shares Long
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_long.size = 10

-- Display: Shares Long
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_long.display = function(value)
  return "Shares Long: "..value
end

-- Dissect: Shares Long
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_long.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.shares_long, range, value, "Shares Long: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.shares_long, range, value, "Shares Long: Not Applicable")
    item:add_proto_expert_info(omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.not_a_number, "Shares Long is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.shares_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares Short: Number of shares being added to the book (may be less than the number of shares
-- entered).

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_short = {}

-- Size: Shares Short
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_short.size = 6

-- Display: Shares Short
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_short.display = function(value)
  return "Shares Short: "..value
end

-- Dissect: Shares Short
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_short.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.shares_short, range, value, "Shares Short: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.shares_short, range, value, "Shares Short: Not Applicable")
    item:add_proto_expert_info(omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.not_a_number, "Shares Short is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.shares_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side Indicator: B = Buy S = Sell

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.side_indicator = {}

-- Size: Side Indicator
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.side_indicator.size = 1

-- Parse: Side Indicator
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.side_indicator.parse = TvbRange.string

-- Display: Side Indicator
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.side_indicator.display = function(value)
  return "Side Indicator: "..value
end

-- Dissect: Side Indicator
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.side_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.side_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.side_indicator.parse(range)
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.side_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.side_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Soup Lf: Terminating line feed character

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.soup_lf = {}

-- Size: Soup Lf
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.soup_lf.size = 1

-- Parse: Soup Lf
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.soup_lf.parse = TvbRange.uint

-- Display: Soup Lf
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.soup_lf.display = function(value)
  if value == 10 then
    return "Soup Lf: Line Feed (10)"
  end

  return "Soup Lf: Unknown("..value..")"
end

-- Dissect: Soup Lf
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.soup_lf.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.soup_lf.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.soup_lf.parse(range)
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.soup_lf.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.soup_lf, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Statistic Type: "C" = Closing Price "H" = High Price "L" = Low Price "O" = Opening Price "P" =
-- Previous Closing Price

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.statistic_type = {}

-- Size: Statistic Type
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.statistic_type.size = 1

-- Parse: Statistic Type
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.statistic_type.parse = TvbRange.string

-- Display: Statistic Type
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.statistic_type.display = function(value)
  return "Statistic Type: "..value
end

-- Dissect: Statistic Type
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.statistic_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.statistic_type.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.statistic_type.parse(range)
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.statistic_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.statistic_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status: "T" = Trading "R" = Off-Book Reporting "C" = Closed "S" = Suspended "N" = No Reference
-- Price "V" = Volatility Interruption "O" = Opening Auction "E" = Closing Auction "H" = Halt "M" =
-- Market Order Imbalance "P" = Price Monitoring Extension

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.status = {}

-- Size: Status
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.status.size = 1

-- Parse: Status
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.status.parse = TvbRange.string

-- Display: Status
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.status.display = function(value)
  return "Status: "..value
end

-- Dissect: Status
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.status.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.status.parse(range)
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Extended: Symbol in ISIN

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_extended = {}

-- Size: Symbol Extended
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_extended.size = 12

-- Display: Symbol Extended
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_extended.display = function(value)
  return "Symbol Extended: "..value
end

-- Dissect: Symbol Extended
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_extended.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_extended.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_extended.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.symbol_extended, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Long: Symbol, right padded with spaces.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long = {}

-- Size: Symbol Long
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.size = 8

-- Display: Symbol Long
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.display = function(value)
  return "Symbol Long: "..value
end

-- Dissect: Symbol Long
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.symbol_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Short: Symbol, right padded with spaces.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_short = {}

-- Size: Symbol Short
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_short.size = 6

-- Display: Symbol Short
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_short.display = function(value)
  return "Symbol Short: "..value
end

-- Dissect: Symbol Short
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_short.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.symbol_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text: Free form human readable text

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.text = {}

-- Size: Text
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.text.size = 1

-- Parse: Text
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.text.parse = TvbRange.string

-- Display: Text
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.text.display = function(value)
  return "Text: "..value
end

-- Dissect: Text
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.text.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.text.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.text.parse(range)
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Milliseconds past midnight London time, ASCII numeric, left-padded

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.timestamp = {}

-- Size: Timestamp
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.timestamp.size = 8

-- Display: Timestamp
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.timestamp.display = function(value, buffer, offset, packet, parent)
  -- A field wide enough for a 64 bit ftype reads as a UInt64 object, a narrow one as a number
  local count = type(value) == "number" and value or tonumber(tostring(value))

  -- Digits no reader could make a number of
  if count == nil then
    return "Timestamp: "..tostring(value)
  end

  if cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(count / 1000)
  local milliseconds = count % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%03d", milliseconds).." Europe/London"
      end

      local format = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Timestamp
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.timestamp.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.timestamp, range, value, "Timestamp: Not Applicable")
    item:add_proto_expert_info(omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.not_a_number, "Timestamp is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Date: Date on which the trade occurred, in the form YYYYMMDD.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_date = {}

-- Size: Trade Date
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_date.size = 8

-- Display: Trade Date
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_date.display = function(value)
  if #value < 8 then
    return "Trade Date: "..value
  end

  return "Trade Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Trade Date
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Flags: Type flags based on MMT v3.04 standard

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_flags = {}

-- Size: Trade Flags
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_flags.size = 5

-- Display: Trade Flags
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_flags.display = function(value)
  return "Trade Flags: "..value
end

-- Dissect: Trade Flags
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_flags.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_flags.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_flags.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.trade_flags, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: Cboe generated identifier of this trade. This identifier is guaranteed to be unique for
-- at least 7 calendar days.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_id = {}

-- Size: Trade Id
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_id.size = 12

-- Parse: Trade Id
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_id.parse = TvbRange.string

-- Display: Trade Id
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_id.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_id.parse(range)
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Time: Time at which the trade occurred, encoded as the number of milliseconds since
-- midnight, on the day represented by Trade date, London time.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_time = {}

-- Size: Trade Time
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_time.size = 8

-- Display: Trade Time
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_time.display = function(value, buffer, offset, packet, parent)
  -- A field wide enough for a 64 bit ftype reads as a UInt64 object, a narrow one as a number
  local count = type(value) == "number" and value or tonumber(tostring(value))

  -- Digits no reader could make a number of
  if count == nil then
    return "Trade Time: "..tostring(value)
  end

  if cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.timestamp_format == 0 then
    return "Trade Time: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(count / 1000)
  local milliseconds = count % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Trade Time: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%03d", milliseconds).." Europe/London"
      end

      local format = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Trade Time: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Trade Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Trade Time
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_time.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.trade_time, range, value, "Trade Time: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.trade_time, range, value, "Trade Time: Not Applicable")
    item:add_proto_expert_info(omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.not_a_number, "Trade Time is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.trade_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Type: Attributed order type indicator. Currently defined values: S - 'SI' Quote

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.type = {}

-- Size: Type
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.type.size = 1

-- Parse: Type
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.type.parse = TvbRange.string

-- Display: Type
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.type.display = function(value)
  return "Type: "..value
end

-- Dissect: Type
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.type.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.type.parse(range)
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message: Raw unsequenced message bytes

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.unsequenced_message = {}

-- Display: Unsequenced Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect runtime sized field: Unsequenced Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.unsequenced_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.unsequenced_message.display(value, packet, parent, size)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.unsequenced_message, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Username: Session username

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.username = {}

-- Size: Username
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.username.size = 6

-- Display: Username
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.username.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cboe CxeEquities TcpDepthOfBook AsciiPitch 4.16
-----------------------------------------------------------------------

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server. These messages are not sequenced and
-- may be lost in the event of a socket failure.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.unsequenced_data_packet = {}

-- Calculate size of: Unsequenced Data Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.unsequenced_data_packet.size = function(buffer, offset)
  local index = 0

  -- Remaining size of: Unsequenced Message
  index = index + ((buffer:len() - (offset + index)) - 1)

  return index
end

-- Display: Unsequenced Data Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.unsequenced_data_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Runtime Size Of: Unsequenced Message
  local size_of_unsequenced_message = buffer:len() - index - 1

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.unsequenced_message.dissect(buffer, index, packet, parent, size_of_unsequenced_message)

  return index
end

-- Dissect: Unsequenced Data Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.unsequenced_data_packet, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.unsequenced_data_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.unsequenced_data_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.unsequenced_data_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Request Packet: The Soup 2.0 client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_request_packet = {}

-- Size: Login Request Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_request_packet.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.username.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.password.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.requested_session.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.requested_sequence_number.size

-- Display: Login Request Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 10 Byte Ascii String
  index, requested_sequence_number = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.login_request_packet, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Summary Message: Auction Summary messages are used to disseminate the results of an
-- auction in a Cboe auction eligible security.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_summary_message = {}

-- Size: Auction Summary Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_summary_message.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_type.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_long.size

-- Display: Auction Summary Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Summary Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Long: Alpha
  index, symbol_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_type.dissect(buffer, index, packet, parent)

  -- Price Long: Long Price
  index, price_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long.dissect(buffer, index, packet, parent)

  -- Shares Long: Numeric
  index, shares_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Summary Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.auction_summary_message, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Update Message: Auction Update messages are used to disseminate indicative price and size
-- information during auctions for Cboe auction eligible securities. For Opening and Closing
-- auctions, Auction Update messages are published periodically during the call and extension phases
-- of the auction process.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_update_message = {}

-- Size: Auction Update Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_update_message.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_type.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reference_price.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.indicative_price.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.indicative_shares.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.outside_tolerance.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.includes_primary.size

-- Display: Auction Update Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Update Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Long: Alpha
  index, symbol_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_type.dissect(buffer, index, packet, parent)

  -- Reference Price: Long Price
  index, reference_price = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reference_price.dissect(buffer, index, packet, parent)

  -- Indicative Price: Long Price
  index, indicative_price = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.indicative_price.dissect(buffer, index, packet, parent)

  -- Indicative Shares: Numeric
  index, indicative_shares = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.indicative_shares.dissect(buffer, index, packet, parent)

  -- Outside Tolerance: Alphanumeric
  index, outside_tolerance = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.outside_tolerance.dissect(buffer, index, packet, parent)

  -- Includes Primary: Alphanumeric
  index, includes_primary = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.includes_primary.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Update Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.auction_update_message, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Statistics Message: Only used on the Cboe European platform. The Statistics Message is used to
-- disseminate the statistics prices: opening, closing, high, low.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.statistics_message = {}

-- Size: Statistics Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.statistics_message.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.statistic_type.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_determination.size

-- Display: Statistics Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.statistics_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Statistics Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.statistics_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Long: Alpha
  index, symbol_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.dissect(buffer, index, packet, parent)

  -- Price Long: Long Price
  index, price_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long.dissect(buffer, index, packet, parent)

  -- Statistic Type: Alpha
  index, statistic_type = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.statistic_type.dissect(buffer, index, packet, parent)

  -- Price Determination: Alphanumeric
  index, price_determination = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_determination.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Statistics Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.statistics_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.statistics_message, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.statistics_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.statistics_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.statistics_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Message: The Trading Status Message is used to indicate the current trading status
-- of a security. A Trading Status Message will be sent whenever a security's trading status
-- changes.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trading_status_message = {}

-- Size: Trading Status Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trading_status_message.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.status.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reserved.size

-- Display: Trading Status Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Long: Alpha
  index, symbol_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.dissect(buffer, index, packet, parent)

  -- Status: Alpha
  index, status = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.status.dissect(buffer, index, packet, parent)

  -- Reserved: Alpha
  index, reserved = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reserved.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Status Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.trading_status_message, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message Unknown Symbol: Only used on the Cboe European Trade Reporting Facility. This
-- provides details of trades reported to Cboe, but traded on a symbol not currently known to Cboe.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_unknown_symbol = {}

-- Size: Trade Message Unknown Symbol
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_unknown_symbol.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_extended.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_extended.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_id.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_date.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_time.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_venue.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.currency.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cboe_trade_timing_indicator.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.extended_trade_flags.size

-- Display: Trade Message Unknown Symbol
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_unknown_symbol.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message Unknown Symbol
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_unknown_symbol.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Shares Extended: Numeric
  index, shares_extended = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_extended.dissect(buffer, index, packet, parent)

  -- Symbol Extended: Alphanumeric
  index, symbol_extended = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_extended.dissect(buffer, index, packet, parent)

  -- Price Long: Long Price
  index, price_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long.dissect(buffer, index, packet, parent)

  -- Trade Id: Base 36 Numeric
  index, trade_id = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_id.dissect(buffer, index, packet, parent)

  -- Trade Date: Alphanumeric
  index, trade_date = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_date.dissect(buffer, index, packet, parent)

  -- Trade Time: Timestamp
  index, trade_time = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_time.dissect(buffer, index, packet, parent)

  -- Execution Venue: Alphanumeric
  index, execution_venue = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_venue.dissect(buffer, index, packet, parent)

  -- Currency: Alphanumeric
  index, currency = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.currency.dissect(buffer, index, packet, parent)

  -- Cboe Trade Timing Indicator: Alphanumeric
  index, cboe_trade_timing_indicator = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cboe_trade_timing_indicator.dissect(buffer, index, packet, parent)

  -- Extended Trade Flags: Alphanumeric
  index, extended_trade_flags = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.extended_trade_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message Unknown Symbol
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_unknown_symbol.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.trade_message_unknown_symbol, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_unknown_symbol.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_unknown_symbol.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_unknown_symbol.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message Extended Form: Only used on the Cboe European platform. This provides extended
-- details of trades reported to or executed by Cboe.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_extended_form = {}

-- Size: Trade Message Extended Form
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_extended_form.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_extended.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_id.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_date.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_time.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_venue.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.currency.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cboe_trade_timing_indicator.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.extended_trade_flags.size

-- Display: Trade Message Extended Form
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_extended_form.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message Extended Form
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_extended_form.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Shares Extended: Numeric
  index, shares_extended = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_extended.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alpha
  index, symbol_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.dissect(buffer, index, packet, parent)

  -- Price Long: Long Price
  index, price_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long.dissect(buffer, index, packet, parent)

  -- Trade Id: Base 36 Numeric
  index, trade_id = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_id.dissect(buffer, index, packet, parent)

  -- Trade Date: Alphanumeric
  index, trade_date = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_date.dissect(buffer, index, packet, parent)

  -- Trade Time: Timestamp
  index, trade_time = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_time.dissect(buffer, index, packet, parent)

  -- Execution Venue: Alphanumeric
  index, execution_venue = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_venue.dissect(buffer, index, packet, parent)

  -- Currency: Alphanumeric
  index, currency = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.currency.dissect(buffer, index, packet, parent)

  -- Cboe Trade Timing Indicator: Alphanumeric
  index, cboe_trade_timing_indicator = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cboe_trade_timing_indicator.dissect(buffer, index, packet, parent)

  -- Extended Trade Flags: Alphanumeric
  index, extended_trade_flags = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.extended_trade_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message Extended Form
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_extended_form.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.trade_message_extended_form, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_extended_form.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_extended_form.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_extended_form.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message Long Form: Only used on the Cboe European platform. As Trade Message above, but
-- with longer fields for Shares and Price.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_long_form = {}

-- Size: Trade Message Long Form
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_long_form.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.side_indicator.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_long.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_id.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_flags.size

-- Display: Trade Message Long Form
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_long_form.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message Long Form
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_long_form.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: Base 36 Numeric
  index, order_id = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alpha
  index, side_indicator = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.side_indicator.dissect(buffer, index, packet, parent)

  -- Shares Long: Numeric
  index, shares_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_long.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alpha
  index, symbol_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.dissect(buffer, index, packet, parent)

  -- Price Long: Long Price
  index, price_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long.dissect(buffer, index, packet, parent)

  -- Execution Id: Base 36 Numeric
  index, execution_id = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Flags: Alphanumeric
  index, trade_flags = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message Long Form
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_long_form.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.trade_message_long_form, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_long_form.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_long_form.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_long_form.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message = {}

-- Size: Trade Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.side_indicator.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_short.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_short.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_short.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_id.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_flags.size

-- Display: Trade Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: Base 36 Numeric
  index, order_id = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alpha
  index, side_indicator = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.side_indicator.dissect(buffer, index, packet, parent)

  -- Shares Short: Numeric
  index, shares_short = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_short.dissect(buffer, index, packet, parent)

  -- Symbol Short: Alpha
  index, symbol_short = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_short.dissect(buffer, index, packet, parent)

  -- Price Short: Price
  index, price_short = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_short.dissect(buffer, index, packet, parent)

  -- Execution Id: Base 36 Numeric
  index, execution_id = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Flags: Alphanumeric
  index, trade_flags = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.trade_message, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancel Message Long Form: Only used on the Cboe European platform. As Order Cancel Message
-- above, but with a longer field for Cancelled Shares.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_cancel_message_long_form = {}

-- Size: Order Cancel Message Long Form
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_cancel_message_long_form.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cancelled_shares_long.size

-- Display: Order Cancel Message Long Form
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_cancel_message_long_form.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Message Long Form
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_cancel_message_long_form.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: Base 36 Numeric
  index, order_id = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.dissect(buffer, index, packet, parent)

  -- Cancelled Shares Long: Numeric
  index, cancelled_shares_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cancelled_shares_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Message Long Form
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_cancel_message_long_form.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.order_cancel_message_long_form, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_cancel_message_long_form.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_cancel_message_long_form.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_cancel_message_long_form.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancel Message: Order Cancel Messages are sent when a visible order on the Cboe book is
-- cancelled in whole or in part.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_cancel_message = {}

-- Size: Order Cancel Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_cancel_message.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cancelled_shares_short.size

-- Display: Order Cancel Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: Base 36 Numeric
  index, order_id = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.dissect(buffer, index, packet, parent)

  -- Cancelled Shares Short: Numeric
  index, cancelled_shares_short = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.cancelled_shares_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.order_cancel_message, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message Long Form: Only used on the Cboe European platform. As Order Executed
-- Message above, but with a longer field for Executed Shares.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_executed_message_long_form = {}

-- Size: Order Executed Message Long Form
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_executed_message_long_form.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.executed_shares_long.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_id.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_flags.size

-- Display: Order Executed Message Long Form
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_executed_message_long_form.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message Long Form
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_executed_message_long_form.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: Base 36 Numeric
  index, order_id = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.dissect(buffer, index, packet, parent)

  -- Executed Shares Long: Numeric
  index, executed_shares_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.executed_shares_long.dissect(buffer, index, packet, parent)

  -- Execution Id: Base 36 Numeric
  index, execution_id = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_id.dissect(buffer, index, packet, parent)

  -- Execution Flags: Alphanumeric
  index, execution_flags = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message Long Form
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_executed_message_long_form.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.order_executed_message_long_form, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_executed_message_long_form.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_executed_message_long_form.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_executed_message_long_form.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_executed_message = {}

-- Size: Order Executed Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_executed_message.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.executed_shares_short.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_id.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_flags.size

-- Display: Order Executed Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: Base 36 Numeric
  index, order_id = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.dissect(buffer, index, packet, parent)

  -- Executed Shares Short: Numeric
  index, executed_shares_short = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.executed_shares_short.dissect(buffer, index, packet, parent)

  -- Execution Id: Base 36 Numeric
  index, execution_id = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_id.dissect(buffer, index, packet, parent)

  -- Execution Flags: Alphanumeric
  index, execution_flags = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.execution_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.order_executed_message, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Expanded: The Expanded Add Order is used on the Cboe Europe TRF platform to provide
-- visibility of Systematic Internalizer quotes. (SI Quotes are not executable via the TRF
-- platform.)

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_expanded = {}

-- Size: Add Order Expanded
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_expanded.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.side_indicator.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.quantity.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.type.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.participant_id.size

-- Display: Add Order Expanded
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_expanded.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Expanded
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_expanded.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: Base 36 Numeric
  index, order_id = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alpha
  index, side_indicator = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.quantity.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alpha
  index, symbol_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.dissect(buffer, index, packet, parent)

  -- Price Long: Long Price
  index, price_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long.dissect(buffer, index, packet, parent)

  -- Type: Alphanumeric
  index, type = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.type.dissect(buffer, index, packet, parent)

  -- Participant Id: Alphanumeric
  index, participant_id = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.participant_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Expanded
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_expanded.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.add_order_expanded, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_expanded.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_expanded.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_expanded.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Message Long Form: Only used on the Cboe European platform. As Add Order Message above,
-- but with longer fields for Shares, Price and Symbol.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_message_long_form = {}

-- Size: Add Order Message Long Form
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_message_long_form.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.side_indicator.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_long.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.display.size

-- Display: Add Order Message Long Form
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_message_long_form.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message Long Form
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_message_long_form.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: Base 36 Numeric
  index, order_id = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alpha
  index, side_indicator = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.side_indicator.dissect(buffer, index, packet, parent)

  -- Shares Long: Numeric
  index, shares_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_long.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alpha
  index, symbol_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.dissect(buffer, index, packet, parent)

  -- Price Long: Long Price
  index, price_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_long.dissect(buffer, index, packet, parent)

  -- Display: Alpha
  index, display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.display.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message Long Form
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_message_long_form.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.add_order_message_long_form, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_message_long_form.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_message_long_form.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_message_long_form.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Message: An add order message represents a newly accepted visible order on the Cboe
-- book. It includes a day-specific Order ID assigned by Cboe to the order.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_message = {}

-- Size: Add Order Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_message.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.side_indicator.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_short.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_short.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_short.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.display.size

-- Display: Add Order Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: Base 36 Numeric
  index, order_id = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alpha
  index, side_indicator = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.side_indicator.dissect(buffer, index, packet, parent)

  -- Shares Short: Numeric
  index, shares_short = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.shares_short.dissect(buffer, index, packet, parent)

  -- Symbol Short: Alpha
  index, symbol_short = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_short.dissect(buffer, index, packet, parent)

  -- Price Short: Price
  index, price_short = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.price_short.dissect(buffer, index, packet, parent)

  -- Display: Alpha
  index, display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.display.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.add_order_message, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Clear Message: The Symbol Clear message instructs feed recipients to clear all orders for
-- the Cboe book in the specified symbol. This message will be sent at startup each day.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_clear_message = {}

-- Size: Symbol Clear Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_clear_message.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.size

-- Display: Symbol Clear Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Clear Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Long: Alpha
  index, symbol_long = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Clear Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.symbol_clear_message, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: Branch

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message = {}

-- Dispatch: Sequenced Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message.dispatch = {
  ["s"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.symbol_clear_message.dissect,
  ["A"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_message.dissect,
  ["c"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_message_long_form.dissect,
  ["t"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.add_order_expanded.dissect,
  ["E"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_executed_message.dissect,
  ["e"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_executed_message_long_form.dissect,
  ["X"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_cancel_message.dissect,
  ["x"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.order_cancel_message_long_form.dissect,
  ["P"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message.dissect,
  ["q"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_long_form.dissect,
  ["O"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_extended_form.dissect,
  ["k"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trade_message_unknown_symbol.dissect,
  ["H"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.trading_status_message.dissect,
  ["Z"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.statistics_message.dissect,
  ["l"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_update_message.dissect,
  ["j"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.auction_summary_message.dissect,
}

-- Dissect: Sequenced Message
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Message Header: Cboe Europe ASCII Soup sequenced message header

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_header = {}

-- Size: Sequenced Message Header
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_header.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.timestamp.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_type.size

-- Display: Sequenced Message Header
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Message Header
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Ascii String
  index, timestamp = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.timestamp.dissect(buffer, index, packet, parent)

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 16 values
  index, sequenced_message_type = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequenced Message Header
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.sequenced_message_header, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_data_packet = {}

-- Calculate size of: Sequenced Data Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_data_packet.size = function(buffer, offset)
  local index = 0

  index = index + cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_header.size

  -- Calculate runtime size of Sequenced Message field
  local sequenced_message_offset = offset + index
  local sequenced_message_type = buffer(sequenced_message_offset - 1, 1):string()
  index = index + cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message.size(buffer, sequenced_message_offset, sequenced_message_type)

  return index
end

-- Display: Sequenced Data Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_data_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequenced Message Header: Struct of 2 fields
  index, sequenced_message_header = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Sequenced Message Type
  local sequenced_message_type = buffer(index - 1, 1):string()

  -- Sequenced Message: Runtime Type with 16 branches
  index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_data_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.sequenced_data_packet, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_data_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_data_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_data_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The Soup 2.0 server sends this packet in response to an invalid Login
-- Request Packet from the client.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_rejected_packet = {}

-- Size: Login Rejected Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_rejected_packet.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reject_reason_code.size

-- Display: Login Rejected Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String
  index, reject_reason_code = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.login_rejected_packet, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The Soup 2.0 server sends a Login Accepted Packet in response to receiving
-- a valid Login Request from the client.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_accepted_packet = {}

-- Size: Login Accepted Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_accepted_packet.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.session.size + 
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequence_number.size

-- Display: Login Accepted Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 10 Byte Ascii String
  index, sequence_number = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Accepted Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.login_accepted_packet, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems.

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.debug_packet = {}

-- Size: Debug Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.debug_packet.size =
  cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.text.size

-- Display: Debug Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Text: 1 Byte Ascii String
  index, text = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Debug Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.debug_packet, buffer(offset, 0))
    local index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.payload = {}

-- Dispatch: Payload
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.payload.dispatch = {
  ["+"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.debug_packet.dissect,
  ["A"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_accepted_packet.dissect,
  ["J"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_rejected_packet.dissect,
  ["S"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.sequenced_data_packet.dissect,
  ["L"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.login_request_packet.dissect,
  ["U"] = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.unsequenced_data_packet.dissect,
}

-- Dissect: Payload
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.payload.dissect = function(buffer, offset, packet, parent, packet_type)
  local dissect = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.payload.dispatch[packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Frame: Soup 2.0 Lf terminated record

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.frame = {}

-- Display: Frame
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Frame
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.frame.fields = function(buffer, offset, packet, parent, size_of_frame)
  local index = offset

  -- Packet Type: 1 Byte Ascii String Enum with 9 values
  index, packet_type = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.packet_type.dissect(buffer, index, packet, parent)

  -- Payload: Runtime Type with 6 branches
  index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.payload.dissect(buffer, index, packet, parent, packet_type)

  -- Soup Lf: 1 Byte Unsigned Fixed Width Integer Static
  index, soup_lf = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.soup_lf.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Frame
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.frame.dissect = function(buffer, offset, packet, parent, size_of_frame)
  local index = offset + size_of_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.fields.frame, buffer(offset, 0))
    local decoded, failure = pcall(cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.frame.fields, bounded, offset, packet, parent, size_of_frame)
    if not decoded then
      undecoded(failure, parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.undecoded, "Frame does not decode within its "..size_of_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Frame reads "..(failure - offset).." of its "..size_of_frame.." bytes")
    end
    tree.set_len(parent, size_of_frame)
    local display = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.frame.fields, bounded, offset, packet, parent, size_of_frame)
    if not decoded then
      undecoded(failure, parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.undecoded, "Frame does not decode within its "..size_of_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Frame reads "..(failure - offset).." of its "..size_of_frame.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Frame
local frame_bytes_remaining = function(buffer, index, available)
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
-- Packet: Soup 2.0 Packet

cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.packet = {}

-- Verify required size of Tcp packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.packet_type.size
end

-- Dissect Packet
cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Frame
  local end_of_payload = buffer:len()

  -- Frame: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_frame = frame_bytes_remaining(buffer, index, end_of_payload)

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_frame):tvb()
      index = cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.frame.dissect(frame, index, packet, parent, size_of_frame)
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
function omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.init()
end

-- Dissector for Cboe CxeEquities TcpDepthOfBook AsciiPitch 4.16
function omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16, buffer(), omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.description, "("..buffer:len().." Bytes)")
  return cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe CxeEquities TcpDepthOfBook AsciiPitch 4.16 (Tcp)
local function omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16
  omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe CxeEquities TcpDepthOfBook AsciiPitch 4.16
omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16:register_heuristic("tcp", omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16_tcp_heuristic)

-- Register Cboe CxeEquities TcpDepthOfBook AsciiPitch 4.16 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_cboe_cxeequities_tcpdepthofbook_asciipitch_v4_16)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 4.16
--   Since: 4.11
--   Date: Friday, August 31, 2018
--   Specification: BATS_Europe_PITCH_Specification.pdf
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
