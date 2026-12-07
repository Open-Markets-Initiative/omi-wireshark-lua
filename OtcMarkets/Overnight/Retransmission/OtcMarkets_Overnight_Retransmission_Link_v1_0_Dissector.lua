-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- OtcMarkets Overnight Retransmission Link 1.0 Protocol
local omi_otcmarkets_overnight_retransmission_link_v1_0 = Proto("Omi.OtcMarkets.Overnight.Retransmission.Link.v1.0", "OtcMarkets Overnight Retransmission Link 1.0")

-- Protocol table
local otcmarkets_overnight_retransmission_link_v1_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- OtcMarkets Overnight Retransmission Link 1.0 Fields
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.ask_price = ProtoField.new("Ask Price", "otcmarkets.overnight.retransmission.link.v1.0.askprice", ftypes.DOUBLE, nil, nil, nil, "Best Ask Price. The long value represents the price scaled by 1,000,000 (6 decimal places).")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.ask_volume = ProtoField.new("Ask Volume", "otcmarkets.overnight.retransmission.link.v1.0.askvolume", ftypes.UINT32, nil, nil, nil, "Aggregate size at Ask Price.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.asset_class = ProtoField.new("Asset Class", "otcmarkets.overnight.retransmission.link.v1.0.assetclass", ftypes.UINT8, nil, nil, nil, "Asset class.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.bid_price = ProtoField.new("Bid Price", "otcmarkets.overnight.retransmission.link.v1.0.bidprice", ftypes.DOUBLE, nil, nil, nil, "Best Bid Price. The long value represents the price scaled by 1,000,000 (6 decimal places).")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.bid_volume = ProtoField.new("Bid Volume", "otcmarkets.overnight.retransmission.link.v1.0.bidvolume", ftypes.UINT32, nil, nil, nil, "Aggregate size at Bid Price.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.caveat_flag = ProtoField.new("Caveat Flag", "otcmarkets.overnight.retransmission.link.v1.0.caveatflag", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "Indicates whether a Caveat Emptor warning has been applied to the security.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.client_identifier = ProtoField.new("Client Identifier", "otcmarkets.overnight.retransmission.link.v1.0.clientidentifier", ftypes.UINT32, nil, nil, nil, "Optional client identifier.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.closing_cross_auction = ProtoField.new("Closing Cross Auction", "otcmarkets.overnight.retransmission.link.v1.0.closingcrossauction", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Indicates if security participates in the OTC Link Closing Cross Auction.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.current_inside_closing_price = ProtoField.new("Current Inside Closing Price", "otcmarkets.overnight.retransmission.link.v1.0.currentinsideclosingprice", ftypes.DOUBLE, nil, nil, nil, "The calculated closing price without Day / extended Day orders, bounded by the inside. The long value represents the price scaled by 1,000,000 (6 decimal places).")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.current_inside_imbalance_quantity = ProtoField.new("Current Inside Imbalance Quantity", "otcmarkets.overnight.retransmission.link.v1.0.currentinsideimbalancequantity", ftypes.UINT32, nil, nil, nil, "Number of marketable OC and IO shares that would be left unmatched at the Current Inside Closing Price.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.current_inside_imbalance_side = ProtoField.new("Current Inside Imbalance Side", "otcmarkets.overnight.retransmission.link.v1.0.currentinsideimbalanceside", ftypes.STRING, nil, nil, nil, "Buy or sell side of the Current Inside Imbalance Quantity.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.current_inside_paired_shares = ProtoField.new("Current Inside Paired Shares", "otcmarkets.overnight.retransmission.link.v1.0.currentinsidepairedshares", ftypes.UINT32, nil, nil, nil, "Number of OC and IO shares that would be matched at the Current Inside Closing Price.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.deprecated = ProtoField.new("Deprecated", "otcmarkets.overnight.retransmission.link.v1.0.deprecated", ftypes.UINT32, nil, nil, nil, "Deprecated.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.enhanced_spin_status = ProtoField.new("Enhanced Spin Status", "otcmarkets.overnight.retransmission.link.v1.0.enhancedspinstatus", ftypes.UINT8, nil, nil, nil, "\"S\" Start of Spin or \"E\" End of Spin. Field renamed from \"Status\" in the PDF to disambiguate from sibling Status fields.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.executed_quantity = ProtoField.new("Executed Quantity", "otcmarkets.overnight.retransmission.link.v1.0.executedquantity", ftypes.UINT32, nil, nil, nil, "Number of shares executed.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.execution_id = ProtoField.new("Execution Id", "otcmarkets.overnight.retransmission.link.v1.0.executionid", ftypes.UINT64, nil, nil, nil, "System generated day-unique execution identifier of this execution.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.firm_id = ProtoField.new("Firm Id", "otcmarkets.overnight.retransmission.link.v1.0.firmid", ftypes.STRING, nil, nil, nil, "Firm's MPID.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.full_closing_price = ProtoField.new("Full Closing Price", "otcmarkets.overnight.retransmission.link.v1.0.fullclosingprice", ftypes.DOUBLE, nil, nil, nil, "The calculated closing price. The long value represents the price scaled by 1,000,000 (6 decimal places).")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.last_seq_num = ProtoField.new("Last Seq Num", "otcmarkets.overnight.retransmission.link.v1.0.lastseqnum", ftypes.UINT32, nil, nil, nil, "Snapshot last sequence number to sync up with real time data. Start processing real time data from LastSeqNum + 1.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.last_update_milli_utc = ProtoField.new("Last Update Milli", "otcmarkets.overnight.retransmission.link.v1.0.lastupdatemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Milliseconds from UTC epoch.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.last_update_milli = ProtoField.new("Last Update Milli", "otcmarkets.overnight.retransmission.link.v1.0.lastupdatemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Milliseconds from UTC epoch.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.login_status = ProtoField.new("Login Status", "otcmarkets.overnight.retransmission.link.v1.0.loginstatus", ftypes.UINT8, nil, nil, nil, "Always \"Y\". If it is an invalid userid, system will close socket after 5 seconds without sending back a login response. Field renamed from \"Status\" in the PDF to disambiguate from sibling Status fields.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.message_size = ProtoField.new("Message Size", "otcmarkets.overnight.retransmission.link.v1.0.messagesize", ftypes.UINT16, nil, nil, nil, "Size of message plus header size in bytes")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.message_type = ProtoField.new("Message Type", "otcmarkets.overnight.retransmission.link.v1.0.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.moc_shares_unmatched = ProtoField.new("Moc Shares Unmatched", "otcmarkets.overnight.retransmission.link.v1.0.mocsharesunmatched", ftypes.STRING, nil, nil, nil, "Indicates if any MOC shares are left unmatched.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.next_sequence_number = ProtoField.new("Next Sequence Number", "otcmarkets.overnight.retransmission.link.v1.0.nextsequencenumber", ftypes.UINT32, nil, nil, nil, "Sequence Number that you should use when recovery starts. If set to 0, sequence number will not reset. Only set when Recovery Type is 'S'.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.number_of_messages = ProtoField.new("Number Of Messages", "otcmarkets.overnight.retransmission.link.v1.0.numberofmessages", ftypes.UINT32, nil, nil, nil, "Number of messages requested. -1 to indicate all messages up to date.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.ocio_only_closing_price = ProtoField.new("Ocio Only Closing Price", "otcmarkets.overnight.retransmission.link.v1.0.ocioonlyclosingprice", ftypes.DOUBLE, nil, nil, nil, "The calculated closing price without Day / extended Day orders. The long value represents the price scaled by 1,000,000 (6 decimal places).")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.order_flags = ProtoField.new("Order Flags", "otcmarkets.overnight.retransmission.link.v1.0.orderflags", ftypes.UINT16, nil, nil, nil, "TBD.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.order_id = ProtoField.new("Order Id", "otcmarkets.overnight.retransmission.link.v1.0.orderid", ftypes.STRING, nil, nil, nil, "Day-specific identifier assigned to this order. The Order ID consists of 14 alphanumeric characters; use the first 12 characters and convert them from base-36 to a 64-bit integer.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.password = ProtoField.new("Password", "otcmarkets.overnight.retransmission.link.v1.0.password", ftypes.STRING, nil, nil, nil, "Password assigned by system.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.piggyback_flag = ProtoField.new("Piggyback Flag", "otcmarkets.overnight.retransmission.link.v1.0.piggybackflag", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "15c2-11 \"PiggyBack\" exempt security status flag.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.price = ProtoField.new("Price", "otcmarkets.overnight.retransmission.link.v1.0.price", ftypes.DOUBLE, nil, nil, nil, "The limit order price. The long value represents the price scaled by 1,000,000 (6 decimal places).")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.qib_only_144_a = ProtoField.new("Qib Only 144 A", "otcmarkets.overnight.retransmission.link.v1.0.qibonly144a", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "\"144A QIB Only\" in the PDF. Indicates that the security may only be purchased or sold by Qualified Institutional Buyers (QIBs) or agents acting on behalf of QIBs.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.quantity = ProtoField.new("Quantity", "otcmarkets.overnight.retransmission.link.v1.0.quantity", ftypes.UINT32, nil, nil, nil, "Number of shares being added to the book.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.recovery_start_time_utc = ProtoField.new("Recovery Start Time", "otcmarkets.overnight.retransmission.link.v1.0.recoverystarttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Expected time recovery spin will start.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.recovery_start_time = ProtoField.new("Recovery Start Time", "otcmarkets.overnight.retransmission.link.v1.0.recoverystarttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Expected time recovery spin will start.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.recovery_type = ProtoField.new("Recovery Type", "otcmarkets.overnight.retransmission.link.v1.0.recoverytype", ftypes.UINT8, nil, nil, nil, "Recovery event type.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.remaining_quantity = ProtoField.new("Remaining Quantity", "otcmarkets.overnight.retransmission.link.v1.0.remainingquantity", ftypes.UINT32, nil, nil, nil, "Number of shares remaining after the execution. Will be zero if fully filled.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.reporting_status = ProtoField.new("Reporting Status", "otcmarkets.overnight.retransmission.link.v1.0.reportingstatus", ftypes.STRING, nil, nil, nil, "Reporting status of the security.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.reserved_11 = ProtoField.new("Reserved 11", "otcmarkets.overnight.retransmission.link.v1.0.reserved11", ftypes.UINT16, nil, base.DEC, 0xFFE0, "Reserved.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.reserved_binary_long_8 = ProtoField.new("Reserved Binary Long 8", "otcmarkets.overnight.retransmission.link.v1.0.reservedbinarylong8", ftypes.UINT64, nil, nil, nil, "Reserved.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.retran_via_tcp = ProtoField.new("Retran Via Tcp", "otcmarkets.overnight.retransmission.link.v1.0.retranviatcp", ftypes.UINT8, nil, nil, nil, "\"Y\" - sent back on the same TCP channel.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.retransmission_status = ProtoField.new("Retransmission Status", "otcmarkets.overnight.retransmission.link.v1.0.retransmissionstatus", ftypes.UINT8, nil, nil, nil, "\"Y\" - retransmission will follow as requested. \"N\" - request ignored. Field renamed from \"Status\" in the PDF to disambiguate from sibling Status fields.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.security_action = ProtoField.new("Security Action", "otcmarkets.overnight.retransmission.link.v1.0.securityaction", ftypes.UINT8, nil, nil, nil, "Security action.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.security_flags = ProtoField.new("Security Flags", "otcmarkets.overnight.retransmission.link.v1.0.securityflags", ftypes.STRING, nil, nil, nil, "This flag notes security level attributes and is only included in the Security Message.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.security_id = ProtoField.new("Security Id", "otcmarkets.overnight.retransmission.link.v1.0.securityid", ftypes.UINT32, nil, nil, nil, "Unique security ID issued by OTC Markets.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.security_status = ProtoField.new("Security Status", "otcmarkets.overnight.retransmission.link.v1.0.securitystatus", ftypes.STRING, nil, nil, nil, "Security trading status.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.session_time_utc = ProtoField.new("Session Time", "otcmarkets.overnight.retransmission.link.v1.0.sessiontime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "\"Time\" in the PDF, renamed to disambiguate from the 4-byte midnight \"Time\" field used in other messages. Milliseconds since UTC epoch.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.session_time = ProtoField.new("Session Time", "otcmarkets.overnight.retransmission.link.v1.0.sessiontime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "\"Time\" in the PDF, renamed to disambiguate from the 4-byte midnight \"Time\" field used in other messages. Milliseconds since UTC epoch.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.side_indicator = ProtoField.new("Side Indicator", "otcmarkets.overnight.retransmission.link.v1.0.sideindicator", ftypes.STRING, nil, nil, nil, "\"B\" = Buy Order, \"S\" = Sell Order.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.spin_end_time_milli_utc = ProtoField.new("Spin End Time Milli", "otcmarkets.overnight.retransmission.link.v1.0.spinendtimemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.spin_end_time_milli = ProtoField.new("Spin End Time Milli", "otcmarkets.overnight.retransmission.link.v1.0.spinendtimemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.spin_last_seq_num = ProtoField.new("Spin Last Seq Num", "otcmarkets.overnight.retransmission.link.v1.0.spinlastseqnum", ftypes.UINT32, nil, nil, nil, "Ignore, not used.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.spin_msg_ct = ProtoField.new("Spin Msg Ct", "otcmarkets.overnight.retransmission.link.v1.0.spinmsgct", ftypes.UINT32, nil, nil, nil, "Total messages in spin.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.spin_start_time_milli_utc = ProtoField.new("Spin Start Time Milli", "otcmarkets.overnight.retransmission.link.v1.0.spinstarttimemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.spin_start_time_milli = ProtoField.new("Spin Start Time Milli", "otcmarkets.overnight.retransmission.link.v1.0.spinstarttimemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.spin_status = ProtoField.new("Spin Status", "otcmarkets.overnight.retransmission.link.v1.0.spinstatus", ftypes.UINT8, nil, nil, nil, "\"S\" Start of Spin or \"E\" End of Spin. Field renamed from \"Status\" in the PDF to disambiguate from sibling Status fields.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.spin_type = ProtoField.new("Spin Type", "otcmarkets.overnight.retransmission.link.v1.0.spintype", ftypes.UINT8, nil, nil, nil, "Spin type.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.start_sequence = ProtoField.new("Start Sequence", "otcmarkets.overnight.retransmission.link.v1.0.startsequence", ftypes.UINT32, nil, nil, nil, "Start sequence number.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.symbol = ProtoField.new("Symbol", "otcmarkets.overnight.retransmission.link.v1.0.symbol", ftypes.STRING, nil, nil, nil, "Ticker symbol.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.tier = ProtoField.new("Tier", "otcmarkets.overnight.retransmission.link.v1.0.tier", ftypes.UINT8, nil, nil, nil, "The market tier assigned by OTC Markets Group.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.time = ProtoField.new("Time", "otcmarkets.overnight.retransmission.link.v1.0.time", ftypes.UINT32, nil, nil, nil, "Milliseconds from midnight.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.trading_session = ProtoField.new("Trading Session", "otcmarkets.overnight.retransmission.link.v1.0.tradingsession", ftypes.UINT8, nil, nil, nil, "Trading session indicator.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.unsolicited = ProtoField.new("Unsolicited", "otcmarkets.overnight.retransmission.link.v1.0.unsolicited", ftypes.STRING, nil, nil, nil, "\"Y\" = Unsolicited, \"N\" = Not Unsolicited.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.unsolicited_only_flag = ProtoField.new("Unsolicited Only Flag", "otcmarkets.overnight.retransmission.link.v1.0.unsolicitedonlyflag", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "Indicates if a security may only be quoted Unsolicited.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.user_id = ProtoField.new("User Id", "otcmarkets.overnight.retransmission.link.v1.0.userid", ftypes.STRING, nil, nil, nil, "User id assigned by system.")

-- OtcMarkets Overnight Retransmission Link 1.0 Framing
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.message = ProtoField.new("Message", "otcmarkets.overnight.retransmission.link.v1.0.message", ftypes.STRING, nil, nil, nil, "MoonAts Tcp Recovery Message")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.message_header = ProtoField.new("Message Header", "otcmarkets.overnight.retransmission.link.v1.0.messageheader", ftypes.STRING, nil, nil, nil, "MoonAts Tcp Message Header")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.packet = ProtoField.new("Packet", "otcmarkets.overnight.retransmission.link.v1.0.packet", ftypes.STRING, nil, nil, nil, "MoonAts Tcp Recovery Packet")

-- OtcMarkets Overnight Retransmission 1.0 Application Messages
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.end_of_spin_message = ProtoField.new("End Of Spin Message", "otcmarkets.overnight.retransmission.link.v1.0.endofspinmessage", ftypes.STRING, nil, nil, nil, "Appears within the TCP spin response cycle (between Spin Response 'S' and 'E') and also on the UDP multicast feeds at the daily spin-out. Indicates the end of a spin message cycle.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.enhanced_spin_request_message = ProtoField.new("Enhanced Spin Request Message", "otcmarkets.overnight.retransmission.link.v1.0.enhancedspinrequestmessage", ftypes.STRING, nil, nil, nil, "\"t\". Request an enhanced spin which includes a last-sequence-number marker for syncing real time data.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.enhanced_spin_response_message = ProtoField.new("Enhanced Spin Response Message", "otcmarkets.overnight.retransmission.link.v1.0.enhancedspinresponsemessage", ftypes.STRING, nil, nil, nil, "\"d\". The server will send an Enhanced Spin Response (\"d\") with status Start of Spin (\"S\"). It will then transmit Trading Session, Security, Orders or TOB, etc., followed by another Enhanced Spin Response (\"d\") with status End of Spin (\"E\"). Ignore any Heartbeat messages. Spin messages are always returned to the same TCP socket from where they originated.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "otcmarkets.overnight.retransmission.link.v1.0.heartbeatmessage", ftypes.STRING, nil, nil, nil, "\"h\". After login successful, FI will send a client a heartbeat once every 60 seconds. If there is no heartbeat from client for more than 5 minutes, system will disconnect.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.imbalance_message = ProtoField.new("Imbalance Message", "otcmarkets.overnight.retransmission.link.v1.0.imbalancemessage", ftypes.STRING, nil, nil, nil, "Appears in the TCP spin response payload. Not available in the Overnight TradingSession.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.login_request_message = ProtoField.new("Login Request Message", "otcmarkets.overnight.retransmission.link.v1.0.loginrequestmessage", ftypes.STRING, nil, nil, nil, "\"l\" (lowercase L). Logon message is the first message required to send to the server once a connection is established. At minimum, the firm and user id should be provided.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.login_response_message = ProtoField.new("Login Response Message", "otcmarkets.overnight.retransmission.link.v1.0.loginresponsemessage", ftypes.STRING, nil, nil, nil, "\"a\". The Login Response Message is sent to a client's response to a TCP/IP Login Message. The status field is used to reflect an accepted login or the reason the session was not accepted. If login fails, the TCP/IP connection will be dropped.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.order_add_message = ProtoField.new("Order Add Message", "otcmarkets.overnight.retransmission.link.v1.0.orderaddmessage", ftypes.STRING, nil, nil, nil, "Appears in the TCP spin response payload during DOB replay. Indicates a new order added to the book.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.order_delete_message = ProtoField.new("Order Delete Message", "otcmarkets.overnight.retransmission.link.v1.0.orderdeletemessage", ftypes.STRING, nil, nil, nil, "Appears in the TCP spin response payload during DOB replay. Indicates an existing order has been deleted from the book.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.order_execution_message = ProtoField.new("Order Execution Message", "otcmarkets.overnight.retransmission.link.v1.0.orderexecutionmessage", ftypes.STRING, nil, nil, nil, "Appears in the TCP spin response payload during DOB replay. Published when all or some of the displayed quantity of a previously published order executes at the published price.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.order_execution_with_price_message = ProtoField.new("Order Execution With Price Message", "otcmarkets.overnight.retransmission.link.v1.0.orderexecutionwithpricemessage", ftypes.STRING, nil, nil, nil, "Appears in the TCP spin response payload during DOB replay. Published when all or some of the displayed quantity of a previously published order executes at a price different than the published price.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.order_update_message = ProtoField.new("Order Update Message", "otcmarkets.overnight.retransmission.link.v1.0.orderupdatemessage", ftypes.STRING, nil, nil, nil, "Appears in the TCP spin response payload during DOB replay. Indicates an existing order has been modified.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.retransmission_request_message = ProtoField.new("Retransmission Request Message", "otcmarkets.overnight.retransmission.link.v1.0.retransmissionrequestmessage", ftypes.STRING, nil, nil, nil, "\"r\". Request retransmission of a range of messages.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.retransmission_response_message = ProtoField.new("Retransmission Response Message", "otcmarkets.overnight.retransmission.link.v1.0.retransmissionresponsemessage", ftypes.STRING, nil, nil, nil, "\"b\". Response to a Retransmission Request. The replay server sends a heartbeat message every second. If the server replay response to a request takes too much time, then it is up to the client to either wait for a few heartbeats, or arbitrary time, then disconnect and send another replay request.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.security_message = ProtoField.new("Security Message", "otcmarkets.overnight.retransmission.link.v1.0.securitymessage", ftypes.STRING, nil, nil, nil, "Appears in the TCP spin response payload (and on all UDP channels). Provides basic security attribute information for all OTC equity securities.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.spin_request_message = ProtoField.new("Spin Request Message", "otcmarkets.overnight.retransmission.link.v1.0.spinrequestmessage", ftypes.STRING, nil, nil, nil, "\"s\". Request a refresh spin of state from the server.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.spin_response_message = ProtoField.new("Spin Response Message", "otcmarkets.overnight.retransmission.link.v1.0.spinresponsemessage", ftypes.STRING, nil, nil, nil, "\"c\". The server will send a Spin Response (\"c\") with status Start of Spin (\"S\"). It will then transmit Trading Session, Security, Orders or TOB, etc., followed by another Spin Response (\"c\") with status End of Spin (\"E\"). Ignore any Heartbeat messages. Spin messages are always returned to the same TCP socket from where they originated.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.start_of_spin_message = ProtoField.new("Start Of Spin Message", "otcmarkets.overnight.retransmission.link.v1.0.startofspinmessage", ftypes.STRING, nil, nil, nil, "Appears within the TCP spin response cycle (between Spin Response 'S' and 'E') and also on the UDP multicast feeds at the daily spin-out. Indicates the beginning of a spin message cycle.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.system_recovery_event_message = ProtoField.new("System Recovery Event Message", "otcmarkets.overnight.retransmission.link.v1.0.systemrecoveryeventmessage", ftypes.STRING, nil, nil, nil, "System Recovery event. The first event (type 'S') instructs clients to prepare and reset caches; clients must clean all cached state. A second event (type 'B') indicates recovery begins, after which the system performs a spin for all symbols and open orders.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.top_of_book_message = ProtoField.new("Top Of Book Message", "otcmarkets.overnight.retransmission.link.v1.0.topofbookmessage", ftypes.STRING, nil, nil, nil, "Appears in the TCP spin response payload during TOB replay. Provides best bid and offer aggregated top-of-book.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.trade_message = ProtoField.new("Trade Message", "otcmarkets.overnight.retransmission.link.v1.0.trademessage", ftypes.STRING, nil, nil, nil, "Appears in the TCP spin response payload during DOB replay. Published when non-displayed quantity of a previously published reserve order executes or when an order executes that is less than Min Quote Size and does not currently have an active Order Add message.")
omi_otcmarkets_overnight_retransmission_link_v1_0.fields.trading_session_message = ProtoField.new("Trading Session Message", "otcmarkets.overnight.retransmission.link.v1.0.tradingsessionmessage", ftypes.STRING, nil, nil, nil, "Appears in the TCP spin response payload (and on all UDP channels). Sent at the start of each Overnight OTC IDQS trading session: Order Acceptance at 7:00 PM, Market Open at 8:00 PM, Market Close at 7:45 AM.")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_otcmarkets_overnight_retransmission_link_v1_0.experts.undecoded = ProtoExpert.new("otcmarkets.overnight.retransmission.link.v1.0.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_otcmarkets_overnight_retransmission_link_v1_0.experts.trailing_bytes = ProtoExpert.new("otcmarkets.overnight.retransmission.link.v1.0.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_otcmarkets_overnight_retransmission_link_v1_0.experts.message_size_too_small = ProtoExpert.new("otcmarkets.overnight.retransmission.link.v1.0.messagesizetoosmall", "Message Size too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- OtcMarkets Overnight Retransmission Link 1.0 Formatting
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
otcmarkets_overnight_retransmission_link_v1_0.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- OtcMarkets Overnight Retransmission Link 1.0 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true

-- Register OtcMarkets Overnight Retransmission Link 1.0 Show Options
omi_otcmarkets_overnight_retransmission_link_v1_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_otcmarkets_overnight_retransmission_link_v1_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_otcmarkets_overnight_retransmission_link_v1_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")

omi_otcmarkets_overnight_retransmission_link_v1_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_otcmarkets_overnight_retransmission_link_v1_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_otcmarkets_overnight_retransmission_link_v1_0.prefs.show_application_messages then
    show.application_messages = omi_otcmarkets_overnight_retransmission_link_v1_0.prefs.show_application_messages
  end
  if show.headers ~= omi_otcmarkets_overnight_retransmission_link_v1_0.prefs.show_headers then
    show.headers = omi_otcmarkets_overnight_retransmission_link_v1_0.prefs.show_headers
  end
  if show.structs ~= omi_otcmarkets_overnight_retransmission_link_v1_0.prefs.show_structs then
    show.structs = omi_otcmarkets_overnight_retransmission_link_v1_0.prefs.show_structs
  end
  if otcmarkets_overnight_retransmission_link_v1_0.timestamp_format ~= omi_otcmarkets_overnight_retransmission_link_v1_0.prefs.timestamp_format then
    otcmarkets_overnight_retransmission_link_v1_0.timestamp_format = omi_otcmarkets_overnight_retransmission_link_v1_0.prefs.timestamp_format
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


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- OtcMarkets Overnight Retransmission Link 1.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Ask Price: Best Ask Price. The long value represents the price scaled by 1,000,000 (6 decimal
-- places).

otcmarkets_overnight_retransmission_link_v1_0.ask_price = {}

-- Size: Ask Price
otcmarkets_overnight_retransmission_link_v1_0.ask_price.size = 8

-- Parse: Ask Price
otcmarkets_overnight_retransmission_link_v1_0.ask_price.parse = TvbRange.uint64

-- Display: Ask Price
otcmarkets_overnight_retransmission_link_v1_0.ask_price.display = function(value)
  return "Ask Price: "..value
end

-- Translate: Ask Price
otcmarkets_overnight_retransmission_link_v1_0.ask_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Ask Price
otcmarkets_overnight_retransmission_link_v1_0.ask_price.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.ask_price.size
  local range = buffer(offset, length)
  local raw = otcmarkets_overnight_retransmission_link_v1_0.ask_price.parse(range)
  local value = otcmarkets_overnight_retransmission_link_v1_0.ask_price.translate(raw)
  local display = otcmarkets_overnight_retransmission_link_v1_0.ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.ask_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Volume: Aggregate size at Ask Price.

otcmarkets_overnight_retransmission_link_v1_0.ask_volume = {}

-- Size: Ask Volume
otcmarkets_overnight_retransmission_link_v1_0.ask_volume.size = 4

-- Parse: Ask Volume
otcmarkets_overnight_retransmission_link_v1_0.ask_volume.parse = TvbRange.uint

-- Display: Ask Volume
otcmarkets_overnight_retransmission_link_v1_0.ask_volume.display = function(value)
  return "Ask Volume: "..value
end

-- Dissect: Ask Volume
otcmarkets_overnight_retransmission_link_v1_0.ask_volume.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.ask_volume.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.ask_volume.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.ask_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.ask_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Asset Class: Asset class.

otcmarkets_overnight_retransmission_link_v1_0.asset_class = {}

-- Size: Asset Class
otcmarkets_overnight_retransmission_link_v1_0.asset_class.size = 1

-- Parse: Asset Class
otcmarkets_overnight_retransmission_link_v1_0.asset_class.parse = TvbRange.uint

-- Display: Asset Class
otcmarkets_overnight_retransmission_link_v1_0.asset_class.labels = {
  [1] = "Asset Class: Equity (1)",
  [2] = "Asset Class: Fixed Income (2)",
}

otcmarkets_overnight_retransmission_link_v1_0.asset_class.display = function(value)
  return otcmarkets_overnight_retransmission_link_v1_0.asset_class.labels[value] or "Asset Class: Unknown("..value..")"
end

-- Dissect: Asset Class
otcmarkets_overnight_retransmission_link_v1_0.asset_class.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.asset_class.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.asset_class.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.asset_class.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.asset_class, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price: Best Bid Price. The long value represents the price scaled by 1,000,000 (6 decimal
-- places).

otcmarkets_overnight_retransmission_link_v1_0.bid_price = {}

-- Size: Bid Price
otcmarkets_overnight_retransmission_link_v1_0.bid_price.size = 8

-- Parse: Bid Price
otcmarkets_overnight_retransmission_link_v1_0.bid_price.parse = TvbRange.uint64

-- Display: Bid Price
otcmarkets_overnight_retransmission_link_v1_0.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Translate: Bid Price
otcmarkets_overnight_retransmission_link_v1_0.bid_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Bid Price
otcmarkets_overnight_retransmission_link_v1_0.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.bid_price.size
  local range = buffer(offset, length)
  local raw = otcmarkets_overnight_retransmission_link_v1_0.bid_price.parse(range)
  local value = otcmarkets_overnight_retransmission_link_v1_0.bid_price.translate(raw)
  local display = otcmarkets_overnight_retransmission_link_v1_0.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Volume: Aggregate size at Bid Price.

otcmarkets_overnight_retransmission_link_v1_0.bid_volume = {}

-- Size: Bid Volume
otcmarkets_overnight_retransmission_link_v1_0.bid_volume.size = 4

-- Parse: Bid Volume
otcmarkets_overnight_retransmission_link_v1_0.bid_volume.parse = TvbRange.uint

-- Display: Bid Volume
otcmarkets_overnight_retransmission_link_v1_0.bid_volume.display = function(value)
  return "Bid Volume: "..value
end

-- Dissect: Bid Volume
otcmarkets_overnight_retransmission_link_v1_0.bid_volume.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.bid_volume.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.bid_volume.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.bid_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.bid_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Identifier: Optional client identifier.

otcmarkets_overnight_retransmission_link_v1_0.client_identifier = {}

-- Size: Client Identifier
otcmarkets_overnight_retransmission_link_v1_0.client_identifier.size = 4

-- Parse: Client Identifier
otcmarkets_overnight_retransmission_link_v1_0.client_identifier.parse = TvbRange.uint

-- Display: Client Identifier
otcmarkets_overnight_retransmission_link_v1_0.client_identifier.display = function(value)
  return "Client Identifier: "..value
end

-- Dissect: Client Identifier
otcmarkets_overnight_retransmission_link_v1_0.client_identifier.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.client_identifier.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.client_identifier.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.client_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.client_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Inside Closing Price: The calculated closing price without Day / extended Day orders,
-- bounded by the inside. The long value represents the price scaled by 1,000,000 (6 decimal
-- places).

otcmarkets_overnight_retransmission_link_v1_0.current_inside_closing_price = {}

-- Size: Current Inside Closing Price
otcmarkets_overnight_retransmission_link_v1_0.current_inside_closing_price.size = 8

-- Parse: Current Inside Closing Price
otcmarkets_overnight_retransmission_link_v1_0.current_inside_closing_price.parse = TvbRange.uint64

-- Display: Current Inside Closing Price
otcmarkets_overnight_retransmission_link_v1_0.current_inside_closing_price.display = function(value)
  return "Current Inside Closing Price: "..value
end

-- Translate: Current Inside Closing Price
otcmarkets_overnight_retransmission_link_v1_0.current_inside_closing_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Current Inside Closing Price
otcmarkets_overnight_retransmission_link_v1_0.current_inside_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.current_inside_closing_price.size
  local range = buffer(offset, length)
  local raw = otcmarkets_overnight_retransmission_link_v1_0.current_inside_closing_price.parse(range)
  local value = otcmarkets_overnight_retransmission_link_v1_0.current_inside_closing_price.translate(raw)
  local display = otcmarkets_overnight_retransmission_link_v1_0.current_inside_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.current_inside_closing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Inside Imbalance Quantity: Number of marketable OC and IO shares that would be left
-- unmatched at the Current Inside Closing Price.

otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_quantity = {}

-- Size: Current Inside Imbalance Quantity
otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_quantity.size = 4

-- Parse: Current Inside Imbalance Quantity
otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_quantity.parse = TvbRange.uint

-- Display: Current Inside Imbalance Quantity
otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_quantity.display = function(value)
  return "Current Inside Imbalance Quantity: "..value
end

-- Dissect: Current Inside Imbalance Quantity
otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_quantity.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_quantity.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_quantity.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.current_inside_imbalance_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Inside Imbalance Side: Buy or sell side of the Current Inside Imbalance Quantity.

otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_side = {}

-- Size: Current Inside Imbalance Side
otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_side.size = 1

-- Parse: Current Inside Imbalance Side
otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_side.parse = TvbRange.string

-- Display: Current Inside Imbalance Side
otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_side.labels = {
  ["B"] = "Current Inside Imbalance Side: Buy Side (B)",
  ["S"] = "Current Inside Imbalance Side: Sell Side (S)",
  ["N"] = "Current Inside Imbalance Side: No Imbalance (N)",
  ["O"] = "Current Inside Imbalance Side: No Marketable Orders (O)",
}

otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_side.display = function(value)
  return otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_side.labels[value] or "Current Inside Imbalance Side: Unknown("..value..")"
end

-- Dissect: Current Inside Imbalance Side
otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_side.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_side.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_side.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.current_inside_imbalance_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Inside Paired Shares: Number of OC and IO shares that would be matched at the Current
-- Inside Closing Price.

otcmarkets_overnight_retransmission_link_v1_0.current_inside_paired_shares = {}

-- Size: Current Inside Paired Shares
otcmarkets_overnight_retransmission_link_v1_0.current_inside_paired_shares.size = 4

-- Parse: Current Inside Paired Shares
otcmarkets_overnight_retransmission_link_v1_0.current_inside_paired_shares.parse = TvbRange.uint

-- Display: Current Inside Paired Shares
otcmarkets_overnight_retransmission_link_v1_0.current_inside_paired_shares.display = function(value)
  return "Current Inside Paired Shares: "..value
end

-- Dissect: Current Inside Paired Shares
otcmarkets_overnight_retransmission_link_v1_0.current_inside_paired_shares.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.current_inside_paired_shares.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.current_inside_paired_shares.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.current_inside_paired_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.current_inside_paired_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Deprecated: Deprecated.

otcmarkets_overnight_retransmission_link_v1_0.deprecated = {}

-- Size: Deprecated
otcmarkets_overnight_retransmission_link_v1_0.deprecated.size = 4

-- Parse: Deprecated
otcmarkets_overnight_retransmission_link_v1_0.deprecated.parse = TvbRange.uint

-- Display: Deprecated
otcmarkets_overnight_retransmission_link_v1_0.deprecated.display = function(value)
  return "Deprecated: "..value
end

-- Dissect: Deprecated
otcmarkets_overnight_retransmission_link_v1_0.deprecated.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.deprecated.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.deprecated.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.deprecated.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.deprecated, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Enhanced Spin Status: "S" Start of Spin or "E" End of Spin. Field renamed from "Status" in the
-- PDF to disambiguate from sibling Status fields.

otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_status = {}

-- Size: Enhanced Spin Status
otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_status.size = 1

-- Parse: Enhanced Spin Status
otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_status.parse = TvbRange.uint

-- Display: Enhanced Spin Status
otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_status.labels = {
  [83] = "Enhanced Spin Status: Start Of Spin (83)",
  [69] = "Enhanced Spin Status: End Of Spin (69)",
}

otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_status.display = function(value)
  return otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_status.labels[value] or "Enhanced Spin Status: Unknown("..value..")"
end

-- Dissect: Enhanced Spin Status
otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_status.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_status.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_status.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.enhanced_spin_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Quantity: Number of shares executed.

otcmarkets_overnight_retransmission_link_v1_0.executed_quantity = {}

-- Size: Executed Quantity
otcmarkets_overnight_retransmission_link_v1_0.executed_quantity.size = 4

-- Parse: Executed Quantity
otcmarkets_overnight_retransmission_link_v1_0.executed_quantity.parse = TvbRange.uint

-- Display: Executed Quantity
otcmarkets_overnight_retransmission_link_v1_0.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
otcmarkets_overnight_retransmission_link_v1_0.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.executed_quantity.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.executed_quantity.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Id: System generated day-unique execution identifier of this execution.

otcmarkets_overnight_retransmission_link_v1_0.execution_id = {}

-- Size: Execution Id
otcmarkets_overnight_retransmission_link_v1_0.execution_id.size = 8

-- Parse: Execution Id
otcmarkets_overnight_retransmission_link_v1_0.execution_id.parse = TvbRange.uint64

-- Display: Execution Id
otcmarkets_overnight_retransmission_link_v1_0.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
otcmarkets_overnight_retransmission_link_v1_0.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.execution_id.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.execution_id.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Firm Id: Firm's MPID.

otcmarkets_overnight_retransmission_link_v1_0.firm_id = {}

-- Size: Firm Id
otcmarkets_overnight_retransmission_link_v1_0.firm_id.size = 4

-- Parse: Firm Id
otcmarkets_overnight_retransmission_link_v1_0.firm_id.parse = TvbRange.string

-- Display: Firm Id
otcmarkets_overnight_retransmission_link_v1_0.firm_id.display = function(value)
  return "Firm Id: "..value
end

-- Dissect: Firm Id
otcmarkets_overnight_retransmission_link_v1_0.firm_id.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.firm_id.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.firm_id.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.firm_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.firm_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Full Closing Price: The calculated closing price. The long value represents the price scaled by
-- 1,000,000 (6 decimal places).

otcmarkets_overnight_retransmission_link_v1_0.full_closing_price = {}

-- Size: Full Closing Price
otcmarkets_overnight_retransmission_link_v1_0.full_closing_price.size = 8

-- Parse: Full Closing Price
otcmarkets_overnight_retransmission_link_v1_0.full_closing_price.parse = TvbRange.uint64

-- Display: Full Closing Price
otcmarkets_overnight_retransmission_link_v1_0.full_closing_price.display = function(value)
  return "Full Closing Price: "..value
end

-- Translate: Full Closing Price
otcmarkets_overnight_retransmission_link_v1_0.full_closing_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Full Closing Price
otcmarkets_overnight_retransmission_link_v1_0.full_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.full_closing_price.size
  local range = buffer(offset, length)
  local raw = otcmarkets_overnight_retransmission_link_v1_0.full_closing_price.parse(range)
  local value = otcmarkets_overnight_retransmission_link_v1_0.full_closing_price.translate(raw)
  local display = otcmarkets_overnight_retransmission_link_v1_0.full_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.full_closing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Seq Num: Snapshot last sequence number to sync up with real time data. Start processing real
-- time data from LastSeqNum + 1.

otcmarkets_overnight_retransmission_link_v1_0.last_seq_num = {}

-- Size: Last Seq Num
otcmarkets_overnight_retransmission_link_v1_0.last_seq_num.size = 4

-- Parse: Last Seq Num
otcmarkets_overnight_retransmission_link_v1_0.last_seq_num.parse = TvbRange.uint

-- Display: Last Seq Num
otcmarkets_overnight_retransmission_link_v1_0.last_seq_num.display = function(value)
  return "Last Seq Num: "..value
end

-- Dissect: Last Seq Num
otcmarkets_overnight_retransmission_link_v1_0.last_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.last_seq_num.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.last_seq_num.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.last_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.last_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Update Milli: Milliseconds from UTC epoch.

otcmarkets_overnight_retransmission_link_v1_0.last_update_milli = {}

-- Size: Last Update Milli
otcmarkets_overnight_retransmission_link_v1_0.last_update_milli.size = 8

-- Parse: Last Update Milli
otcmarkets_overnight_retransmission_link_v1_0.last_update_milli.parse = TvbRange.uint64

-- Dissect: Last Update Milli
otcmarkets_overnight_retransmission_link_v1_0.last_update_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.last_update_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.last_update_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_overnight_retransmission_link_v1_0.fields.last_update_milli
  if otcmarkets_overnight_retransmission_link_v1_0.timestamp_format == 3 then field = omi_otcmarkets_overnight_retransmission_link_v1_0.fields.last_update_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Login Status: Always "Y". If it is an invalid userid, system will close socket after 5 seconds
-- without sending back a login response. Field renamed from "Status" in the PDF to disambiguate
-- from sibling Status fields.

otcmarkets_overnight_retransmission_link_v1_0.login_status = {}

-- Size: Login Status
otcmarkets_overnight_retransmission_link_v1_0.login_status.size = 1

-- Parse: Login Status
otcmarkets_overnight_retransmission_link_v1_0.login_status.parse = TvbRange.uint

-- Display: Login Status
otcmarkets_overnight_retransmission_link_v1_0.login_status.labels = {
  [89] = "Login Status: Accepted (89)",
}

otcmarkets_overnight_retransmission_link_v1_0.login_status.display = function(value)
  return otcmarkets_overnight_retransmission_link_v1_0.login_status.labels[value] or "Login Status: Unknown("..value..")"
end

-- Dissect: Login Status
otcmarkets_overnight_retransmission_link_v1_0.login_status.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.login_status.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.login_status.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.login_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.login_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Size: Size of message plus header size in bytes

otcmarkets_overnight_retransmission_link_v1_0.message_size = {}

-- Size: Message Size
otcmarkets_overnight_retransmission_link_v1_0.message_size.size = 2

-- Parse: Message Size
otcmarkets_overnight_retransmission_link_v1_0.message_size.parse = TvbRange.uint

-- Display: Message Size
otcmarkets_overnight_retransmission_link_v1_0.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
otcmarkets_overnight_retransmission_link_v1_0.message_size.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.message_size.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.message_size.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.message_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

otcmarkets_overnight_retransmission_link_v1_0.message_type = {}

-- Size: Message Type
otcmarkets_overnight_retransmission_link_v1_0.message_type.size = 1

-- Parse: Message Type
otcmarkets_overnight_retransmission_link_v1_0.message_type.parse = TvbRange.uint

-- Display: Message Type
otcmarkets_overnight_retransmission_link_v1_0.message_type.labels = {
  [11] = "Message Type: Start Of Spin Message (11)",
  [12] = "Message Type: End Of Spin Message (12)",
  [20] = "Message Type: Trading Session Message (20)",
  [9] = "Message Type: Security Message (9)",
  [21] = "Message Type: Order Add Message (21)",
  [22] = "Message Type: Order Update Message (22)",
  [23] = "Message Type: Order Delete Message (23)",
  [24] = "Message Type: Order Execution Message (24)",
  [25] = "Message Type: Order Execution With Price Message (25)",
  [26] = "Message Type: Trade Message (26)",
  [27] = "Message Type: Top Of Book Message (27)",
  [28] = "Message Type: Imbalance Message (28)",
  [74] = "Message Type: System Recovery Event Message (74)",
  [108] = "Message Type: Login Request Message (108)",
  [97] = "Message Type: Login Response Message (97)",
  [114] = "Message Type: Retransmission Request Message (114)",
  [98] = "Message Type: Retransmission Response Message (98)",
  [115] = "Message Type: Spin Request Message (115)",
  [99] = "Message Type: Spin Response Message (99)",
  [116] = "Message Type: Enhanced Spin Request Message (116)",
  [100] = "Message Type: Enhanced Spin Response Message (100)",
  [104] = "Message Type: Heartbeat Message (104)",
}

otcmarkets_overnight_retransmission_link_v1_0.message_type.display = function(value)
  return otcmarkets_overnight_retransmission_link_v1_0.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
otcmarkets_overnight_retransmission_link_v1_0.message_type.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.message_type.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.message_type.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Moc Shares Unmatched: Indicates if any MOC shares are left unmatched.

otcmarkets_overnight_retransmission_link_v1_0.moc_shares_unmatched = {}

-- Size: Moc Shares Unmatched
otcmarkets_overnight_retransmission_link_v1_0.moc_shares_unmatched.size = 1

-- Parse: Moc Shares Unmatched
otcmarkets_overnight_retransmission_link_v1_0.moc_shares_unmatched.parse = TvbRange.string

-- Display: Moc Shares Unmatched
otcmarkets_overnight_retransmission_link_v1_0.moc_shares_unmatched.labels = {
  ["B"] = "Moc Shares Unmatched: Buy Moc Not Matched (B)",
  ["S"] = "Moc Shares Unmatched: Sell Moc Not Matched (S)",
  ["O"] = "Moc Shares Unmatched: No Moc Unmatched (O)",
}

otcmarkets_overnight_retransmission_link_v1_0.moc_shares_unmatched.display = function(value)
  return otcmarkets_overnight_retransmission_link_v1_0.moc_shares_unmatched.labels[value] or "Moc Shares Unmatched: Unknown("..value..")"
end

-- Dissect: Moc Shares Unmatched
otcmarkets_overnight_retransmission_link_v1_0.moc_shares_unmatched.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.moc_shares_unmatched.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.moc_shares_unmatched.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.moc_shares_unmatched.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.moc_shares_unmatched, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Next Sequence Number: Sequence Number that you should use when recovery starts. If set to 0,
-- sequence number will not reset. Only set when Recovery Type is 'S'.

otcmarkets_overnight_retransmission_link_v1_0.next_sequence_number = {}

-- Size: Next Sequence Number
otcmarkets_overnight_retransmission_link_v1_0.next_sequence_number.size = 4

-- Parse: Next Sequence Number
otcmarkets_overnight_retransmission_link_v1_0.next_sequence_number.parse = TvbRange.uint

-- Display: Next Sequence Number
otcmarkets_overnight_retransmission_link_v1_0.next_sequence_number.display = function(value)
  return "Next Sequence Number: "..value
end

-- Dissect: Next Sequence Number
otcmarkets_overnight_retransmission_link_v1_0.next_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.next_sequence_number.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.next_sequence_number.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.next_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.next_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Messages: Number of messages requested. -1 to indicate all messages up to date.

otcmarkets_overnight_retransmission_link_v1_0.number_of_messages = {}

-- Size: Number Of Messages
otcmarkets_overnight_retransmission_link_v1_0.number_of_messages.size = 4

-- Parse: Number Of Messages
otcmarkets_overnight_retransmission_link_v1_0.number_of_messages.parse = TvbRange.uint

-- Display: Number Of Messages
otcmarkets_overnight_retransmission_link_v1_0.number_of_messages.display = function(value)
  return "Number Of Messages: "..value
end

-- Dissect: Number Of Messages
otcmarkets_overnight_retransmission_link_v1_0.number_of_messages.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.number_of_messages.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.number_of_messages.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.number_of_messages.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.number_of_messages, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ocio Only Closing Price: The calculated closing price without Day / extended Day orders. The long
-- value represents the price scaled by 1,000,000 (6 decimal places).

otcmarkets_overnight_retransmission_link_v1_0.ocio_only_closing_price = {}

-- Size: Ocio Only Closing Price
otcmarkets_overnight_retransmission_link_v1_0.ocio_only_closing_price.size = 8

-- Parse: Ocio Only Closing Price
otcmarkets_overnight_retransmission_link_v1_0.ocio_only_closing_price.parse = TvbRange.uint64

-- Display: Ocio Only Closing Price
otcmarkets_overnight_retransmission_link_v1_0.ocio_only_closing_price.display = function(value)
  return "Ocio Only Closing Price: "..value
end

-- Translate: Ocio Only Closing Price
otcmarkets_overnight_retransmission_link_v1_0.ocio_only_closing_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Ocio Only Closing Price
otcmarkets_overnight_retransmission_link_v1_0.ocio_only_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.ocio_only_closing_price.size
  local range = buffer(offset, length)
  local raw = otcmarkets_overnight_retransmission_link_v1_0.ocio_only_closing_price.parse(range)
  local value = otcmarkets_overnight_retransmission_link_v1_0.ocio_only_closing_price.translate(raw)
  local display = otcmarkets_overnight_retransmission_link_v1_0.ocio_only_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.ocio_only_closing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Flags: TBD.

otcmarkets_overnight_retransmission_link_v1_0.order_flags = {}

-- Size: Order Flags
otcmarkets_overnight_retransmission_link_v1_0.order_flags.size = 2

-- Parse: Order Flags
otcmarkets_overnight_retransmission_link_v1_0.order_flags.parse = TvbRange.uint

-- Display: Order Flags
otcmarkets_overnight_retransmission_link_v1_0.order_flags.display = function(value)
  return "Order Flags: "..value
end

-- Dissect: Order Flags
otcmarkets_overnight_retransmission_link_v1_0.order_flags.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.order_flags.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.order_flags.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.order_flags.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.order_flags, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Day-specific identifier assigned to this order. The Order ID consists of 14
-- alphanumeric characters; use the first 12 characters and convert them from base-36 to a 64-bit
-- integer.

otcmarkets_overnight_retransmission_link_v1_0.order_id = {}

-- Size: Order Id
otcmarkets_overnight_retransmission_link_v1_0.order_id.size = 14

-- Parse: Order Id
otcmarkets_overnight_retransmission_link_v1_0.order_id.parse = TvbRange.string

-- Display: Order Id
otcmarkets_overnight_retransmission_link_v1_0.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
otcmarkets_overnight_retransmission_link_v1_0.order_id.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.order_id.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.order_id.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Password assigned by system.

otcmarkets_overnight_retransmission_link_v1_0.password = {}

-- Size: Password
otcmarkets_overnight_retransmission_link_v1_0.password.size = 16

-- Parse: Password
otcmarkets_overnight_retransmission_link_v1_0.password.parse = TvbRange.string

-- Display: Password
otcmarkets_overnight_retransmission_link_v1_0.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
otcmarkets_overnight_retransmission_link_v1_0.password.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.password.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.password.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: The limit order price. The long value represents the price scaled by 1,000,000 (6 decimal
-- places).

otcmarkets_overnight_retransmission_link_v1_0.price = {}

-- Size: Price
otcmarkets_overnight_retransmission_link_v1_0.price.size = 8

-- Parse: Price
otcmarkets_overnight_retransmission_link_v1_0.price.parse = TvbRange.uint64

-- Display: Price
otcmarkets_overnight_retransmission_link_v1_0.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
otcmarkets_overnight_retransmission_link_v1_0.price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Price
otcmarkets_overnight_retransmission_link_v1_0.price.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.price.size
  local range = buffer(offset, length)
  local raw = otcmarkets_overnight_retransmission_link_v1_0.price.parse(range)
  local value = otcmarkets_overnight_retransmission_link_v1_0.price.translate(raw)
  local display = otcmarkets_overnight_retransmission_link_v1_0.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Number of shares being added to the book.

otcmarkets_overnight_retransmission_link_v1_0.quantity = {}

-- Size: Quantity
otcmarkets_overnight_retransmission_link_v1_0.quantity.size = 4

-- Parse: Quantity
otcmarkets_overnight_retransmission_link_v1_0.quantity.parse = TvbRange.uint

-- Display: Quantity
otcmarkets_overnight_retransmission_link_v1_0.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
otcmarkets_overnight_retransmission_link_v1_0.quantity.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.quantity.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.quantity.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Recovery Start Time: Expected time recovery spin will start.

otcmarkets_overnight_retransmission_link_v1_0.recovery_start_time = {}

-- Size: Recovery Start Time
otcmarkets_overnight_retransmission_link_v1_0.recovery_start_time.size = 8

-- Parse: Recovery Start Time
otcmarkets_overnight_retransmission_link_v1_0.recovery_start_time.parse = TvbRange.uint64

-- Dissect: Recovery Start Time
otcmarkets_overnight_retransmission_link_v1_0.recovery_start_time.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.recovery_start_time.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.recovery_start_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_overnight_retransmission_link_v1_0.fields.recovery_start_time
  if otcmarkets_overnight_retransmission_link_v1_0.timestamp_format == 3 then field = omi_otcmarkets_overnight_retransmission_link_v1_0.fields.recovery_start_time_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Recovery Type: Recovery event type.

otcmarkets_overnight_retransmission_link_v1_0.recovery_type = {}

-- Size: Recovery Type
otcmarkets_overnight_retransmission_link_v1_0.recovery_type.size = 1

-- Parse: Recovery Type
otcmarkets_overnight_retransmission_link_v1_0.recovery_type.parse = TvbRange.uint

-- Display: Recovery Type
otcmarkets_overnight_retransmission_link_v1_0.recovery_type.labels = {
  [83] = "Recovery Type: Scheduling Start (83)",
  [66] = "Recovery Type: Recovery Begins (66)",
}

otcmarkets_overnight_retransmission_link_v1_0.recovery_type.display = function(value)
  return otcmarkets_overnight_retransmission_link_v1_0.recovery_type.labels[value] or "Recovery Type: Unknown("..value..")"
end

-- Dissect: Recovery Type
otcmarkets_overnight_retransmission_link_v1_0.recovery_type.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.recovery_type.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.recovery_type.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.recovery_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.recovery_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Remaining Quantity: Number of shares remaining after the execution. Will be zero if fully filled.

otcmarkets_overnight_retransmission_link_v1_0.remaining_quantity = {}

-- Size: Remaining Quantity
otcmarkets_overnight_retransmission_link_v1_0.remaining_quantity.size = 4

-- Parse: Remaining Quantity
otcmarkets_overnight_retransmission_link_v1_0.remaining_quantity.parse = TvbRange.uint

-- Display: Remaining Quantity
otcmarkets_overnight_retransmission_link_v1_0.remaining_quantity.display = function(value)
  return "Remaining Quantity: "..value
end

-- Dissect: Remaining Quantity
otcmarkets_overnight_retransmission_link_v1_0.remaining_quantity.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.remaining_quantity.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.remaining_quantity.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.remaining_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.remaining_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reporting Status: Reporting status of the security.

otcmarkets_overnight_retransmission_link_v1_0.reporting_status = {}

-- Size: Reporting Status
otcmarkets_overnight_retransmission_link_v1_0.reporting_status.size = 1

-- Parse: Reporting Status
otcmarkets_overnight_retransmission_link_v1_0.reporting_status.parse = TvbRange.string

-- Display: Reporting Status
otcmarkets_overnight_retransmission_link_v1_0.reporting_status.labels = {
  ["A"] = "Reporting Status: Alternative Reporting Standard (A)",
  ["B"] = "Reporting Status: Bank Thrift (B)",
  ["F"] = "Reporting Status: Sec Reporting (F)",
  ["G"] = "Reporting Status: International Reporting (G)",
  ["I"] = "Reporting Status: Insurance Company (I)",
  ["N"] = "Reporting Status: No Reporting (N)",
  ["O"] = "Reporting Status: Other Reporting Standard (O)",
  ["R"] = "Reporting Status: Finra Reporting (R)",
  ["V"] = "Reporting Status: Sec Reporting Investment Company (V)",
  ["W"] = "Reporting Status: Sec Reporting Reg A (W)",
}

otcmarkets_overnight_retransmission_link_v1_0.reporting_status.display = function(value)
  return otcmarkets_overnight_retransmission_link_v1_0.reporting_status.labels[value] or "Reporting Status: Unknown("..value..")"
end

-- Dissect: Reporting Status
otcmarkets_overnight_retransmission_link_v1_0.reporting_status.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.reporting_status.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.reporting_status.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.reporting_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.reporting_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved Binary Long 8: Reserved.

otcmarkets_overnight_retransmission_link_v1_0.reserved_binary_long_8 = {}

-- Size: Reserved Binary Long 8
otcmarkets_overnight_retransmission_link_v1_0.reserved_binary_long_8.size = 8

-- Parse: Reserved Binary Long 8
otcmarkets_overnight_retransmission_link_v1_0.reserved_binary_long_8.parse = TvbRange.uint64

-- Display: Reserved Binary Long 8
otcmarkets_overnight_retransmission_link_v1_0.reserved_binary_long_8.display = function(value)
  return "Reserved Binary Long 8: "..value
end

-- Dissect: Reserved Binary Long 8
otcmarkets_overnight_retransmission_link_v1_0.reserved_binary_long_8.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.reserved_binary_long_8.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.reserved_binary_long_8.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.reserved_binary_long_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.reserved_binary_long_8, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Retran Via Tcp: "Y" - sent back on the same TCP channel.

otcmarkets_overnight_retransmission_link_v1_0.retran_via_tcp = {}

-- Size: Retran Via Tcp
otcmarkets_overnight_retransmission_link_v1_0.retran_via_tcp.size = 1

-- Parse: Retran Via Tcp
otcmarkets_overnight_retransmission_link_v1_0.retran_via_tcp.parse = TvbRange.uint

-- Display: Retran Via Tcp
otcmarkets_overnight_retransmission_link_v1_0.retran_via_tcp.labels = {
  [89] = "Retran Via Tcp: Same Tcp Channel (89)",
}

otcmarkets_overnight_retransmission_link_v1_0.retran_via_tcp.display = function(value)
  return otcmarkets_overnight_retransmission_link_v1_0.retran_via_tcp.labels[value] or "Retran Via Tcp: Unknown("..value..")"
end

-- Dissect: Retran Via Tcp
otcmarkets_overnight_retransmission_link_v1_0.retran_via_tcp.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.retran_via_tcp.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.retran_via_tcp.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.retran_via_tcp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.retran_via_tcp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Retransmission Status: "Y" - retransmission will follow as requested. "N" - request ignored.
-- Field renamed from "Status" in the PDF to disambiguate from sibling Status fields.

otcmarkets_overnight_retransmission_link_v1_0.retransmission_status = {}

-- Size: Retransmission Status
otcmarkets_overnight_retransmission_link_v1_0.retransmission_status.size = 1

-- Parse: Retransmission Status
otcmarkets_overnight_retransmission_link_v1_0.retransmission_status.parse = TvbRange.uint

-- Display: Retransmission Status
otcmarkets_overnight_retransmission_link_v1_0.retransmission_status.labels = {
  [89] = "Retransmission Status: Will Follow (89)",
  [78] = "Retransmission Status: Request Ignored (78)",
}

otcmarkets_overnight_retransmission_link_v1_0.retransmission_status.display = function(value)
  return otcmarkets_overnight_retransmission_link_v1_0.retransmission_status.labels[value] or "Retransmission Status: Unknown("..value..")"
end

-- Dissect: Retransmission Status
otcmarkets_overnight_retransmission_link_v1_0.retransmission_status.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.retransmission_status.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.retransmission_status.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.retransmission_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.retransmission_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Action: Security action.

otcmarkets_overnight_retransmission_link_v1_0.security_action = {}

-- Size: Security Action
otcmarkets_overnight_retransmission_link_v1_0.security_action.size = 1

-- Parse: Security Action
otcmarkets_overnight_retransmission_link_v1_0.security_action.parse = TvbRange.uint

-- Display: Security Action
otcmarkets_overnight_retransmission_link_v1_0.security_action.labels = {
  [1] = "Security Action: Update (1)",
  [2] = "Security Action: Add (2)",
  [3] = "Security Action: Delete (3)",
  [4] = "Security Action: Spin (4)",
}

otcmarkets_overnight_retransmission_link_v1_0.security_action.display = function(value)
  return otcmarkets_overnight_retransmission_link_v1_0.security_action.labels[value] or "Security Action: Unknown("..value..")"
end

-- Dissect: Security Action
otcmarkets_overnight_retransmission_link_v1_0.security_action.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.security_action.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.security_action.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.security_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.security_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Id: Unique security ID issued by OTC Markets.

otcmarkets_overnight_retransmission_link_v1_0.security_id = {}

-- Size: Security Id
otcmarkets_overnight_retransmission_link_v1_0.security_id.size = 4

-- Parse: Security Id
otcmarkets_overnight_retransmission_link_v1_0.security_id.parse = TvbRange.uint

-- Display: Security Id
otcmarkets_overnight_retransmission_link_v1_0.security_id.display = function(value)
  return "Security Id: "..value
end

-- Dissect: Security Id
otcmarkets_overnight_retransmission_link_v1_0.security_id.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.security_id.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.security_id.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Status: Security trading status.

otcmarkets_overnight_retransmission_link_v1_0.security_status = {}

-- Size: Security Status
otcmarkets_overnight_retransmission_link_v1_0.security_status.size = 1

-- Parse: Security Status
otcmarkets_overnight_retransmission_link_v1_0.security_status.parse = TvbRange.string

-- Display: Security Status
otcmarkets_overnight_retransmission_link_v1_0.security_status.labels = {
  ["A"] = "Security Status: Active (A)",
  ["Q"] = "Security Status: Quote Only (Q)",
  ["S"] = "Security Status: Suspended (S)",
  ["H"] = "Security Status: Halted (H)",
  ["I"] = "Security Status: Internal Halt (I)",
  ["R"] = "Security Status: Revoked (R)",
  ["D"] = "Security Status: Deleted (D)",
  ["X"] = "Security Status: Removed From Idqs (X)",
}

otcmarkets_overnight_retransmission_link_v1_0.security_status.display = function(value)
  return otcmarkets_overnight_retransmission_link_v1_0.security_status.labels[value] or "Security Status: Unknown("..value..")"
end

-- Dissect: Security Status
otcmarkets_overnight_retransmission_link_v1_0.security_status.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.security_status.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.security_status.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.security_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Time: "Time" in the PDF, renamed to disambiguate from the 4-byte midnight "Time" field
-- used in other messages. Milliseconds since UTC epoch.

otcmarkets_overnight_retransmission_link_v1_0.session_time = {}

-- Size: Session Time
otcmarkets_overnight_retransmission_link_v1_0.session_time.size = 8

-- Parse: Session Time
otcmarkets_overnight_retransmission_link_v1_0.session_time.parse = TvbRange.uint64

-- Dissect: Session Time
otcmarkets_overnight_retransmission_link_v1_0.session_time.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.session_time.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.session_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_overnight_retransmission_link_v1_0.fields.session_time
  if otcmarkets_overnight_retransmission_link_v1_0.timestamp_format == 3 then field = omi_otcmarkets_overnight_retransmission_link_v1_0.fields.session_time_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Side Indicator: "B" = Buy Order, "S" = Sell Order.

otcmarkets_overnight_retransmission_link_v1_0.side_indicator = {}

-- Size: Side Indicator
otcmarkets_overnight_retransmission_link_v1_0.side_indicator.size = 1

-- Parse: Side Indicator
otcmarkets_overnight_retransmission_link_v1_0.side_indicator.parse = TvbRange.string

-- Display: Side Indicator
otcmarkets_overnight_retransmission_link_v1_0.side_indicator.labels = {
  ["B"] = "Side Indicator: Buy Order (B)",
  ["S"] = "Side Indicator: Sell Order (S)",
}

otcmarkets_overnight_retransmission_link_v1_0.side_indicator.display = function(value)
  return otcmarkets_overnight_retransmission_link_v1_0.side_indicator.labels[value] or "Side Indicator: Unknown("..value..")"
end

-- Dissect: Side Indicator
otcmarkets_overnight_retransmission_link_v1_0.side_indicator.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.side_indicator.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.side_indicator.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.side_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.side_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spin End Time Milli: Milliseconds since UTC epoch.

otcmarkets_overnight_retransmission_link_v1_0.spin_end_time_milli = {}

-- Size: Spin End Time Milli
otcmarkets_overnight_retransmission_link_v1_0.spin_end_time_milli.size = 8

-- Parse: Spin End Time Milli
otcmarkets_overnight_retransmission_link_v1_0.spin_end_time_milli.parse = TvbRange.uint64

-- Dissect: Spin End Time Milli
otcmarkets_overnight_retransmission_link_v1_0.spin_end_time_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.spin_end_time_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.spin_end_time_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_overnight_retransmission_link_v1_0.fields.spin_end_time_milli
  if otcmarkets_overnight_retransmission_link_v1_0.timestamp_format == 3 then field = omi_otcmarkets_overnight_retransmission_link_v1_0.fields.spin_end_time_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Spin Last Seq Num: Ignore, not used.

otcmarkets_overnight_retransmission_link_v1_0.spin_last_seq_num = {}

-- Size: Spin Last Seq Num
otcmarkets_overnight_retransmission_link_v1_0.spin_last_seq_num.size = 4

-- Parse: Spin Last Seq Num
otcmarkets_overnight_retransmission_link_v1_0.spin_last_seq_num.parse = TvbRange.uint

-- Display: Spin Last Seq Num
otcmarkets_overnight_retransmission_link_v1_0.spin_last_seq_num.display = function(value)
  return "Spin Last Seq Num: "..value
end

-- Dissect: Spin Last Seq Num
otcmarkets_overnight_retransmission_link_v1_0.spin_last_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.spin_last_seq_num.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.spin_last_seq_num.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.spin_last_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.spin_last_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spin Msg Ct: Total messages in spin.

otcmarkets_overnight_retransmission_link_v1_0.spin_msg_ct = {}

-- Size: Spin Msg Ct
otcmarkets_overnight_retransmission_link_v1_0.spin_msg_ct.size = 4

-- Parse: Spin Msg Ct
otcmarkets_overnight_retransmission_link_v1_0.spin_msg_ct.parse = TvbRange.uint

-- Display: Spin Msg Ct
otcmarkets_overnight_retransmission_link_v1_0.spin_msg_ct.display = function(value)
  return "Spin Msg Ct: "..value
end

-- Dissect: Spin Msg Ct
otcmarkets_overnight_retransmission_link_v1_0.spin_msg_ct.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.spin_msg_ct.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.spin_msg_ct.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.spin_msg_ct.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.spin_msg_ct, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spin Start Time Milli: Milliseconds since UTC epoch.

otcmarkets_overnight_retransmission_link_v1_0.spin_start_time_milli = {}

-- Size: Spin Start Time Milli
otcmarkets_overnight_retransmission_link_v1_0.spin_start_time_milli.size = 8

-- Parse: Spin Start Time Milli
otcmarkets_overnight_retransmission_link_v1_0.spin_start_time_milli.parse = TvbRange.uint64

-- Dissect: Spin Start Time Milli
otcmarkets_overnight_retransmission_link_v1_0.spin_start_time_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.spin_start_time_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.spin_start_time_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_overnight_retransmission_link_v1_0.fields.spin_start_time_milli
  if otcmarkets_overnight_retransmission_link_v1_0.timestamp_format == 3 then field = omi_otcmarkets_overnight_retransmission_link_v1_0.fields.spin_start_time_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Spin Status: "S" Start of Spin or "E" End of Spin. Field renamed from "Status" in the PDF to
-- disambiguate from sibling Status fields.

otcmarkets_overnight_retransmission_link_v1_0.spin_status = {}

-- Size: Spin Status
otcmarkets_overnight_retransmission_link_v1_0.spin_status.size = 1

-- Parse: Spin Status
otcmarkets_overnight_retransmission_link_v1_0.spin_status.parse = TvbRange.uint

-- Display: Spin Status
otcmarkets_overnight_retransmission_link_v1_0.spin_status.labels = {
  [83] = "Spin Status: Start Of Spin (83)",
  [69] = "Spin Status: End Of Spin (69)",
}

otcmarkets_overnight_retransmission_link_v1_0.spin_status.display = function(value)
  return otcmarkets_overnight_retransmission_link_v1_0.spin_status.labels[value] or "Spin Status: Unknown("..value..")"
end

-- Dissect: Spin Status
otcmarkets_overnight_retransmission_link_v1_0.spin_status.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.spin_status.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.spin_status.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.spin_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.spin_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spin Type: Spin type.

otcmarkets_overnight_retransmission_link_v1_0.spin_type = {}

-- Size: Spin Type
otcmarkets_overnight_retransmission_link_v1_0.spin_type.size = 1

-- Parse: Spin Type
otcmarkets_overnight_retransmission_link_v1_0.spin_type.parse = TvbRange.uint

-- Display: Spin Type
otcmarkets_overnight_retransmission_link_v1_0.spin_type.labels = {
  [1] = "Spin Type: Reference (1)",
}

otcmarkets_overnight_retransmission_link_v1_0.spin_type.display = function(value)
  return otcmarkets_overnight_retransmission_link_v1_0.spin_type.labels[value] or "Spin Type: Unknown("..value..")"
end

-- Dissect: Spin Type
otcmarkets_overnight_retransmission_link_v1_0.spin_type.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.spin_type.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.spin_type.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.spin_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.spin_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Start Sequence: Start sequence number.

otcmarkets_overnight_retransmission_link_v1_0.start_sequence = {}

-- Size: Start Sequence
otcmarkets_overnight_retransmission_link_v1_0.start_sequence.size = 4

-- Parse: Start Sequence
otcmarkets_overnight_retransmission_link_v1_0.start_sequence.parse = TvbRange.uint

-- Display: Start Sequence
otcmarkets_overnight_retransmission_link_v1_0.start_sequence.display = function(value)
  return "Start Sequence: "..value
end

-- Dissect: Start Sequence
otcmarkets_overnight_retransmission_link_v1_0.start_sequence.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.start_sequence.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.start_sequence.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.start_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.start_sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Ticker symbol.

otcmarkets_overnight_retransmission_link_v1_0.symbol = {}

-- Size: Symbol
otcmarkets_overnight_retransmission_link_v1_0.symbol.size = 14

-- Parse: Symbol
otcmarkets_overnight_retransmission_link_v1_0.symbol.parse = TvbRange.string

-- Display: Symbol
otcmarkets_overnight_retransmission_link_v1_0.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
otcmarkets_overnight_retransmission_link_v1_0.symbol.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.symbol.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.symbol.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tier: The market tier assigned by OTC Markets Group.

otcmarkets_overnight_retransmission_link_v1_0.tier = {}

-- Size: Tier
otcmarkets_overnight_retransmission_link_v1_0.tier.size = 1

-- Parse: Tier
otcmarkets_overnight_retransmission_link_v1_0.tier.parse = TvbRange.uint

-- Display: Tier
otcmarkets_overnight_retransmission_link_v1_0.tier.labels = {
  [0] = "Tier: No Tier (0)",
  [2] = "Tier: Otcqx Us (2)",
  [6] = "Tier: Otcqx International (6)",
  [10] = "Tier: Otcqb (10)",
  [20] = "Tier: Otcid (20)",
  [21] = "Tier: Pink Limited (21)",
  [30] = "Tier: Grey Market (30)",
  [40] = "Tier: Expert Market (40)",
  [50] = "Tier: Otc Bonds (50)",
}

otcmarkets_overnight_retransmission_link_v1_0.tier.display = function(value)
  return otcmarkets_overnight_retransmission_link_v1_0.tier.labels[value] or "Tier: Unknown("..value..")"
end

-- Dissect: Tier
otcmarkets_overnight_retransmission_link_v1_0.tier.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.tier.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.tier.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.tier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.tier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time: Milliseconds from midnight.

otcmarkets_overnight_retransmission_link_v1_0.time = {}

-- Size: Time
otcmarkets_overnight_retransmission_link_v1_0.time.size = 4

-- Parse: Time
otcmarkets_overnight_retransmission_link_v1_0.time.parse = TvbRange.uint

-- Display: Time
otcmarkets_overnight_retransmission_link_v1_0.time.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if otcmarkets_overnight_retransmission_link_v1_0.timestamp_format == 0 then
    return "Time: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(value / 1000)
  local milliseconds = value % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if otcmarkets_overnight_retransmission_link_v1_0.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if otcmarkets_overnight_retransmission_link_v1_0.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Time: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%03d", milliseconds).." America/New York"
      end

      local format = otcmarkets_overnight_retransmission_link_v1_0.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Time: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Time
otcmarkets_overnight_retransmission_link_v1_0.time.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.time.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.time.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session: Trading session indicator.

otcmarkets_overnight_retransmission_link_v1_0.trading_session = {}

-- Size: Trading Session
otcmarkets_overnight_retransmission_link_v1_0.trading_session.size = 1

-- Parse: Trading Session
otcmarkets_overnight_retransmission_link_v1_0.trading_session.parse = TvbRange.uint

-- Display: Trading Session
otcmarkets_overnight_retransmission_link_v1_0.trading_session.labels = {
  [1] = "Trading Session: Order Acceptance (1)",
  [5] = "Trading Session: Market Close (5)",
  [6] = "Trading Session: Overnight (6)",
}

otcmarkets_overnight_retransmission_link_v1_0.trading_session.display = function(value)
  return otcmarkets_overnight_retransmission_link_v1_0.trading_session.labels[value] or "Trading Session: Unknown("..value..")"
end

-- Dissect: Trading Session
otcmarkets_overnight_retransmission_link_v1_0.trading_session.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.trading_session.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.trading_session.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.trading_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.trading_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsolicited: "Y" = Unsolicited, "N" = Not Unsolicited.

otcmarkets_overnight_retransmission_link_v1_0.unsolicited = {}

-- Size: Unsolicited
otcmarkets_overnight_retransmission_link_v1_0.unsolicited.size = 1

-- Parse: Unsolicited
otcmarkets_overnight_retransmission_link_v1_0.unsolicited.parse = TvbRange.string

-- Display: Unsolicited
otcmarkets_overnight_retransmission_link_v1_0.unsolicited.labels = {
  ["Y"] = "Unsolicited: Unsolicited (Y)",
  ["N"] = "Unsolicited: Not Unsolicited (N)",
}

otcmarkets_overnight_retransmission_link_v1_0.unsolicited.display = function(value)
  return otcmarkets_overnight_retransmission_link_v1_0.unsolicited.labels[value] or "Unsolicited: Unknown("..value..")"
end

-- Dissect: Unsolicited
otcmarkets_overnight_retransmission_link_v1_0.unsolicited.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.unsolicited.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.unsolicited.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.unsolicited.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.unsolicited, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Id: User id assigned by system.

otcmarkets_overnight_retransmission_link_v1_0.user_id = {}

-- Size: User Id
otcmarkets_overnight_retransmission_link_v1_0.user_id.size = 16

-- Parse: User Id
otcmarkets_overnight_retransmission_link_v1_0.user_id.parse = TvbRange.string

-- Display: User Id
otcmarkets_overnight_retransmission_link_v1_0.user_id.display = function(value)
  return "User Id: "..value
end

-- Dissect: User Id
otcmarkets_overnight_retransmission_link_v1_0.user_id.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_overnight_retransmission_link_v1_0.user_id.size
  local range = buffer(offset, length)
  local value = otcmarkets_overnight_retransmission_link_v1_0.user_id.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.user_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.user_id, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect OtcMarkets Overnight Retransmission Link 1.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- Heartbeat Message: "h". After login successful, FI will send a client a heartbeat once every 60
-- seconds. If there is no heartbeat from client for more than 5 minutes, system will disconnect.

otcmarkets_overnight_retransmission_link_v1_0.heartbeat_message = {}

-- Size: Heartbeat Message
otcmarkets_overnight_retransmission_link_v1_0.heartbeat_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.client_identifier.size

-- Display: Heartbeat Message
otcmarkets_overnight_retransmission_link_v1_0.heartbeat_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Message
otcmarkets_overnight_retransmission_link_v1_0.heartbeat_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Identifier: Binary Integer
  index, client_identifier = otcmarkets_overnight_retransmission_link_v1_0.client_identifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Message
otcmarkets_overnight_retransmission_link_v1_0.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.heartbeat_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.heartbeat_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.heartbeat_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.heartbeat_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Enhanced Spin Response Message: "d". The server will send an Enhanced Spin Response ("d") with
-- status Start of Spin ("S"). It will then transmit Trading Session, Security, Orders or TOB, etc.,
-- followed by another Enhanced Spin Response ("d") with status End of Spin ("E"). Ignore any
-- Heartbeat messages. Spin messages are always returned to the same TCP socket from where they
-- originated.

otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_response_message = {}

-- Size: Enhanced Spin Response Message
otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_response_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.client_identifier.size + 
  otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_status.size + 
  otcmarkets_overnight_retransmission_link_v1_0.last_seq_num.size

-- Display: Enhanced Spin Response Message
otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enhanced Spin Response Message
otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Identifier: Binary Integer
  index, client_identifier = otcmarkets_overnight_retransmission_link_v1_0.client_identifier.dissect(buffer, index, packet, parent)

  -- Enhanced Spin Status: Binary Byte
  index, enhanced_spin_status = otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_status.dissect(buffer, index, packet, parent)

  -- Last Seq Num: Binary Integer
  index, last_seq_num = otcmarkets_overnight_retransmission_link_v1_0.last_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Enhanced Spin Response Message
otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.enhanced_spin_response_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Enhanced Spin Request Message: "t". Request an enhanced spin which includes a
-- last-sequence-number marker for syncing real time data.

otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_request_message = {}

-- Size: Enhanced Spin Request Message
otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_request_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.client_identifier.size

-- Display: Enhanced Spin Request Message
otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enhanced Spin Request Message
otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Identifier: Binary Integer
  index, client_identifier = otcmarkets_overnight_retransmission_link_v1_0.client_identifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Enhanced Spin Request Message
otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.enhanced_spin_request_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Response Message: "c". The server will send a Spin Response ("c") with status Start of Spin
-- ("S"). It will then transmit Trading Session, Security, Orders or TOB, etc., followed by another
-- Spin Response ("c") with status End of Spin ("E"). Ignore any Heartbeat messages. Spin messages
-- are always returned to the same TCP socket from where they originated.

otcmarkets_overnight_retransmission_link_v1_0.spin_response_message = {}

-- Size: Spin Response Message
otcmarkets_overnight_retransmission_link_v1_0.spin_response_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.client_identifier.size + 
  otcmarkets_overnight_retransmission_link_v1_0.spin_status.size

-- Display: Spin Response Message
otcmarkets_overnight_retransmission_link_v1_0.spin_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Response Message
otcmarkets_overnight_retransmission_link_v1_0.spin_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Identifier: Binary Integer
  index, client_identifier = otcmarkets_overnight_retransmission_link_v1_0.client_identifier.dissect(buffer, index, packet, parent)

  -- Spin Status: Binary Byte
  index, spin_status = otcmarkets_overnight_retransmission_link_v1_0.spin_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Response Message
otcmarkets_overnight_retransmission_link_v1_0.spin_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.spin_response_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.spin_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.spin_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.spin_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Request Message: "s". Request a refresh spin of state from the server.

otcmarkets_overnight_retransmission_link_v1_0.spin_request_message = {}

-- Size: Spin Request Message
otcmarkets_overnight_retransmission_link_v1_0.spin_request_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.client_identifier.size

-- Display: Spin Request Message
otcmarkets_overnight_retransmission_link_v1_0.spin_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Request Message
otcmarkets_overnight_retransmission_link_v1_0.spin_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Identifier: Binary Integer
  index, client_identifier = otcmarkets_overnight_retransmission_link_v1_0.client_identifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Request Message
otcmarkets_overnight_retransmission_link_v1_0.spin_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.spin_request_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.spin_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.spin_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.spin_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Retransmission Response Message: "b". Response to a Retransmission Request. The replay server
-- sends a heartbeat message every second. If the server replay response to a request takes too much
-- time, then it is up to the client to either wait for a few heartbeats, or arbitrary time, then
-- disconnect and send another replay request.

otcmarkets_overnight_retransmission_link_v1_0.retransmission_response_message = {}

-- Size: Retransmission Response Message
otcmarkets_overnight_retransmission_link_v1_0.retransmission_response_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.start_sequence.size + 
  otcmarkets_overnight_retransmission_link_v1_0.number_of_messages.size + 
  otcmarkets_overnight_retransmission_link_v1_0.retransmission_status.size

-- Display: Retransmission Response Message
otcmarkets_overnight_retransmission_link_v1_0.retransmission_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Response Message
otcmarkets_overnight_retransmission_link_v1_0.retransmission_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Sequence: Binary Integer
  index, start_sequence = otcmarkets_overnight_retransmission_link_v1_0.start_sequence.dissect(buffer, index, packet, parent)

  -- Number Of Messages: Binary Integer
  index, number_of_messages = otcmarkets_overnight_retransmission_link_v1_0.number_of_messages.dissect(buffer, index, packet, parent)

  -- Retransmission Status: Binary Byte
  index, retransmission_status = otcmarkets_overnight_retransmission_link_v1_0.retransmission_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Response Message
otcmarkets_overnight_retransmission_link_v1_0.retransmission_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.retransmission_response_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.retransmission_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.retransmission_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.retransmission_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Retransmission Request Message: "r". Request retransmission of a range of messages.

otcmarkets_overnight_retransmission_link_v1_0.retransmission_request_message = {}

-- Size: Retransmission Request Message
otcmarkets_overnight_retransmission_link_v1_0.retransmission_request_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.start_sequence.size + 
  otcmarkets_overnight_retransmission_link_v1_0.number_of_messages.size + 
  otcmarkets_overnight_retransmission_link_v1_0.retran_via_tcp.size

-- Display: Retransmission Request Message
otcmarkets_overnight_retransmission_link_v1_0.retransmission_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request Message
otcmarkets_overnight_retransmission_link_v1_0.retransmission_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Sequence: Binary Integer
  index, start_sequence = otcmarkets_overnight_retransmission_link_v1_0.start_sequence.dissect(buffer, index, packet, parent)

  -- Number Of Messages: Binary Integer
  index, number_of_messages = otcmarkets_overnight_retransmission_link_v1_0.number_of_messages.dissect(buffer, index, packet, parent)

  -- Retran Via Tcp: Binary Byte
  index, retran_via_tcp = otcmarkets_overnight_retransmission_link_v1_0.retran_via_tcp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request Message
otcmarkets_overnight_retransmission_link_v1_0.retransmission_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.retransmission_request_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.retransmission_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.retransmission_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.retransmission_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Response Message: "a". The Login Response Message is sent to a client's response to a
-- TCP/IP Login Message. The status field is used to reflect an accepted login or the reason the
-- session was not accepted. If login fails, the TCP/IP connection will be dropped.

otcmarkets_overnight_retransmission_link_v1_0.login_response_message = {}

-- Size: Login Response Message
otcmarkets_overnight_retransmission_link_v1_0.login_response_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.user_id.size + 
  otcmarkets_overnight_retransmission_link_v1_0.login_status.size

-- Display: Login Response Message
otcmarkets_overnight_retransmission_link_v1_0.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
otcmarkets_overnight_retransmission_link_v1_0.login_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: Printable ASCII
  index, user_id = otcmarkets_overnight_retransmission_link_v1_0.user_id.dissect(buffer, index, packet, parent)

  -- Login Status: Binary Byte
  index, login_status = otcmarkets_overnight_retransmission_link_v1_0.login_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response Message
otcmarkets_overnight_retransmission_link_v1_0.login_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.login_response_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.login_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.login_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.login_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Request Message: "l" (lowercase L). Logon message is the first message required to send to
-- the server once a connection is established. At minimum, the firm and user id should be provided.

otcmarkets_overnight_retransmission_link_v1_0.login_request_message = {}

-- Size: Login Request Message
otcmarkets_overnight_retransmission_link_v1_0.login_request_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.user_id.size + 
  otcmarkets_overnight_retransmission_link_v1_0.password.size

-- Display: Login Request Message
otcmarkets_overnight_retransmission_link_v1_0.login_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Message
otcmarkets_overnight_retransmission_link_v1_0.login_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: Printable ASCII
  index, user_id = otcmarkets_overnight_retransmission_link_v1_0.user_id.dissect(buffer, index, packet, parent)

  -- Password: Printable ASCII
  index, password = otcmarkets_overnight_retransmission_link_v1_0.password.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Message
otcmarkets_overnight_retransmission_link_v1_0.login_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.login_request_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.login_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.login_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.login_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Recovery Event Message: System Recovery event. The first event (type 'S') instructs
-- clients to prepare and reset caches; clients must clean all cached state. A second event (type
-- 'B') indicates recovery begins, after which the system performs a spin for all symbols and open
-- orders.

otcmarkets_overnight_retransmission_link_v1_0.system_recovery_event_message = {}

-- Size: System Recovery Event Message
otcmarkets_overnight_retransmission_link_v1_0.system_recovery_event_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.deprecated.size + 
  otcmarkets_overnight_retransmission_link_v1_0.recovery_type.size + 
  otcmarkets_overnight_retransmission_link_v1_0.next_sequence_number.size + 
  otcmarkets_overnight_retransmission_link_v1_0.recovery_start_time.size

-- Display: System Recovery Event Message
otcmarkets_overnight_retransmission_link_v1_0.system_recovery_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Recovery Event Message
otcmarkets_overnight_retransmission_link_v1_0.system_recovery_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Deprecated: Binary Integer
  index, deprecated = otcmarkets_overnight_retransmission_link_v1_0.deprecated.dissect(buffer, index, packet, parent)

  -- Recovery Type: Binary Byte
  index, recovery_type = otcmarkets_overnight_retransmission_link_v1_0.recovery_type.dissect(buffer, index, packet, parent)

  -- Next Sequence Number: Binary Integer
  index, next_sequence_number = otcmarkets_overnight_retransmission_link_v1_0.next_sequence_number.dissect(buffer, index, packet, parent)

  -- Recovery Start Time: Binary Long
  index, recovery_start_time = otcmarkets_overnight_retransmission_link_v1_0.recovery_start_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Recovery Event Message
otcmarkets_overnight_retransmission_link_v1_0.system_recovery_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.system_recovery_event_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.system_recovery_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.system_recovery_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.system_recovery_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Imbalance Message: Appears in the TCP spin response payload. Not available in the Overnight
-- TradingSession.

otcmarkets_overnight_retransmission_link_v1_0.imbalance_message = {}

-- Size: Imbalance Message
otcmarkets_overnight_retransmission_link_v1_0.imbalance_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.time.size + 
  otcmarkets_overnight_retransmission_link_v1_0.symbol.size + 
  otcmarkets_overnight_retransmission_link_v1_0.current_inside_paired_shares.size + 
  otcmarkets_overnight_retransmission_link_v1_0.current_inside_closing_price.size + 
  otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_quantity.size + 
  otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_side.size + 
  otcmarkets_overnight_retransmission_link_v1_0.full_closing_price.size + 
  otcmarkets_overnight_retransmission_link_v1_0.ocio_only_closing_price.size + 
  otcmarkets_overnight_retransmission_link_v1_0.moc_shares_unmatched.size

-- Display: Imbalance Message
otcmarkets_overnight_retransmission_link_v1_0.imbalance_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Imbalance Message
otcmarkets_overnight_retransmission_link_v1_0.imbalance_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary Integer
  index, time = otcmarkets_overnight_retransmission_link_v1_0.time.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = otcmarkets_overnight_retransmission_link_v1_0.symbol.dissect(buffer, index, packet, parent)

  -- Current Inside Paired Shares: Binary Integer
  index, current_inside_paired_shares = otcmarkets_overnight_retransmission_link_v1_0.current_inside_paired_shares.dissect(buffer, index, packet, parent)

  -- Current Inside Closing Price: Binary Long Price
  index, current_inside_closing_price = otcmarkets_overnight_retransmission_link_v1_0.current_inside_closing_price.dissect(buffer, index, packet, parent)

  -- Current Inside Imbalance Quantity: Binary Integer
  index, current_inside_imbalance_quantity = otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_quantity.dissect(buffer, index, packet, parent)

  -- Current Inside Imbalance Side: Printable ASCII
  index, current_inside_imbalance_side = otcmarkets_overnight_retransmission_link_v1_0.current_inside_imbalance_side.dissect(buffer, index, packet, parent)

  -- Full Closing Price: Binary Long Price
  index, full_closing_price = otcmarkets_overnight_retransmission_link_v1_0.full_closing_price.dissect(buffer, index, packet, parent)

  -- Ocio Only Closing Price: Binary Long Price
  index, ocio_only_closing_price = otcmarkets_overnight_retransmission_link_v1_0.ocio_only_closing_price.dissect(buffer, index, packet, parent)

  -- Moc Shares Unmatched: Printable ASCII
  index, moc_shares_unmatched = otcmarkets_overnight_retransmission_link_v1_0.moc_shares_unmatched.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Imbalance Message
otcmarkets_overnight_retransmission_link_v1_0.imbalance_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.imbalance_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.imbalance_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.imbalance_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.imbalance_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Top Of Book Message: Appears in the TCP spin response payload during TOB replay. Provides best
-- bid and offer aggregated top-of-book.

otcmarkets_overnight_retransmission_link_v1_0.top_of_book_message = {}

-- Size: Top Of Book Message
otcmarkets_overnight_retransmission_link_v1_0.top_of_book_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.time.size + 
  otcmarkets_overnight_retransmission_link_v1_0.symbol.size + 
  otcmarkets_overnight_retransmission_link_v1_0.ask_price.size + 
  otcmarkets_overnight_retransmission_link_v1_0.ask_volume.size + 
  otcmarkets_overnight_retransmission_link_v1_0.bid_price.size + 
  otcmarkets_overnight_retransmission_link_v1_0.bid_volume.size + 
  otcmarkets_overnight_retransmission_link_v1_0.unsolicited.size

-- Display: Top Of Book Message
otcmarkets_overnight_retransmission_link_v1_0.top_of_book_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Top Of Book Message
otcmarkets_overnight_retransmission_link_v1_0.top_of_book_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary Integer
  index, time = otcmarkets_overnight_retransmission_link_v1_0.time.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = otcmarkets_overnight_retransmission_link_v1_0.symbol.dissect(buffer, index, packet, parent)

  -- Ask Price: Binary Long Price
  index, ask_price = otcmarkets_overnight_retransmission_link_v1_0.ask_price.dissect(buffer, index, packet, parent)

  -- Ask Volume: Binary Integer
  index, ask_volume = otcmarkets_overnight_retransmission_link_v1_0.ask_volume.dissect(buffer, index, packet, parent)

  -- Bid Price: Binary Long Price
  index, bid_price = otcmarkets_overnight_retransmission_link_v1_0.bid_price.dissect(buffer, index, packet, parent)

  -- Bid Volume: Binary Integer
  index, bid_volume = otcmarkets_overnight_retransmission_link_v1_0.bid_volume.dissect(buffer, index, packet, parent)

  -- Unsolicited: Printable ASCII
  index, unsolicited = otcmarkets_overnight_retransmission_link_v1_0.unsolicited.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Top Of Book Message
otcmarkets_overnight_retransmission_link_v1_0.top_of_book_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.top_of_book_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.top_of_book_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.top_of_book_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.top_of_book_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message: Appears in the TCP spin response payload during DOB replay. Published when
-- non-displayed quantity of a previously published reserve order executes or when an order executes
-- that is less than Min Quote Size and does not currently have an active Order Add message.

otcmarkets_overnight_retransmission_link_v1_0.trade_message = {}

-- Size: Trade Message
otcmarkets_overnight_retransmission_link_v1_0.trade_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.time.size + 
  otcmarkets_overnight_retransmission_link_v1_0.side_indicator.size + 
  otcmarkets_overnight_retransmission_link_v1_0.quantity.size + 
  otcmarkets_overnight_retransmission_link_v1_0.symbol.size + 
  otcmarkets_overnight_retransmission_link_v1_0.price.size + 
  otcmarkets_overnight_retransmission_link_v1_0.execution_id.size + 
  otcmarkets_overnight_retransmission_link_v1_0.reserved_binary_long_8.size

-- Display: Trade Message
otcmarkets_overnight_retransmission_link_v1_0.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
otcmarkets_overnight_retransmission_link_v1_0.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary Integer
  index, time = otcmarkets_overnight_retransmission_link_v1_0.time.dissect(buffer, index, packet, parent)

  -- Side Indicator: Printable ASCII
  index, side_indicator = otcmarkets_overnight_retransmission_link_v1_0.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Binary Integer
  index, quantity = otcmarkets_overnight_retransmission_link_v1_0.quantity.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = otcmarkets_overnight_retransmission_link_v1_0.symbol.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = otcmarkets_overnight_retransmission_link_v1_0.price.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary Long
  index, execution_id = otcmarkets_overnight_retransmission_link_v1_0.execution_id.dissect(buffer, index, packet, parent)

  -- Reserved Binary Long 8: Binary Long
  index, reserved_binary_long_8 = otcmarkets_overnight_retransmission_link_v1_0.reserved_binary_long_8.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
otcmarkets_overnight_retransmission_link_v1_0.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.trade_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Execution With Price Message: Appears in the TCP spin response payload during DOB replay.
-- Published when all or some of the displayed quantity of a previously published order executes at
-- a price different than the published price.

otcmarkets_overnight_retransmission_link_v1_0.order_execution_with_price_message = {}

-- Size: Order Execution With Price Message
otcmarkets_overnight_retransmission_link_v1_0.order_execution_with_price_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.time.size + 
  otcmarkets_overnight_retransmission_link_v1_0.order_id.size + 
  otcmarkets_overnight_retransmission_link_v1_0.executed_quantity.size + 
  otcmarkets_overnight_retransmission_link_v1_0.remaining_quantity.size + 
  otcmarkets_overnight_retransmission_link_v1_0.execution_id.size + 
  otcmarkets_overnight_retransmission_link_v1_0.price.size

-- Display: Order Execution With Price Message
otcmarkets_overnight_retransmission_link_v1_0.order_execution_with_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Execution With Price Message
otcmarkets_overnight_retransmission_link_v1_0.order_execution_with_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary Integer
  index, time = otcmarkets_overnight_retransmission_link_v1_0.time.dissect(buffer, index, packet, parent)

  -- Order Id: Printable ASCII
  index, order_id = otcmarkets_overnight_retransmission_link_v1_0.order_id.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Binary Integer
  index, executed_quantity = otcmarkets_overnight_retransmission_link_v1_0.executed_quantity.dissect(buffer, index, packet, parent)

  -- Remaining Quantity: Binary Integer
  index, remaining_quantity = otcmarkets_overnight_retransmission_link_v1_0.remaining_quantity.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary Long
  index, execution_id = otcmarkets_overnight_retransmission_link_v1_0.execution_id.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = otcmarkets_overnight_retransmission_link_v1_0.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Execution With Price Message
otcmarkets_overnight_retransmission_link_v1_0.order_execution_with_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.order_execution_with_price_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.order_execution_with_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.order_execution_with_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.order_execution_with_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Execution Message: Appears in the TCP spin response payload during DOB replay. Published
-- when all or some of the displayed quantity of a previously published order executes at the
-- published price.

otcmarkets_overnight_retransmission_link_v1_0.order_execution_message = {}

-- Size: Order Execution Message
otcmarkets_overnight_retransmission_link_v1_0.order_execution_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.time.size + 
  otcmarkets_overnight_retransmission_link_v1_0.order_id.size + 
  otcmarkets_overnight_retransmission_link_v1_0.executed_quantity.size + 
  otcmarkets_overnight_retransmission_link_v1_0.remaining_quantity.size + 
  otcmarkets_overnight_retransmission_link_v1_0.execution_id.size

-- Display: Order Execution Message
otcmarkets_overnight_retransmission_link_v1_0.order_execution_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Execution Message
otcmarkets_overnight_retransmission_link_v1_0.order_execution_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary Integer
  index, time = otcmarkets_overnight_retransmission_link_v1_0.time.dissect(buffer, index, packet, parent)

  -- Order Id: Printable ASCII
  index, order_id = otcmarkets_overnight_retransmission_link_v1_0.order_id.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Binary Integer
  index, executed_quantity = otcmarkets_overnight_retransmission_link_v1_0.executed_quantity.dissect(buffer, index, packet, parent)

  -- Remaining Quantity: Binary Integer
  index, remaining_quantity = otcmarkets_overnight_retransmission_link_v1_0.remaining_quantity.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary Long
  index, execution_id = otcmarkets_overnight_retransmission_link_v1_0.execution_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Execution Message
otcmarkets_overnight_retransmission_link_v1_0.order_execution_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.order_execution_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.order_execution_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.order_execution_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.order_execution_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Delete Message: Appears in the TCP spin response payload during DOB replay. Indicates an
-- existing order has been deleted from the book.

otcmarkets_overnight_retransmission_link_v1_0.order_delete_message = {}

-- Size: Order Delete Message
otcmarkets_overnight_retransmission_link_v1_0.order_delete_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.time.size + 
  otcmarkets_overnight_retransmission_link_v1_0.order_id.size

-- Display: Order Delete Message
otcmarkets_overnight_retransmission_link_v1_0.order_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Delete Message
otcmarkets_overnight_retransmission_link_v1_0.order_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary Integer
  index, time = otcmarkets_overnight_retransmission_link_v1_0.time.dissect(buffer, index, packet, parent)

  -- Order Id: Printable ASCII
  index, order_id = otcmarkets_overnight_retransmission_link_v1_0.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Delete Message
otcmarkets_overnight_retransmission_link_v1_0.order_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.order_delete_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.order_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.order_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.order_delete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Update Message: Appears in the TCP spin response payload during DOB replay. Indicates an
-- existing order has been modified.

otcmarkets_overnight_retransmission_link_v1_0.order_update_message = {}

-- Size: Order Update Message
otcmarkets_overnight_retransmission_link_v1_0.order_update_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.time.size + 
  otcmarkets_overnight_retransmission_link_v1_0.order_id.size + 
  otcmarkets_overnight_retransmission_link_v1_0.quantity.size + 
  otcmarkets_overnight_retransmission_link_v1_0.price.size + 
  otcmarkets_overnight_retransmission_link_v1_0.order_flags.size

-- Display: Order Update Message
otcmarkets_overnight_retransmission_link_v1_0.order_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Update Message
otcmarkets_overnight_retransmission_link_v1_0.order_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary Integer
  index, time = otcmarkets_overnight_retransmission_link_v1_0.time.dissect(buffer, index, packet, parent)

  -- Order Id: Printable ASCII
  index, order_id = otcmarkets_overnight_retransmission_link_v1_0.order_id.dissect(buffer, index, packet, parent)

  -- Quantity: Binary Integer
  index, quantity = otcmarkets_overnight_retransmission_link_v1_0.quantity.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = otcmarkets_overnight_retransmission_link_v1_0.price.dissect(buffer, index, packet, parent)

  -- Order Flags: Binary Short Integer
  index, order_flags = otcmarkets_overnight_retransmission_link_v1_0.order_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Update Message
otcmarkets_overnight_retransmission_link_v1_0.order_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.order_update_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.order_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.order_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.order_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Add Message: Appears in the TCP spin response payload during DOB replay. Indicates a new
-- order added to the book.

otcmarkets_overnight_retransmission_link_v1_0.order_add_message = {}

-- Size: Order Add Message
otcmarkets_overnight_retransmission_link_v1_0.order_add_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.time.size + 
  otcmarkets_overnight_retransmission_link_v1_0.order_id.size + 
  otcmarkets_overnight_retransmission_link_v1_0.side_indicator.size + 
  otcmarkets_overnight_retransmission_link_v1_0.quantity.size + 
  otcmarkets_overnight_retransmission_link_v1_0.symbol.size + 
  otcmarkets_overnight_retransmission_link_v1_0.price.size + 
  otcmarkets_overnight_retransmission_link_v1_0.firm_id.size + 
  otcmarkets_overnight_retransmission_link_v1_0.unsolicited.size + 
  otcmarkets_overnight_retransmission_link_v1_0.order_flags.size

-- Display: Order Add Message
otcmarkets_overnight_retransmission_link_v1_0.order_add_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Add Message
otcmarkets_overnight_retransmission_link_v1_0.order_add_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary Integer
  index, time = otcmarkets_overnight_retransmission_link_v1_0.time.dissect(buffer, index, packet, parent)

  -- Order Id: Printable ASCII
  index, order_id = otcmarkets_overnight_retransmission_link_v1_0.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Printable ASCII
  index, side_indicator = otcmarkets_overnight_retransmission_link_v1_0.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Binary Integer
  index, quantity = otcmarkets_overnight_retransmission_link_v1_0.quantity.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = otcmarkets_overnight_retransmission_link_v1_0.symbol.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = otcmarkets_overnight_retransmission_link_v1_0.price.dissect(buffer, index, packet, parent)

  -- Firm Id: Printable ASCII
  index, firm_id = otcmarkets_overnight_retransmission_link_v1_0.firm_id.dissect(buffer, index, packet, parent)

  -- Unsolicited: Printable ASCII
  index, unsolicited = otcmarkets_overnight_retransmission_link_v1_0.unsolicited.dissect(buffer, index, packet, parent)

  -- Order Flags: Binary Short Integer
  index, order_flags = otcmarkets_overnight_retransmission_link_v1_0.order_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Add Message
otcmarkets_overnight_retransmission_link_v1_0.order_add_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.order_add_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.order_add_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.order_add_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.order_add_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Flags: This flag notes security level attributes and is only included in the Security
-- Message.

otcmarkets_overnight_retransmission_link_v1_0.security_flags = {}

-- Size: Security Flags
otcmarkets_overnight_retransmission_link_v1_0.security_flags.size = 2

-- Parse: Security Flags
otcmarkets_overnight_retransmission_link_v1_0.security_flags.parse = TvbRange.uint

-- Display: Security Flags
otcmarkets_overnight_retransmission_link_v1_0.security_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Piggyback Flag flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Piggyback Flag"
  end
  -- Is Caveat Flag flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Caveat Flag"
  end
  -- Is Qib Only 144 A flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Qib Only 144 A"
  end
  -- Is Unsolicited Only Flag flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Unsolicited Only Flag"
  end
  -- Is Closing Cross Auction flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Closing Cross Auction"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Security Flags
otcmarkets_overnight_retransmission_link_v1_0.security_flags.bits = function(range, value, packet, parent)

  -- Piggyback Flag: 1 Bit
  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.piggyback_flag, range, value)

  -- Caveat Flag: 1 Bit
  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.caveat_flag, range, value)

  -- Qib Only 144 A: 1 Bit
  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.qib_only_144_a, range, value)

  -- Unsolicited Only Flag: 1 Bit
  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.unsolicited_only_flag, range, value)

  -- Closing Cross Auction: 1 Bit
  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.closing_cross_auction, range, value)

  -- Reserved 11: 11 Bit
  tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.reserved_11, range, value)
end

-- Dissect: Security Flags
otcmarkets_overnight_retransmission_link_v1_0.security_flags.dissect = function(buffer, offset, packet, parent)
  local size = otcmarkets_overnight_retransmission_link_v1_0.security_flags.size
  local range = buffer(offset, size)
  local value = otcmarkets_overnight_retransmission_link_v1_0.security_flags.parse(range)
  local display = otcmarkets_overnight_retransmission_link_v1_0.security_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.security_flags, range, display)

  if show.structs then
    otcmarkets_overnight_retransmission_link_v1_0.security_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Security Message: Appears in the TCP spin response payload (and on all UDP channels). Provides
-- basic security attribute information for all OTC equity securities.

otcmarkets_overnight_retransmission_link_v1_0.security_message = {}

-- Size: Security Message
otcmarkets_overnight_retransmission_link_v1_0.security_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.symbol.size + 
  otcmarkets_overnight_retransmission_link_v1_0.last_update_milli.size + 
  otcmarkets_overnight_retransmission_link_v1_0.security_action.size + 
  otcmarkets_overnight_retransmission_link_v1_0.asset_class.size + 
  otcmarkets_overnight_retransmission_link_v1_0.security_id.size + 
  otcmarkets_overnight_retransmission_link_v1_0.security_flags.size + 
  otcmarkets_overnight_retransmission_link_v1_0.tier.size + 
  otcmarkets_overnight_retransmission_link_v1_0.reporting_status.size + 
  otcmarkets_overnight_retransmission_link_v1_0.security_status.size

-- Display: Security Message
otcmarkets_overnight_retransmission_link_v1_0.security_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Message
otcmarkets_overnight_retransmission_link_v1_0.security_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: Printable ASCII
  index, symbol = otcmarkets_overnight_retransmission_link_v1_0.symbol.dissect(buffer, index, packet, parent)

  -- Last Update Milli: Binary Long
  index, last_update_milli = otcmarkets_overnight_retransmission_link_v1_0.last_update_milli.dissect(buffer, index, packet, parent)

  -- Security Action: Binary Integer
  index, security_action = otcmarkets_overnight_retransmission_link_v1_0.security_action.dissect(buffer, index, packet, parent)

  -- Asset Class: Binary Byte
  index, asset_class = otcmarkets_overnight_retransmission_link_v1_0.asset_class.dissect(buffer, index, packet, parent)

  -- Security Id: Binary Integer
  index, security_id = otcmarkets_overnight_retransmission_link_v1_0.security_id.dissect(buffer, index, packet, parent)

  -- Security Flags: Struct of 6 fields
  index, security_flags = otcmarkets_overnight_retransmission_link_v1_0.security_flags.dissect(buffer, index, packet, parent)

  -- Tier: Binary Byte
  index, tier = otcmarkets_overnight_retransmission_link_v1_0.tier.dissect(buffer, index, packet, parent)

  -- Reporting Status: Printable ASCII
  index, reporting_status = otcmarkets_overnight_retransmission_link_v1_0.reporting_status.dissect(buffer, index, packet, parent)

  -- Security Status: Printable ASCII
  index, security_status = otcmarkets_overnight_retransmission_link_v1_0.security_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Message
otcmarkets_overnight_retransmission_link_v1_0.security_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.security_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.security_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.security_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.security_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Session Message: Appears in the TCP spin response payload (and on all UDP channels). Sent
-- at the start of each Overnight OTC IDQS trading session: Order Acceptance at 7:00 PM, Market Open
-- at 8:00 PM, Market Close at 7:45 AM.

otcmarkets_overnight_retransmission_link_v1_0.trading_session_message = {}

-- Size: Trading Session Message
otcmarkets_overnight_retransmission_link_v1_0.trading_session_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.session_time.size + 
  otcmarkets_overnight_retransmission_link_v1_0.trading_session.size

-- Display: Trading Session Message
otcmarkets_overnight_retransmission_link_v1_0.trading_session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Session Message
otcmarkets_overnight_retransmission_link_v1_0.trading_session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Time: Binary Long
  index, session_time = otcmarkets_overnight_retransmission_link_v1_0.session_time.dissect(buffer, index, packet, parent)

  -- Trading Session: Binary Byte
  index, trading_session = otcmarkets_overnight_retransmission_link_v1_0.trading_session.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Session Message
otcmarkets_overnight_retransmission_link_v1_0.trading_session_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.trading_session_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.trading_session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.trading_session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.trading_session_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Spin Message: Appears within the TCP spin response cycle (between Spin Response 'S' and
-- 'E') and also on the UDP multicast feeds at the daily spin-out. Indicates the end of a spin
-- message cycle.

otcmarkets_overnight_retransmission_link_v1_0.end_of_spin_message = {}

-- Size: End Of Spin Message
otcmarkets_overnight_retransmission_link_v1_0.end_of_spin_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.spin_type.size + 
  otcmarkets_overnight_retransmission_link_v1_0.spin_msg_ct.size + 
  otcmarkets_overnight_retransmission_link_v1_0.spin_end_time_milli.size + 
  otcmarkets_overnight_retransmission_link_v1_0.spin_last_seq_num.size

-- Display: End Of Spin Message
otcmarkets_overnight_retransmission_link_v1_0.end_of_spin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Spin Message
otcmarkets_overnight_retransmission_link_v1_0.end_of_spin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Spin Type: Binary Byte
  index, spin_type = otcmarkets_overnight_retransmission_link_v1_0.spin_type.dissect(buffer, index, packet, parent)

  -- Spin Msg Ct: Binary Integer
  index, spin_msg_ct = otcmarkets_overnight_retransmission_link_v1_0.spin_msg_ct.dissect(buffer, index, packet, parent)

  -- Spin End Time Milli: Binary Long
  index, spin_end_time_milli = otcmarkets_overnight_retransmission_link_v1_0.spin_end_time_milli.dissect(buffer, index, packet, parent)

  -- Spin Last Seq Num: Binary Integer
  index, spin_last_seq_num = otcmarkets_overnight_retransmission_link_v1_0.spin_last_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Spin Message
otcmarkets_overnight_retransmission_link_v1_0.end_of_spin_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.end_of_spin_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.end_of_spin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.end_of_spin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.end_of_spin_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Start Of Spin Message: Appears within the TCP spin response cycle (between Spin Response 'S' and
-- 'E') and also on the UDP multicast feeds at the daily spin-out. Indicates the beginning of a spin
-- message cycle.

otcmarkets_overnight_retransmission_link_v1_0.start_of_spin_message = {}

-- Size: Start Of Spin Message
otcmarkets_overnight_retransmission_link_v1_0.start_of_spin_message.size =
  otcmarkets_overnight_retransmission_link_v1_0.spin_type.size + 
  otcmarkets_overnight_retransmission_link_v1_0.spin_start_time_milli.size + 
  otcmarkets_overnight_retransmission_link_v1_0.spin_last_seq_num.size

-- Display: Start Of Spin Message
otcmarkets_overnight_retransmission_link_v1_0.start_of_spin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Spin Message
otcmarkets_overnight_retransmission_link_v1_0.start_of_spin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Spin Type: Binary Byte
  index, spin_type = otcmarkets_overnight_retransmission_link_v1_0.spin_type.dissect(buffer, index, packet, parent)

  -- Spin Start Time Milli: Binary Long
  index, spin_start_time_milli = otcmarkets_overnight_retransmission_link_v1_0.spin_start_time_milli.dissect(buffer, index, packet, parent)

  -- Spin Last Seq Num: Binary Integer
  index, spin_last_seq_num = otcmarkets_overnight_retransmission_link_v1_0.spin_last_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Spin Message
otcmarkets_overnight_retransmission_link_v1_0.start_of_spin_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.start_of_spin_message, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.start_of_spin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.start_of_spin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.start_of_spin_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

otcmarkets_overnight_retransmission_link_v1_0.payload = {}

-- Dispatch: Payload
otcmarkets_overnight_retransmission_link_v1_0.payload.dispatch = {
  [11] = otcmarkets_overnight_retransmission_link_v1_0.start_of_spin_message.dissect,
  [12] = otcmarkets_overnight_retransmission_link_v1_0.end_of_spin_message.dissect,
  [20] = otcmarkets_overnight_retransmission_link_v1_0.trading_session_message.dissect,
  [9] = otcmarkets_overnight_retransmission_link_v1_0.security_message.dissect,
  [21] = otcmarkets_overnight_retransmission_link_v1_0.order_add_message.dissect,
  [22] = otcmarkets_overnight_retransmission_link_v1_0.order_update_message.dissect,
  [23] = otcmarkets_overnight_retransmission_link_v1_0.order_delete_message.dissect,
  [24] = otcmarkets_overnight_retransmission_link_v1_0.order_execution_message.dissect,
  [25] = otcmarkets_overnight_retransmission_link_v1_0.order_execution_with_price_message.dissect,
  [26] = otcmarkets_overnight_retransmission_link_v1_0.trade_message.dissect,
  [27] = otcmarkets_overnight_retransmission_link_v1_0.top_of_book_message.dissect,
  [28] = otcmarkets_overnight_retransmission_link_v1_0.imbalance_message.dissect,
  [74] = otcmarkets_overnight_retransmission_link_v1_0.system_recovery_event_message.dissect,
  [108] = otcmarkets_overnight_retransmission_link_v1_0.login_request_message.dissect,
  [97] = otcmarkets_overnight_retransmission_link_v1_0.login_response_message.dissect,
  [114] = otcmarkets_overnight_retransmission_link_v1_0.retransmission_request_message.dissect,
  [98] = otcmarkets_overnight_retransmission_link_v1_0.retransmission_response_message.dissect,
  [115] = otcmarkets_overnight_retransmission_link_v1_0.spin_request_message.dissect,
  [99] = otcmarkets_overnight_retransmission_link_v1_0.spin_response_message.dissect,
  [116] = otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_request_message.dissect,
  [100] = otcmarkets_overnight_retransmission_link_v1_0.enhanced_spin_response_message.dissect,
  [104] = otcmarkets_overnight_retransmission_link_v1_0.heartbeat_message.dissect,
}

-- Dissect: Payload
otcmarkets_overnight_retransmission_link_v1_0.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = otcmarkets_overnight_retransmission_link_v1_0.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: MoonAts Tcp Message Header

otcmarkets_overnight_retransmission_link_v1_0.message_header = {}

-- Size: Message Header
otcmarkets_overnight_retransmission_link_v1_0.message_header.size =
  otcmarkets_overnight_retransmission_link_v1_0.message_size.size + 
  otcmarkets_overnight_retransmission_link_v1_0.message_type.size

-- Display: Message Header
otcmarkets_overnight_retransmission_link_v1_0.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
otcmarkets_overnight_retransmission_link_v1_0.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: 2 Byte Unsigned Fixed Width Integer
  index, message_size = otcmarkets_overnight_retransmission_link_v1_0.message_size.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 22 values
  index, message_type = otcmarkets_overnight_retransmission_link_v1_0.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
otcmarkets_overnight_retransmission_link_v1_0.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.message_header, buffer(offset, 0))
    local index = otcmarkets_overnight_retransmission_link_v1_0.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_overnight_retransmission_link_v1_0.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_overnight_retransmission_link_v1_0.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: MoonAts Tcp Recovery Message

otcmarkets_overnight_retransmission_link_v1_0.message = {}

-- Display: Message
otcmarkets_overnight_retransmission_link_v1_0.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
otcmarkets_overnight_retransmission_link_v1_0.message.fields = function(buffer, offset, packet, parent, size_of_message)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = otcmarkets_overnight_retransmission_link_v1_0.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 22 branches
  index = otcmarkets_overnight_retransmission_link_v1_0.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
otcmarkets_overnight_retransmission_link_v1_0.message.dissect = function(buffer, offset, packet, parent, size_of_message)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(otcmarkets_overnight_retransmission_link_v1_0.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_otcmarkets_overnight_retransmission_link_v1_0.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_otcmarkets_overnight_retransmission_link_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = otcmarkets_overnight_retransmission_link_v1_0.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(otcmarkets_overnight_retransmission_link_v1_0.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_otcmarkets_overnight_retransmission_link_v1_0.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_otcmarkets_overnight_retransmission_link_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Packet: MoonAts Tcp Recovery Packet

otcmarkets_overnight_retransmission_link_v1_0.packet = {}

-- Verify required size of Tcp packet
otcmarkets_overnight_retransmission_link_v1_0.packet.requiredsize = function(buffer)
  return buffer:len() >= otcmarkets_overnight_retransmission_link_v1_0.message_header.size
end

-- Dissect Packet
otcmarkets_overnight_retransmission_link_v1_0.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_otcmarkets_overnight_retransmission_link_v1_0.experts.undecoded, "Message Size runs past the end of the payload")
      break
    end

    -- Dependency element: Message Size
    local message_size = buffer(index, 2):uint()

    -- Stop where the size cannot hold what it is read from
    if message_size < 3 then
      parent:add_proto_expert_info(omi_otcmarkets_overnight_retransmission_link_v1_0.experts.message_size_too_small, "Message of "..message_size.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = otcmarkets_overnight_retransmission_link_v1_0.message.dissect(buffer, index, packet, parent, message_size)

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
function omi_otcmarkets_overnight_retransmission_link_v1_0.init()
end

-- Dissector for OtcMarkets Overnight Retransmission Link 1.0
function omi_otcmarkets_overnight_retransmission_link_v1_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_otcmarkets_overnight_retransmission_link_v1_0.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_otcmarkets_overnight_retransmission_link_v1_0, buffer(), omi_otcmarkets_overnight_retransmission_link_v1_0.description, "("..buffer:len().." Bytes)")
  return otcmarkets_overnight_retransmission_link_v1_0.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
otcmarkets_overnight_retransmission_link_v1_0.packet.fingerprint = function(buffer)
  if buffer:len() < 3 then
    return false
  end

  local message_type = buffer(2, 1):uint()

  -- Start Of Spin Message
  if message_type == 11 then
    return true
  end

  -- End Of Spin Message
  if message_type == 12 then
    return true
  end

  -- Trading Session Message
  if message_type == 20 then
    return true
  end

  -- Security Message
  if message_type == 9 then
    return true
  end

  -- Order Add Message
  if message_type == 21 then
    return true
  end

  -- Order Update Message
  if message_type == 22 then
    return true
  end

  -- Order Delete Message
  if message_type == 23 then
    return true
  end

  -- Order Execution Message
  if message_type == 24 then
    return true
  end

  -- Order Execution With Price Message
  if message_type == 25 then
    return true
  end

  -- Trade Message
  if message_type == 26 then
    return true
  end

  -- Top Of Book Message
  if message_type == 27 then
    return true
  end

  -- Imbalance Message
  if message_type == 28 then
    return true
  end

  -- System Recovery Event Message
  if message_type == 74 then
    return true
  end

  -- Login Request Message
  if message_type == 108 then
    return true
  end

  -- Login Response Message
  if message_type == 97 then
    return true
  end

  -- Retransmission Request Message
  if message_type == 114 then
    return true
  end

  -- Retransmission Response Message
  if message_type == 98 then
    return true
  end

  -- Spin Request Message
  if message_type == 115 then
    return true
  end

  -- Spin Response Message
  if message_type == 99 then
    return true
  end

  -- Enhanced Spin Request Message
  if message_type == 116 then
    return true
  end

  -- Enhanced Spin Response Message
  if message_type == 100 then
    return true
  end

  -- Heartbeat Message
  if message_type == 104 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for OtcMarkets Overnight Retransmission Link 1.0 (Tcp)
local function omi_otcmarkets_overnight_retransmission_link_v1_0_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not otcmarkets_overnight_retransmission_link_v1_0.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not otcmarkets_overnight_retransmission_link_v1_0.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_otcmarkets_overnight_retransmission_link_v1_0
  omi_otcmarkets_overnight_retransmission_link_v1_0.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for OtcMarkets Overnight Retransmission Link 1.0
omi_otcmarkets_overnight_retransmission_link_v1_0:register_heuristic("tcp", omi_otcmarkets_overnight_retransmission_link_v1_0_tcp_heuristic)

-- Register OtcMarkets Overnight Retransmission Link 1.0 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_otcmarkets_overnight_retransmission_link_v1_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: OTC Markets Group
--   Version: 1.0
--   Date: Wednesday, April 1, 2026
--   Specification: OTC-Link-Overnight-OTC-MD-Specification.pdf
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
