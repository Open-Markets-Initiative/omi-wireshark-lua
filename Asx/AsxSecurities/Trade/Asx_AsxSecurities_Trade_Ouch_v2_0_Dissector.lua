-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Asx AsxSecurities Trade Ouch 2.0 Protocol
local omi_asx_asxsecurities_trade_ouch_v2_0 = Proto("Omi.Asx.AsxSecurities.Trade.Ouch.v2.0", "Asx AsxSecurities Trade Ouch 2.0")

-- Protocol table
local asx_asxsecurities_trade_ouch_v2_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Asx AsxSecurities Trade Ouch 2.0 Fields
omi_asx_asxsecurities_trade_ouch_v2_0.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "asx.asxsecurities.trade.ouch.v2.0.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.accepted_session = ProtoField.new("Accepted Session", "asx.asxsecurities.trade.ouch.v2.0.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.capacity_of_participant = ProtoField.new("Capacity Of Participant", "asx.asxsecurities.trade.ouch.v2.0.capacityofparticipant", ftypes.STRING, nil, nil, nil, "Capacity of the participant.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.clearing_participant = ProtoField.new("Clearing Participant", "asx.asxsecurities.trade.ouch.v2.0.clearingparticipant", ftypes.STRING, nil, nil, nil, "Clearing participant identifier.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.client_account = ProtoField.new("Client Account", "asx.asxsecurities.trade.ouch.v2.0.clientaccount", ftypes.STRING, nil, nil, nil, "Client – a free text field typically used by the customer to indicate the ultimate client making the order.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.client_packet_type = ProtoField.new("Packet Type", "asx.asxsecurities.trade.ouch.v2.0.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.crossing_dealing_capacity = ProtoField.new("Crossing Dealing Capacity", "asx.asxsecurities.trade.ouch.v2.0.crossingdealingcapacity", ftypes.UINT8, nil, base.DEC, 0x06)
omi_asx_asxsecurities_trade_ouch_v2_0.fields.crossing_key = ProtoField.new("Crossing Key", "asx.asxsecurities.trade.ouch.v2.0.crossingkey", ftypes.UINT32, nil, nil, nil, "Crossing key for Unintentional Crossing Prevention. When two orders from the same customer with the same crossing key trade out, the resulting trade is treated like a booked transaction and not published to the market as a trade. 0 (zero) means no Unintentional Crossing Prevention for this order.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.customer_info = ProtoField.new("Customer Info", "asx.asxsecurities.trade.ouch.v2.0.customerinfo", ftypes.STRING, nil, nil, nil, "Customer information – a free text field typically used by the customer to indicate the own order identifier.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.deal_source = ProtoField.new("Deal Source", "asx.asxsecurities.trade.ouch.v2.0.dealsource", ftypes.UINT16, nil, nil, nil, "The deal source is a numeric code that gives information about how the execution took place. The code matches the deal_source_c variable disseminated in the ASX Trade Open Interface. Applicable values for OUCH: 1 = Single series to single series auto-matched during continuous trading. 20 = Single series to single series auto-matched during an auction. 36 = Tailor made combination match. 43 = Combination order matched against outright legs. 44 = Booked transaction resulting from Unintentional Crossing Prevention. 45 = Booked transaction resulting from Unintentional Crossing Prevention during an auction. 46 = Centre Point Preference Matched trade. 47 = Centre Point trade. 48 = Centre Point booked transaction resulting from Unintentional Crossing Prevention. 49 = Reserved for future use. 50 = Block Trade. 51 = Preference Block Trade. 52 = Reserved for future use).")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.debug_text = ProtoField.new("Debug Text", "asx.asxsecurities.trade.ouch.v2.0.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.directed_wholesale = ProtoField.new("Directed Wholesale", "asx.asxsecurities.trade.ouch.v2.0.directedwholesale", ftypes.STRING, nil, nil, nil, "Directed wholesale indicator for agency orders and transactions.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.exchange_info = ProtoField.new("Exchange Info", "asx.asxsecurities.trade.ouch.v2.0.exchangeinfo", ftypes.STRING, nil, nil, nil, "A free text field used at the customer's discretion.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.execution_venue = ProtoField.new("Execution Venue", "asx.asxsecurities.trade.ouch.v2.0.executionvenue", ftypes.STRING, nil, nil, nil, "Execution venue.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.existing_order_token = ProtoField.new("Existing Order Token", "asx.asxsecurities.trade.ouch.v2.0.existingordertoken", ftypes.STRING, nil, nil, nil, "The original order token used when the order was entered, not from any prior amendments.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.filler = ProtoField.new("Filler", "asx.asxsecurities.trade.ouch.v2.0.filler", ftypes.STRING, nil, nil, nil, "Ignore, not currently used.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.intermediary_id = ProtoField.new("Intermediary Id", "asx.asxsecurities.trade.ouch.v2.0.intermediaryid", ftypes.STRING, nil, nil, nil, "Intermediary identifier for agency orders and transactions.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.match_attributes = ProtoField.new("Match Attributes", "asx.asxsecurities.trade.ouch.v2.0.matchattributes", ftypes.STRING, nil, nil, nil, "Match attributes of the executed order")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.match_id = ProtoField.new("Match Id", "asx.asxsecurities.trade.ouch.v2.0.matchid", ftypes.BYTES, nil, nil, nil, "Assigned by ASX Trade to each match executed.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.minimum_acceptable_quantity = ProtoField.new("Minimum Acceptable Quantity", "asx.asxsecurities.trade.ouch.v2.0.minimumacceptablequantity", ftypes.UINT64, nil, nil, nil, "MAQ of Centre Point Block order, Any Price Block order or Limit Sweep order when executing in Centre Point. Specifies the minimum quantity that must be traded in each execution cycle.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.open_close = ProtoField.new("Open Close", "asx.asxsecurities.trade.ouch.v2.0.openclose", ftypes.UINT8, nil, nil, nil, "Not used by ASX. Set to zero.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.order_book_id = ProtoField.new("Order Book Id", "asx.asxsecurities.trade.ouch.v2.0.orderbookid", ftypes.UINT32, nil, nil, nil, "Order book identifier (i.e. the instrument identifier).")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.order_id = ProtoField.new("Order Id", "asx.asxsecurities.trade.ouch.v2.0.orderid", ftypes.UINT64, nil, nil, nil, "The order identifier assigned to the order by ASX Trade.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.order_origin = ProtoField.new("Order Origin", "asx.asxsecurities.trade.ouch.v2.0.orderorigin", ftypes.STRING, nil, nil, nil, "Origin or order information for agency orders and transactions.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.order_state = ProtoField.new("Order State", "asx.asxsecurities.trade.ouch.v2.0.orderstate", ftypes.UINT8, nil, nil, nil, "Current state of the order.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.order_token = ProtoField.new("Order Token", "asx.asxsecurities.trade.ouch.v2.0.ordertoken", ftypes.STRING, nil, nil, nil, "Client-generated order identifier")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.ouch_order_type = ProtoField.new("Ouch Order Type", "asx.asxsecurities.trade.ouch.v2.0.ouchordertype", ftypes.STRING)
omi_asx_asxsecurities_trade_ouch_v2_0.fields.packet_length = ProtoField.new("Packet Length", "asx.asxsecurities.trade.ouch.v2.0.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.passive_aggressive_indicator = ProtoField.new("Passive Aggressive Indicator", "asx.asxsecurities.trade.ouch.v2.0.passiveaggressiveindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Last Traded Price")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.password = ProtoField.new("Password", "asx.asxsecurities.trade.ouch.v2.0.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.previous_order_token = ProtoField.new("Previous Order Token", "asx.asxsecurities.trade.ouch.v2.0.previousordertoken", ftypes.STRING, nil, nil, nil, "The original order token used when the order was entered, not from any prior amendments.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.price = ProtoField.new("Price", "asx.asxsecurities.trade.ouch.v2.0.price", ftypes.DOUBLE, nil, nil, nil, "Price of the order (signed integer)")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.quantity = ProtoField.new("Quantity", "asx.asxsecurities.trade.ouch.v2.0.quantity", ftypes.UINT64, nil, nil, nil, "Order quantity")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.reason = ProtoField.new("Reason", "asx.asxsecurities.trade.ouch.v2.0.reason", ftypes.UINT8, nil, nil, nil, "The reason for the cancellation.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.reject_code = ProtoField.new("Reject Code", "asx.asxsecurities.trade.ouch.v2.0.rejectcode", ftypes.UINT32, nil, nil, nil, "ASX Trade error code.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "asx.asxsecurities.trade.ouch.v2.0.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.replacement_order_token = ProtoField.new("Replacement Order Token", "asx.asxsecurities.trade.ouch.v2.0.replacementordertoken", ftypes.STRING, nil, nil, nil, "The original order token used when the order was entered, or the replacement order token from any prior amendments.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "asx.asxsecurities.trade.ouch.v2.0.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.requested_session = ProtoField.new("Requested Session", "asx.asxsecurities.trade.ouch.v2.0.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.reserved = ProtoField.new("Reserved", "asx.asxsecurities.trade.ouch.v2.0.reserved", ftypes.UINT8, nil, base.DEC, 0xF8)
omi_asx_asxsecurities_trade_ouch_v2_0.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "asx.asxsecurities.trade.ouch.v2.0.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.server_packet_type = ProtoField.new("Packet Type", "asx.asxsecurities.trade.ouch.v2.0.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.short_sell_quantity = ProtoField.new("Short Sell Quantity", "asx.asxsecurities.trade.ouch.v2.0.shortsellquantity", ftypes.UINT64, nil, nil, nil, "For short sell orders, the portion of the quantity that is short.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.side = ProtoField.new("Side", "asx.asxsecurities.trade.ouch.v2.0.side", ftypes.STRING, nil, nil, nil, "The type of order being entered.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.time_in_force = ProtoField.new("Time In Force", "asx.asxsecurities.trade.ouch.v2.0.timeinforce", ftypes.UINT8, nil, nil, nil, "The time validity of the order.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.timestamp_nanoseconds_utc = ProtoField.new("Timestamp Nanoseconds", "asx.asxsecurities.trade.ouch.v2.0.timestampnanoseconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "UNIX time (number of nanoseconds since 1970-01-01 00:00:00 UTC).")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.timestamp_nanoseconds = ProtoField.new("Timestamp Nanoseconds", "asx.asxsecurities.trade.ouch.v2.0.timestampnanoseconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "UNIX time (number of nanoseconds since 1970-01-01 00:00:00 UTC).")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.trade_price = ProtoField.new("Trade Price", "asx.asxsecurities.trade.ouch.v2.0.tradeprice", ftypes.DOUBLE, nil, nil, nil, "Price that the order traded at (signed integer). Note: Number of decimals is specified in the ITCH Order Book Directory message: ASX Trade ITCH and Glimpse Specification. The number of decimal places for prices in ASX Trade OUCH is universally set to two decimal places, regardless of the configured number of decimal places for the instrument in ASX Trade.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.traded_quantity = ProtoField.new("Traded Quantity", "asx.asxsecurities.trade.ouch.v2.0.tradedquantity", ftypes.UINT64, nil, nil, nil, "Quantity that traded.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "asx.asxsecurities.trade.ouch.v2.0.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.username = ProtoField.new("Username", "asx.asxsecurities.trade.ouch.v2.0.username", ftypes.STRING, nil, nil, nil, "Session username")

-- Asx AsxSecurities Trade Ouch 2.0 Framing
omi_asx_asxsecurities_trade_ouch_v2_0.fields.client_packet = ProtoField.new("Packet", "asx.asxsecurities.trade.ouch.v2.0.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.client_packet_header = ProtoField.new("Packet Header", "asx.asxsecurities.trade.ouch.v2.0.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "asx.asxsecurities.trade.ouch.v2.0.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.server_packet = ProtoField.new("Packet", "asx.asxsecurities.trade.ouch.v2.0.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.server_packet_header = ProtoField.new("Packet Header", "asx.asxsecurities.trade.ouch.v2.0.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "asx.asxsecurities.trade.ouch.v2.0.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Asx AsxSecurities Trade 2.0 Application Messages
omi_asx_asxsecurities_trade_ouch_v2_0.fields.cancel_by_order_id_message = ProtoField.new("Cancel By Order Id Message", "asx.asxsecurities.trade.ouch.v2.0.cancelbyorderidmessage", ftypes.STRING, nil, nil, nil, "The Cancel By Order ID message is used to cancel an existing own customer order that was entered with ASX Trade OUCH or another protocol (for example the OMNet API), using the order ID to identify the order being cancelled. The response to a successful Cancel By Order ID message is an Order Cancelled message. If the cancellation is rejected, the Order Rejected message will be returned.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.cancel_order_message = ProtoField.new("Cancel Order Message", "asx.asxsecurities.trade.ouch.v2.0.cancelordermessage", ftypes.STRING, nil, nil, nil, "The Cancel Order message is used to cancel an existing order that was entered with ASX Trade OUCH, using the order token to identify the order being cancelled. The response to a successful Cancel Order message is an Order Cancelled message. If the cancellation is rejected, the Order Rejected message will be returned.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.enter_order_message = ProtoField.new("Enter Order Message", "asx.asxsecurities.trade.ouch.v2.0.enterordermessage", ftypes.STRING, nil, nil, nil, "The Enter Order message is used to enter a new order into the market. The response to a successful Enter Order message is an Order Accepted message. If the order is rejected, the Order Rejected message will be returned.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.order_accepted_message = ProtoField.new("Order Accepted Message", "asx.asxsecurities.trade.ouch.v2.0.orderacceptedmessage", ftypes.STRING, nil, nil, nil, "The Order Accepted message acknowledges the receipt and acceptance of a valid Enter Order message. The data fields from the Enter Order message are echoed back in the Order Accepted message, but some of the accepted values may differ from the entered values for some fields, depending on the state of the order. If the order for example traded immediately at entry, the Order Accepted message will show the state of the order after the trade.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.order_cancelled_message = ProtoField.new("Order Cancelled Message", "asx.asxsecurities.trade.ouch.v2.0.ordercancelledmessage", ftypes.STRING, nil, nil, nil, "The Order Cancelled message informs the ASX Trade OUCH user that an order has been cancelled. This could be to acknowledge a Cancel Order or Cancel By Order Id message, or it could be as a result of system cancellation of an order.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.order_executed_message = ProtoField.new("Order Executed Message", "asx.asxsecurities.trade.ouch.v2.0.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "The Order Executed message is returned when an order partially or fully trades.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.order_rejected_message = ProtoField.new("Order Rejected Message", "asx.asxsecurities.trade.ouch.v2.0.orderrejectedmessage", ftypes.STRING, nil, nil, nil, "This message is returned when an Enter Order, Replace Order, Cancel Order or Cancel By Order ID message is rejected")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.order_replaced_message = ProtoField.new("Order Replaced Message", "asx.asxsecurities.trade.ouch.v2.0.orderreplacedmessage", ftypes.STRING, nil, nil, nil, "The Order Replaced message acknowledges the receipt and acceptance of a valid Replace Order message.")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.replace_order_message = ProtoField.new("Replace Order Message", "asx.asxsecurities.trade.ouch.v2.0.replaceordermessage", ftypes.STRING, nil, nil, nil, "The Replace Order message is used to amend an existing order that was entered with ASX Trade OUCH. The response to a successful Replace Order message is an Order Replaced message. If the amendment is rejected, the Order Rejected message will be returned.")

-- Asx AsxSecurities Trade 2.0 Session Messages
omi_asx_asxsecurities_trade_ouch_v2_0.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "asx.asxsecurities.trade.ouch.v2.0.clientheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.debug_packet = ProtoField.new("Debug Packet", "asx.asxsecurities.trade.ouch.v2.0.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.end_of_session = ProtoField.new("End Of Session", "asx.asxsecurities.trade.ouch.v2.0.endofsession", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "asx.asxsecurities.trade.ouch.v2.0.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "asx.asxsecurities.trade.ouch.v2.0.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.login_request_packet = ProtoField.new("Login Request Packet", "asx.asxsecurities.trade.ouch.v2.0.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.logout_request = ProtoField.new("Logout Request", "asx.asxsecurities.trade.ouch.v2.0.logoutrequest", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "asx.asxsecurities.trade.ouch.v2.0.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "asx.asxsecurities.trade.ouch.v2.0.serverheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_asx_asxsecurities_trade_ouch_v2_0.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "asx.asxsecurities.trade.ouch.v2.0.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Asx AsxSecurities Trade Ouch 2.0 Generated Fields
omi_asx_asxsecurities_trade_ouch_v2_0.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "asx.asxsecurities.trade.ouch.v2.0.sequenceddatapacketsequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_asx_asxsecurities_trade_ouch_v2_0.experts.not_a_number = ProtoExpert.new("asx.asxsecurities.trade.ouch.v2.0.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_asx_asxsecurities_trade_ouch_v2_0.experts.undecoded = ProtoExpert.new("asx.asxsecurities.trade.ouch.v2.0.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_asx_asxsecurities_trade_ouch_v2_0.experts.trailing_bytes = ProtoExpert.new("asx.asxsecurities.trade.ouch.v2.0.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_asx_asxsecurities_trade_ouch_v2_0.experts.packet_length_too_small = ProtoExpert.new("asx.asxsecurities.trade.ouch.v2.0.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Asx AsxSecurities Trade Ouch 2.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
asx_asxsecurities_trade_ouch_v2_0.timestamp_format = 3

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

-- Asx AsxSecurities Trade Ouch 2.0 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.sequences = true

-- Register Asx AsxSecurities Trade Ouch 2.0 Show Options
omi_asx_asxsecurities_trade_ouch_v2_0.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_asx_asxsecurities_trade_ouch_v2_0.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_asx_asxsecurities_trade_ouch_v2_0.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_asx_asxsecurities_trade_ouch_v2_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_asx_asxsecurities_trade_ouch_v2_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_asx_asxsecurities_trade_ouch_v2_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_asx_asxsecurities_trade_ouch_v2_0.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_asx_asxsecurities_trade_ouch_v2_0.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_asx_asxsecurities_trade_ouch_v2_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_asx_asxsecurities_trade_ouch_v2_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_asx_asxsecurities_trade_ouch_v2_0.prefs.show_application_messages then
    show.application_messages = omi_asx_asxsecurities_trade_ouch_v2_0.prefs.show_application_messages
  end
  if show.headers ~= omi_asx_asxsecurities_trade_ouch_v2_0.prefs.show_headers then
    show.headers = omi_asx_asxsecurities_trade_ouch_v2_0.prefs.show_headers
  end
  if show.session_messages ~= omi_asx_asxsecurities_trade_ouch_v2_0.prefs.show_session_messages then
    show.session_messages = omi_asx_asxsecurities_trade_ouch_v2_0.prefs.show_session_messages
  end
  if show.structs ~= omi_asx_asxsecurities_trade_ouch_v2_0.prefs.show_structs then
    show.structs = omi_asx_asxsecurities_trade_ouch_v2_0.prefs.show_structs
  end
  if show.sequences ~= omi_asx_asxsecurities_trade_ouch_v2_0.prefs.show_sequences then
    show.sequences = omi_asx_asxsecurities_trade_ouch_v2_0.prefs.show_sequences
  end
  if asx_asxsecurities_trade_ouch_v2_0.timestamp_format ~= omi_asx_asxsecurities_trade_ouch_v2_0.prefs.timestamp_format then
    asx_asxsecurities_trade_ouch_v2_0.timestamp_format = omi_asx_asxsecurities_trade_ouch_v2_0.prefs.timestamp_format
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
asx_asxsecurities_trade_ouch_v2_0.conversation = {}
asx_asxsecurities_trade_ouch_v2_0.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
asx_asxsecurities_trade_ouch_v2_0.stream_frame = nil
asx_asxsecurities_trade_ouch_v2_0.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
asx_asxsecurities_trade_ouch_v2_0.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
asx_asxsecurities_trade_ouch_v2_0.conversation.data = function(packet)
  local key = asx_asxsecurities_trade_ouch_v2_0.conversation.key(packet)
  local data = asx_asxsecurities_trade_ouch_v2_0.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    asx_asxsecurities_trade_ouch_v2_0.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
asx_asxsecurities_trade_ouch_v2_0.conversation.current = nil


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
-- Asx AsxSecurities Trade Ouch 2.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

asx_asxsecurities_trade_ouch_v2_0.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
asx_asxsecurities_trade_ouch_v2_0.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
asx_asxsecurities_trade_ouch_v2_0.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
asx_asxsecurities_trade_ouch_v2_0.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_asx_asxsecurities_trade_ouch_v2_0.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = asx_asxsecurities_trade_ouch_v2_0.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

asx_asxsecurities_trade_ouch_v2_0.accepted_session = {}

-- Size: Accepted Session
asx_asxsecurities_trade_ouch_v2_0.accepted_session.size = 10

-- Display: Accepted Session
asx_asxsecurities_trade_ouch_v2_0.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
asx_asxsecurities_trade_ouch_v2_0.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = asx_asxsecurities_trade_ouch_v2_0.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Capacity Of Participant: Capacity of the participant.

asx_asxsecurities_trade_ouch_v2_0.capacity_of_participant = {}

-- Size: Capacity Of Participant
asx_asxsecurities_trade_ouch_v2_0.capacity_of_participant.size = 1

-- Parse: Capacity Of Participant
asx_asxsecurities_trade_ouch_v2_0.capacity_of_participant.parse = TvbRange.string

-- Display: Capacity Of Participant
asx_asxsecurities_trade_ouch_v2_0.capacity_of_participant.labels = {
  ["A"] = "Capacity Of Participant: Agency (A)",
  ["P"] = "Capacity Of Participant: Principal (P)",
  ["M"] = "Capacity Of Participant: Mixed Agency And Principal (M)",
}

asx_asxsecurities_trade_ouch_v2_0.capacity_of_participant.display = function(value)
  return asx_asxsecurities_trade_ouch_v2_0.capacity_of_participant.labels[value] or "Capacity Of Participant: Unknown("..value..")"
end

-- Dissect: Capacity Of Participant
asx_asxsecurities_trade_ouch_v2_0.capacity_of_participant.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.capacity_of_participant.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.capacity_of_participant.parse(range, ENC_ISO_8859_1)
  local display = asx_asxsecurities_trade_ouch_v2_0.capacity_of_participant.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.capacity_of_participant, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clearing Participant: Clearing participant identifier.

asx_asxsecurities_trade_ouch_v2_0.clearing_participant = {}

-- Size: Clearing Participant
asx_asxsecurities_trade_ouch_v2_0.clearing_participant.size = 1

-- Parse: Clearing Participant
asx_asxsecurities_trade_ouch_v2_0.clearing_participant.parse = TvbRange.string

-- Display: Clearing Participant
asx_asxsecurities_trade_ouch_v2_0.clearing_participant.display = function(value)
  return "Clearing Participant: "..value
end

-- Dissect: Clearing Participant
asx_asxsecurities_trade_ouch_v2_0.clearing_participant.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.clearing_participant.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.clearing_participant.parse(range, ENC_ISO_8859_1)
  local display = asx_asxsecurities_trade_ouch_v2_0.clearing_participant.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.clearing_participant, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Account: Client – a free text field typically used by the customer to indicate the
-- ultimate client making the order.

asx_asxsecurities_trade_ouch_v2_0.client_account = {}

-- Size: Client Account
asx_asxsecurities_trade_ouch_v2_0.client_account.size = 10

-- Display: Client Account
asx_asxsecurities_trade_ouch_v2_0.client_account.display = function(value)
  return "Client Account: "..value
end

-- Dissect: Client Account
asx_asxsecurities_trade_ouch_v2_0.client_account.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.client_account.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_ouch_v2_0.client_account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.client_account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type sent by the client

asx_asxsecurities_trade_ouch_v2_0.client_packet_type = {}

-- Size: Client Packet Type
asx_asxsecurities_trade_ouch_v2_0.client_packet_type.size = 1

-- Parse: Client Packet Type
asx_asxsecurities_trade_ouch_v2_0.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
asx_asxsecurities_trade_ouch_v2_0.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

asx_asxsecurities_trade_ouch_v2_0.client_packet_type.display = function(value)
  return asx_asxsecurities_trade_ouch_v2_0.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
asx_asxsecurities_trade_ouch_v2_0.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.client_packet_type.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.client_packet_type.parse(range)
  local display = asx_asxsecurities_trade_ouch_v2_0.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Crossing Key: Crossing key for Unintentional Crossing Prevention. When two orders from the same
-- customer with the same crossing key trade out, the resulting trade is treated like a booked
-- transaction and not published to the market as a trade. 0 (zero) means no Unintentional Crossing
-- Prevention for this order.

asx_asxsecurities_trade_ouch_v2_0.crossing_key = {}

-- Size: Crossing Key
asx_asxsecurities_trade_ouch_v2_0.crossing_key.size = 4

-- Parse: Crossing Key
asx_asxsecurities_trade_ouch_v2_0.crossing_key.parse = TvbRange.uint

-- Display: Crossing Key
asx_asxsecurities_trade_ouch_v2_0.crossing_key.display = function(value)
  return "Crossing Key: "..value
end

-- Dissect: Crossing Key
asx_asxsecurities_trade_ouch_v2_0.crossing_key.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.crossing_key.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.crossing_key.parse(range)
  local display = asx_asxsecurities_trade_ouch_v2_0.crossing_key.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.crossing_key, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Info: Customer information – a free text field typically used by the customer to
-- indicate the own order identifier.

asx_asxsecurities_trade_ouch_v2_0.customer_info = {}

-- Size: Customer Info
asx_asxsecurities_trade_ouch_v2_0.customer_info.size = 15

-- Display: Customer Info
asx_asxsecurities_trade_ouch_v2_0.customer_info.display = function(value)
  return "Customer Info: "..value
end

-- Dissect: Customer Info
asx_asxsecurities_trade_ouch_v2_0.customer_info.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.customer_info.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_ouch_v2_0.customer_info.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.customer_info, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Deal Source: The deal source is a numeric code that gives information about how the execution
-- took place. The code matches the deal_source_c variable disseminated in the ASX Trade Open
-- Interface. Applicable values for OUCH: 1 = Single series to single series auto-matched during
-- continuous trading. 20 = Single series to single series auto-matched during an auction. 36 =
-- Tailor made combination match. 43 = Combination order matched against outright legs. 44 = Booked
-- transaction resulting from Unintentional Crossing Prevention. 45 = Booked transaction resulting
-- from Unintentional Crossing Prevention during an auction. 46 = Centre Point Preference Matched
-- trade. 47 = Centre Point trade. 48 = Centre Point booked transaction resulting from Unintentional
-- Crossing Prevention. 49 = Reserved for future use. 50 = Block Trade. 51 = Preference Block Trade.
-- 52 = Reserved for future use).

asx_asxsecurities_trade_ouch_v2_0.deal_source = {}

-- Size: Deal Source
asx_asxsecurities_trade_ouch_v2_0.deal_source.size = 2

-- Parse: Deal Source
asx_asxsecurities_trade_ouch_v2_0.deal_source.parse = TvbRange.uint

-- Display: Deal Source
asx_asxsecurities_trade_ouch_v2_0.deal_source.labels = {
  [1] = "Deal Source: Continuous Auto Match (1)",
  [20] = "Deal Source: Auction Auto Match (20)",
  [36] = "Deal Source: Tailor Made Combination Match (36)",
  [43] = "Deal Source: Combination Order Matched Against Outright Legs (43)",
  [44] = "Deal Source: Booked UCP Transaction (44)",
  [45] = "Deal Source: Booked UCP Auction Transaction (45)",
  [46] = "Deal Source: Centre Point Preference Matched Trade (46)",
  [47] = "Deal Source: Centre Point Trade (47)",
  [48] = "Deal Source: Centre Point Booked UCP (48)",
  [49] = "Deal Source: Reserved 49 (49)",
  [50] = "Deal Source: Block Trade (50)",
  [51] = "Deal Source: Preference Block Trade (51)",
  [52] = "Deal Source: Reserved 52 (52)",
}

asx_asxsecurities_trade_ouch_v2_0.deal_source.display = function(value)
  return asx_asxsecurities_trade_ouch_v2_0.deal_source.labels[value] or "Deal Source: Unknown("..value..")"
end

-- Dissect: Deal Source
asx_asxsecurities_trade_ouch_v2_0.deal_source.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.deal_source.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.deal_source.parse(range)
  local display = asx_asxsecurities_trade_ouch_v2_0.deal_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.deal_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debug Text: Free form human readable text

asx_asxsecurities_trade_ouch_v2_0.debug_text = {}

-- Display: Debug Text
asx_asxsecurities_trade_ouch_v2_0.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
asx_asxsecurities_trade_ouch_v2_0.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = asx_asxsecurities_trade_ouch_v2_0.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.debug_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Directed Wholesale: Directed wholesale indicator for agency orders and transactions.

asx_asxsecurities_trade_ouch_v2_0.directed_wholesale = {}

-- Size: Directed Wholesale
asx_asxsecurities_trade_ouch_v2_0.directed_wholesale.size = 1

-- Parse: Directed Wholesale
asx_asxsecurities_trade_ouch_v2_0.directed_wholesale.parse = TvbRange.string

-- Display: Directed Wholesale
asx_asxsecurities_trade_ouch_v2_0.directed_wholesale.labels = {
  ["Y"] = "Directed Wholesale: True (Y)",
  ["N"] = "Directed Wholesale: False Default (N)",
}

asx_asxsecurities_trade_ouch_v2_0.directed_wholesale.display = function(value)
  return asx_asxsecurities_trade_ouch_v2_0.directed_wholesale.labels[value] or "Directed Wholesale: Unknown("..value..")"
end

-- Dissect: Directed Wholesale
asx_asxsecurities_trade_ouch_v2_0.directed_wholesale.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.directed_wholesale.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.directed_wholesale.parse(range, ENC_ISO_8859_1)
  local display = asx_asxsecurities_trade_ouch_v2_0.directed_wholesale.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.directed_wholesale, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exchange Info: A free text field used at the customer's discretion.

asx_asxsecurities_trade_ouch_v2_0.exchange_info = {}

-- Size: Exchange Info
asx_asxsecurities_trade_ouch_v2_0.exchange_info.size = 32

-- Display: Exchange Info
asx_asxsecurities_trade_ouch_v2_0.exchange_info.display = function(value)
  return "Exchange Info: "..value
end

-- Dissect: Exchange Info
asx_asxsecurities_trade_ouch_v2_0.exchange_info.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.exchange_info.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_ouch_v2_0.exchange_info.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.exchange_info, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Venue: Execution venue.

asx_asxsecurities_trade_ouch_v2_0.execution_venue = {}

-- Size: Execution Venue
asx_asxsecurities_trade_ouch_v2_0.execution_venue.size = 4

-- Display: Execution Venue
asx_asxsecurities_trade_ouch_v2_0.execution_venue.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Execution Venue: No Value"
  end

  return "Execution Venue: "..value
end

-- Dissect: Execution Venue
asx_asxsecurities_trade_ouch_v2_0.execution_venue.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.execution_venue.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_ouch_v2_0.execution_venue.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Execution Venue: No Value"
  end

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.execution_venue, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Existing Order Token: The original order token used when the order was entered, not from any
-- prior amendments.

asx_asxsecurities_trade_ouch_v2_0.existing_order_token = {}

-- Size: Existing Order Token
asx_asxsecurities_trade_ouch_v2_0.existing_order_token.size = 14

-- Display: Existing Order Token
asx_asxsecurities_trade_ouch_v2_0.existing_order_token.display = function(value)
  return "Existing Order Token: "..value
end

-- Dissect: Existing Order Token
asx_asxsecurities_trade_ouch_v2_0.existing_order_token.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.existing_order_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_ouch_v2_0.existing_order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.existing_order_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Filler: Ignore, not currently used.

asx_asxsecurities_trade_ouch_v2_0.filler = {}

-- Size: Filler
asx_asxsecurities_trade_ouch_v2_0.filler.size = 8

-- Display: Filler
asx_asxsecurities_trade_ouch_v2_0.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
asx_asxsecurities_trade_ouch_v2_0.filler.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.filler.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_ouch_v2_0.filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.filler, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Intermediary Id: Intermediary identifier for agency orders and transactions.

asx_asxsecurities_trade_ouch_v2_0.intermediary_id = {}

-- Size: Intermediary Id
asx_asxsecurities_trade_ouch_v2_0.intermediary_id.size = 10

-- Display: Intermediary Id
asx_asxsecurities_trade_ouch_v2_0.intermediary_id.display = function(value)
  return "Intermediary Id: "..value
end

-- Dissect: Intermediary Id
asx_asxsecurities_trade_ouch_v2_0.intermediary_id.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.intermediary_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_ouch_v2_0.intermediary_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.intermediary_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Id: Assigned by ASX Trade to each match executed.

asx_asxsecurities_trade_ouch_v2_0.match_id = {}

-- Size: Match Id
asx_asxsecurities_trade_ouch_v2_0.match_id.size = 12

-- Parse: Match Id
asx_asxsecurities_trade_ouch_v2_0.match_id.parse = TvbRange.bytes

-- Display: Match Id
asx_asxsecurities_trade_ouch_v2_0.match_id.display = function(value)
  return "Match Id: "..value
end

-- Dissect: Match Id
asx_asxsecurities_trade_ouch_v2_0.match_id.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.match_id.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.match_id.parse(range):tohex(false, " ")
  local display = asx_asxsecurities_trade_ouch_v2_0.match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.match_id, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Acceptable Quantity: MAQ of Centre Point Block order, Any Price Block order or Limit
-- Sweep order when executing in Centre Point. Specifies the minimum quantity that must be traded in
-- each execution cycle.

asx_asxsecurities_trade_ouch_v2_0.minimum_acceptable_quantity = {}

-- Size: Minimum Acceptable Quantity
asx_asxsecurities_trade_ouch_v2_0.minimum_acceptable_quantity.size = 8

-- Parse: Minimum Acceptable Quantity
asx_asxsecurities_trade_ouch_v2_0.minimum_acceptable_quantity.parse = TvbRange.uint64

-- Display: Minimum Acceptable Quantity
asx_asxsecurities_trade_ouch_v2_0.minimum_acceptable_quantity.display = function(value)
  return "Minimum Acceptable Quantity: "..value
end

-- Dissect: Minimum Acceptable Quantity
asx_asxsecurities_trade_ouch_v2_0.minimum_acceptable_quantity.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.minimum_acceptable_quantity.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.minimum_acceptable_quantity.parse(range)
  local display = asx_asxsecurities_trade_ouch_v2_0.minimum_acceptable_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.minimum_acceptable_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Close: Not used by ASX. Set to zero.

asx_asxsecurities_trade_ouch_v2_0.open_close = {}

-- Size: Open Close
asx_asxsecurities_trade_ouch_v2_0.open_close.size = 1

-- Parse: Open Close
asx_asxsecurities_trade_ouch_v2_0.open_close.parse = TvbRange.uint

-- Display: Open Close
asx_asxsecurities_trade_ouch_v2_0.open_close.display = function(value)
  return "Open Close: "..value
end

-- Dissect: Open Close
asx_asxsecurities_trade_ouch_v2_0.open_close.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.open_close.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.open_close.parse(range)
  local display = asx_asxsecurities_trade_ouch_v2_0.open_close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.open_close, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Book Id: Order book identifier (i.e. the instrument identifier).

asx_asxsecurities_trade_ouch_v2_0.order_book_id = {}

-- Size: Order Book Id
asx_asxsecurities_trade_ouch_v2_0.order_book_id.size = 4

-- Parse: Order Book Id
asx_asxsecurities_trade_ouch_v2_0.order_book_id.parse = TvbRange.uint

-- Display: Order Book Id
asx_asxsecurities_trade_ouch_v2_0.order_book_id.display = function(value)
  return "Order Book Id: "..value
end

-- Dissect: Order Book Id
asx_asxsecurities_trade_ouch_v2_0.order_book_id.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.order_book_id.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.order_book_id.parse(range)
  local display = asx_asxsecurities_trade_ouch_v2_0.order_book_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.order_book_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: The order identifier assigned to the order by ASX Trade.

asx_asxsecurities_trade_ouch_v2_0.order_id = {}

-- Size: Order Id
asx_asxsecurities_trade_ouch_v2_0.order_id.size = 8

-- Parse: Order Id
asx_asxsecurities_trade_ouch_v2_0.order_id.parse = TvbRange.uint64

-- Display: Order Id
asx_asxsecurities_trade_ouch_v2_0.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
asx_asxsecurities_trade_ouch_v2_0.order_id.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.order_id.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.order_id.parse(range)
  local display = asx_asxsecurities_trade_ouch_v2_0.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Origin: Origin or order information for agency orders and transactions.

asx_asxsecurities_trade_ouch_v2_0.order_origin = {}

-- Size: Order Origin
asx_asxsecurities_trade_ouch_v2_0.order_origin.size = 20

-- Display: Order Origin
asx_asxsecurities_trade_ouch_v2_0.order_origin.display = function(value)
  return "Order Origin: "..value
end

-- Dissect: Order Origin
asx_asxsecurities_trade_ouch_v2_0.order_origin.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.order_origin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_ouch_v2_0.order_origin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.order_origin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order State: Current state of the order.

asx_asxsecurities_trade_ouch_v2_0.order_state = {}

-- Size: Order State
asx_asxsecurities_trade_ouch_v2_0.order_state.size = 1

-- Parse: Order State
asx_asxsecurities_trade_ouch_v2_0.order_state.parse = TvbRange.uint

-- Display: Order State
asx_asxsecurities_trade_ouch_v2_0.order_state.labels = {
  [1] = "Order State: On Book (1)",
  [2] = "Order State: Not On Book (2)",
  [99] = "Order State: Ouch Ownership Lost (99)",
}

asx_asxsecurities_trade_ouch_v2_0.order_state.display = function(value)
  return asx_asxsecurities_trade_ouch_v2_0.order_state.labels[value] or "Order State: Unknown("..value..")"
end

-- Dissect: Order State
asx_asxsecurities_trade_ouch_v2_0.order_state.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.order_state.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.order_state.parse(range)
  local display = asx_asxsecurities_trade_ouch_v2_0.order_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.order_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Token: Client-generated order identifier

asx_asxsecurities_trade_ouch_v2_0.order_token = {}

-- Size: Order Token
asx_asxsecurities_trade_ouch_v2_0.order_token.size = 14

-- Display: Order Token
asx_asxsecurities_trade_ouch_v2_0.order_token.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Order Token: No Value"
  end

  return "Order Token: "..value
end

-- Dissect: Order Token
asx_asxsecurities_trade_ouch_v2_0.order_token.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.order_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_ouch_v2_0.order_token.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Order Token: No Value"
  end

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.order_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ouch Order Type

asx_asxsecurities_trade_ouch_v2_0.ouch_order_type = {}

-- Size: Ouch Order Type
asx_asxsecurities_trade_ouch_v2_0.ouch_order_type.size = 1

-- Parse: Ouch Order Type
asx_asxsecurities_trade_ouch_v2_0.ouch_order_type.parse = TvbRange.string

-- Display: Ouch Order Type
asx_asxsecurities_trade_ouch_v2_0.ouch_order_type.labels = {
  ["Y"] = "Ouch Order Type: Limit Order (Y)",
  ["N"] = "Ouch Order Type: Centre Point Order Mid Point Only (N)",
  ["D"] = "Ouch Order Type: Centre Point Order Dark Limit Order (D)",
  ["S"] = "Ouch Order Type: Sweep Order (S)",
  ["P"] = "Ouch Order Type: Dual Posted Sweep Order (P)",
  ["B"] = "Ouch Order Type: Centre Point Block Order With Single Fill Maq (B)",
  ["F"] = "Ouch Order Type: Centre Point Order With Single Fill Maq (F)",
  ["T"] = "Ouch Order Type: Limit Sweep Order With Single Fill Maq (T)",
  ["C"] = "Ouch Order Type: Any Price Block Order (C)",
  ["E"] = "Ouch Order Type: Any Price Block Order With Single Fill Maq (E)",
}

asx_asxsecurities_trade_ouch_v2_0.ouch_order_type.display = function(value)
  return asx_asxsecurities_trade_ouch_v2_0.ouch_order_type.labels[value] or "Ouch Order Type: Unknown("..value..")"
end

-- Dissect: Ouch Order Type
asx_asxsecurities_trade_ouch_v2_0.ouch_order_type.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.ouch_order_type.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.ouch_order_type.parse(range, ENC_ISO_8859_1)
  local display = asx_asxsecurities_trade_ouch_v2_0.ouch_order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.ouch_order_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of data message not including this field

asx_asxsecurities_trade_ouch_v2_0.packet_length = {}

-- Size: Packet Length
asx_asxsecurities_trade_ouch_v2_0.packet_length.size = 2

-- Parse: Packet Length
asx_asxsecurities_trade_ouch_v2_0.packet_length.parse = TvbRange.uint

-- Display: Packet Length
asx_asxsecurities_trade_ouch_v2_0.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
asx_asxsecurities_trade_ouch_v2_0.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.packet_length.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.packet_length.parse(range)
  local display = asx_asxsecurities_trade_ouch_v2_0.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

asx_asxsecurities_trade_ouch_v2_0.password = {}

-- Size: Password
asx_asxsecurities_trade_ouch_v2_0.password.size = 10

-- Display: Password
asx_asxsecurities_trade_ouch_v2_0.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
asx_asxsecurities_trade_ouch_v2_0.password.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = asx_asxsecurities_trade_ouch_v2_0.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Order Token: The original order token used when the order was entered, not from any
-- prior amendments.

asx_asxsecurities_trade_ouch_v2_0.previous_order_token = {}

-- Size: Previous Order Token
asx_asxsecurities_trade_ouch_v2_0.previous_order_token.size = 14

-- Display: Previous Order Token
asx_asxsecurities_trade_ouch_v2_0.previous_order_token.display = function(value)
  return "Previous Order Token: "..value
end

-- Dissect: Previous Order Token
asx_asxsecurities_trade_ouch_v2_0.previous_order_token.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.previous_order_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_ouch_v2_0.previous_order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.previous_order_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Price of the order (signed integer)

asx_asxsecurities_trade_ouch_v2_0.price = {}

-- Size: Price
asx_asxsecurities_trade_ouch_v2_0.price.size = 4

-- Parse: Price
asx_asxsecurities_trade_ouch_v2_0.price.parse = TvbRange.int

-- Display: Price
asx_asxsecurities_trade_ouch_v2_0.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
asx_asxsecurities_trade_ouch_v2_0.price.translate = function(raw)
  return raw/100
end

-- Dissect: Price
asx_asxsecurities_trade_ouch_v2_0.price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.price.size
  local range = buffer(offset, length)
  local raw = asx_asxsecurities_trade_ouch_v2_0.price.parse(range)
  local value = asx_asxsecurities_trade_ouch_v2_0.price.translate(raw)
  local display = asx_asxsecurities_trade_ouch_v2_0.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Order quantity

asx_asxsecurities_trade_ouch_v2_0.quantity = {}

-- Size: Quantity
asx_asxsecurities_trade_ouch_v2_0.quantity.size = 8

-- Parse: Quantity
asx_asxsecurities_trade_ouch_v2_0.quantity.parse = TvbRange.uint64

-- Display: Quantity
asx_asxsecurities_trade_ouch_v2_0.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
asx_asxsecurities_trade_ouch_v2_0.quantity.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.quantity.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.quantity.parse(range)
  local display = asx_asxsecurities_trade_ouch_v2_0.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: The reason for the cancellation.

asx_asxsecurities_trade_ouch_v2_0.reason = {}

-- Size: Reason
asx_asxsecurities_trade_ouch_v2_0.reason.size = 1

-- Parse: Reason
asx_asxsecurities_trade_ouch_v2_0.reason.parse = TvbRange.uint

-- Display: Reason
asx_asxsecurities_trade_ouch_v2_0.reason.labels = {
  [1] = "Reason: Cancelled By User (1)",
  [4] = "Reason: Order Inactivated Due To Connection Loss (4)",
  [9] = "Reason: Fill And Kill Order That Was Deleted In An Auction (9)",
  [10] = "Reason: Order Deleted By Asx On Behalf Of The Customer (10)",
  [20] = "Reason: Deleted By System Due To Instrument Session Change (20)",
  [21] = "Reason: Inactivated By System Due To Instrument Session Change (21)",
  [24] = "Reason: Inactivated Day Order (24)",
}

asx_asxsecurities_trade_ouch_v2_0.reason.display = function(value)
  return asx_asxsecurities_trade_ouch_v2_0.reason.labels[value] or "Reason: Unknown("..value..")"
end

-- Dissect: Reason
asx_asxsecurities_trade_ouch_v2_0.reason.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.reason.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.reason.parse(range)
  local display = asx_asxsecurities_trade_ouch_v2_0.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Code: ASX Trade error code.

asx_asxsecurities_trade_ouch_v2_0.reject_code = {}

-- Size: Reject Code
asx_asxsecurities_trade_ouch_v2_0.reject_code.size = 4

-- Parse: Reject Code
asx_asxsecurities_trade_ouch_v2_0.reject_code.parse = TvbRange.uint

-- Display: Reject Code
asx_asxsecurities_trade_ouch_v2_0.reject_code.display = function(value)
  return "Reject Code: "..value
end

-- Dissect: Reject Code
asx_asxsecurities_trade_ouch_v2_0.reject_code.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.reject_code.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.reject_code.parse(range)
  local display = asx_asxsecurities_trade_ouch_v2_0.reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.reject_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

asx_asxsecurities_trade_ouch_v2_0.reject_reason_code = {}

-- Size: Reject Reason Code
asx_asxsecurities_trade_ouch_v2_0.reject_reason_code.size = 1

-- Parse: Reject Reason Code
asx_asxsecurities_trade_ouch_v2_0.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
asx_asxsecurities_trade_ouch_v2_0.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

asx_asxsecurities_trade_ouch_v2_0.reject_reason_code.display = function(value)
  return asx_asxsecurities_trade_ouch_v2_0.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
asx_asxsecurities_trade_ouch_v2_0.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.reject_reason_code.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.reject_reason_code.parse(range)
  local display = asx_asxsecurities_trade_ouch_v2_0.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Replacement Order Token: The original order token used when the order was entered, or the
-- replacement order token from any prior amendments.

asx_asxsecurities_trade_ouch_v2_0.replacement_order_token = {}

-- Size: Replacement Order Token
asx_asxsecurities_trade_ouch_v2_0.replacement_order_token.size = 14

-- Display: Replacement Order Token
asx_asxsecurities_trade_ouch_v2_0.replacement_order_token.display = function(value)
  return "Replacement Order Token: "..value
end

-- Dissect: Replacement Order Token
asx_asxsecurities_trade_ouch_v2_0.replacement_order_token.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.replacement_order_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_ouch_v2_0.replacement_order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.replacement_order_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

asx_asxsecurities_trade_ouch_v2_0.requested_sequence_number = {}

-- Size: Requested Sequence Number
asx_asxsecurities_trade_ouch_v2_0.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
asx_asxsecurities_trade_ouch_v2_0.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
asx_asxsecurities_trade_ouch_v2_0.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_asx_asxsecurities_trade_ouch_v2_0.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = asx_asxsecurities_trade_ouch_v2_0.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

asx_asxsecurities_trade_ouch_v2_0.requested_session = {}

-- Size: Requested Session
asx_asxsecurities_trade_ouch_v2_0.requested_session.size = 10

-- Display: Requested Session
asx_asxsecurities_trade_ouch_v2_0.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
asx_asxsecurities_trade_ouch_v2_0.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = asx_asxsecurities_trade_ouch_v2_0.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Value identifying sequenced message type

asx_asxsecurities_trade_ouch_v2_0.sequenced_message_type = {}

-- Size: Sequenced Message Type
asx_asxsecurities_trade_ouch_v2_0.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
asx_asxsecurities_trade_ouch_v2_0.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
asx_asxsecurities_trade_ouch_v2_0.sequenced_message_type.labels = {
  ["A"] = "Sequenced Message Type: Order Accepted Message (A)",
  ["J"] = "Sequenced Message Type: Order Rejected Message (J)",
  ["U"] = "Sequenced Message Type: Order Replaced Message (U)",
  ["C"] = "Sequenced Message Type: Order Cancelled Message (C)",
  ["E"] = "Sequenced Message Type: Order Executed Message (E)",
}

asx_asxsecurities_trade_ouch_v2_0.sequenced_message_type.display = function(value)
  return asx_asxsecurities_trade_ouch_v2_0.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
asx_asxsecurities_trade_ouch_v2_0.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.sequenced_message_type.parse(range)
  local display = asx_asxsecurities_trade_ouch_v2_0.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type sent by the server

asx_asxsecurities_trade_ouch_v2_0.server_packet_type = {}

-- Size: Server Packet Type
asx_asxsecurities_trade_ouch_v2_0.server_packet_type.size = 1

-- Parse: Server Packet Type
asx_asxsecurities_trade_ouch_v2_0.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
asx_asxsecurities_trade_ouch_v2_0.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

asx_asxsecurities_trade_ouch_v2_0.server_packet_type.display = function(value)
  return asx_asxsecurities_trade_ouch_v2_0.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
asx_asxsecurities_trade_ouch_v2_0.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.server_packet_type.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.server_packet_type.parse(range)
  local display = asx_asxsecurities_trade_ouch_v2_0.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sell Quantity: For short sell orders, the portion of the quantity that is short.

asx_asxsecurities_trade_ouch_v2_0.short_sell_quantity = {}

-- Size: Short Sell Quantity
asx_asxsecurities_trade_ouch_v2_0.short_sell_quantity.size = 8

-- Parse: Short Sell Quantity
asx_asxsecurities_trade_ouch_v2_0.short_sell_quantity.parse = TvbRange.uint64

-- Display: Short Sell Quantity
asx_asxsecurities_trade_ouch_v2_0.short_sell_quantity.display = function(value)
  return "Short Sell Quantity: "..value
end

-- Dissect: Short Sell Quantity
asx_asxsecurities_trade_ouch_v2_0.short_sell_quantity.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.short_sell_quantity.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.short_sell_quantity.parse(range)
  local display = asx_asxsecurities_trade_ouch_v2_0.short_sell_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.short_sell_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: The type of order being entered.

asx_asxsecurities_trade_ouch_v2_0.side = {}

-- Size: Side
asx_asxsecurities_trade_ouch_v2_0.side.size = 1

-- Parse: Side
asx_asxsecurities_trade_ouch_v2_0.side.parse = TvbRange.string

-- Display: Side
asx_asxsecurities_trade_ouch_v2_0.side.labels = {
  ["B"] = "Side: Buy Order (B)",
  ["S"] = "Side: Sell Order (S)",
  ["T"] = "Side: Short Sell Order (T)",
  ["C"] = "Side: Buy Order In A Combination (C)",
}

asx_asxsecurities_trade_ouch_v2_0.side.display = function(value)
  return asx_asxsecurities_trade_ouch_v2_0.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
asx_asxsecurities_trade_ouch_v2_0.side.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.side.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.side.parse(range, ENC_ISO_8859_1)
  local display = asx_asxsecurities_trade_ouch_v2_0.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time In Force: The time validity of the order.

asx_asxsecurities_trade_ouch_v2_0.time_in_force = {}

-- Size: Time In Force
asx_asxsecurities_trade_ouch_v2_0.time_in_force.size = 1

-- Parse: Time In Force
asx_asxsecurities_trade_ouch_v2_0.time_in_force.parse = TvbRange.uint

-- Display: Time In Force
asx_asxsecurities_trade_ouch_v2_0.time_in_force.labels = {
  [0] = "Time In Force: Day (0)",
  [3] = "Time In Force: Fill And Kill (3)",
  [4] = "Time In Force: Fill Or Kill (4)",
}

asx_asxsecurities_trade_ouch_v2_0.time_in_force.display = function(value)
  return asx_asxsecurities_trade_ouch_v2_0.time_in_force.labels[value] or "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
asx_asxsecurities_trade_ouch_v2_0.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.time_in_force.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.time_in_force.parse(range)
  local display = asx_asxsecurities_trade_ouch_v2_0.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.time_in_force, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp Nanoseconds: UNIX time (number of nanoseconds since 1970-01-01 00:00:00 UTC).

asx_asxsecurities_trade_ouch_v2_0.timestamp_nanoseconds = {}

-- Size: Timestamp Nanoseconds
asx_asxsecurities_trade_ouch_v2_0.timestamp_nanoseconds.size = 8

-- Parse: Timestamp Nanoseconds
asx_asxsecurities_trade_ouch_v2_0.timestamp_nanoseconds.parse = TvbRange.uint64

-- Dissect: Timestamp Nanoseconds
asx_asxsecurities_trade_ouch_v2_0.timestamp_nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.timestamp_nanoseconds.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.timestamp_nanoseconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_asx_asxsecurities_trade_ouch_v2_0.fields.timestamp_nanoseconds
  if asx_asxsecurities_trade_ouch_v2_0.timestamp_format == 3 then field = omi_asx_asxsecurities_trade_ouch_v2_0.fields.timestamp_nanoseconds_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: Price that the order traded at (signed integer). Note: Number of decimals is
-- specified in the ITCH Order Book Directory message: ASX Trade ITCH and Glimpse Specification. The
-- number of decimal places for prices in ASX Trade OUCH is universally set to two decimal places,
-- regardless of the configured number of decimal places for the instrument in ASX Trade.

asx_asxsecurities_trade_ouch_v2_0.trade_price = {}

-- Size: Trade Price
asx_asxsecurities_trade_ouch_v2_0.trade_price.size = 4

-- Parse: Trade Price
asx_asxsecurities_trade_ouch_v2_0.trade_price.parse = TvbRange.int

-- Display: Trade Price
asx_asxsecurities_trade_ouch_v2_0.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
asx_asxsecurities_trade_ouch_v2_0.trade_price.translate = function(raw)
  return raw/100
end

-- Dissect: Trade Price
asx_asxsecurities_trade_ouch_v2_0.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.trade_price.size
  local range = buffer(offset, length)
  local raw = asx_asxsecurities_trade_ouch_v2_0.trade_price.parse(range)
  local value = asx_asxsecurities_trade_ouch_v2_0.trade_price.translate(raw)
  local display = asx_asxsecurities_trade_ouch_v2_0.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Traded Quantity: Quantity that traded.

asx_asxsecurities_trade_ouch_v2_0.traded_quantity = {}

-- Size: Traded Quantity
asx_asxsecurities_trade_ouch_v2_0.traded_quantity.size = 8

-- Parse: Traded Quantity
asx_asxsecurities_trade_ouch_v2_0.traded_quantity.parse = TvbRange.uint64

-- Display: Traded Quantity
asx_asxsecurities_trade_ouch_v2_0.traded_quantity.display = function(value)
  return "Traded Quantity: "..value
end

-- Dissect: Traded Quantity
asx_asxsecurities_trade_ouch_v2_0.traded_quantity.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.traded_quantity.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.traded_quantity.parse(range)
  local display = asx_asxsecurities_trade_ouch_v2_0.traded_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.traded_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Value identifying unsequenced message type

asx_asxsecurities_trade_ouch_v2_0.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
asx_asxsecurities_trade_ouch_v2_0.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
asx_asxsecurities_trade_ouch_v2_0.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
asx_asxsecurities_trade_ouch_v2_0.unsequenced_message_type.labels = {
  ["O"] = "Unsequenced Message Type: Enter Order Message (O)",
  ["U"] = "Unsequenced Message Type: Replace Order Message (U)",
  ["X"] = "Unsequenced Message Type: Cancel Order Message (X)",
  ["Y"] = "Unsequenced Message Type: Cancel By Order Id Message (Y)",
}

asx_asxsecurities_trade_ouch_v2_0.unsequenced_message_type.display = function(value)
  return asx_asxsecurities_trade_ouch_v2_0.unsequenced_message_type.labels[value] or "Unsequenced Message Type: Unknown("..value..")"
end

-- Dissect: Unsequenced Message Type
asx_asxsecurities_trade_ouch_v2_0.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_ouch_v2_0.unsequenced_message_type.parse(range)
  local display = asx_asxsecurities_trade_ouch_v2_0.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

asx_asxsecurities_trade_ouch_v2_0.username = {}

-- Size: Username
asx_asxsecurities_trade_ouch_v2_0.username.size = 6

-- Display: Username
asx_asxsecurities_trade_ouch_v2_0.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
asx_asxsecurities_trade_ouch_v2_0.username.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_ouch_v2_0.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = asx_asxsecurities_trade_ouch_v2_0.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Asx AsxSecurities Trade Ouch 2.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session: SoupBinTCP server signals end of session; client may now disconnect. Carries no
-- payload

asx_asxsecurities_trade_ouch_v2_0.end_of_session = {}

-- Display: End Of Session
asx_asxsecurities_trade_ouch_v2_0.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
asx_asxsecurities_trade_ouch_v2_0.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = asx_asxsecurities_trade_ouch_v2_0.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

asx_asxsecurities_trade_ouch_v2_0.server_heartbeat = {}

-- Display: Server Heartbeat
asx_asxsecurities_trade_ouch_v2_0.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
asx_asxsecurities_trade_ouch_v2_0.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = asx_asxsecurities_trade_ouch_v2_0.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Match Attributes: Match attributes of the executed order

asx_asxsecurities_trade_ouch_v2_0.match_attributes = {}

-- Size: Match Attributes
asx_asxsecurities_trade_ouch_v2_0.match_attributes.size = 1

-- Parse: Match Attributes
asx_asxsecurities_trade_ouch_v2_0.match_attributes.parse = TvbRange.le_uint

-- Display: Match Attributes
asx_asxsecurities_trade_ouch_v2_0.match_attributes.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Passive Aggressive Indicator flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Passive Aggressive Indicator"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Match Attributes
asx_asxsecurities_trade_ouch_v2_0.match_attributes.bits = function(range, value, packet, parent)

  -- Passive Aggressive Indicator: 1 Bit
  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.passive_aggressive_indicator, range, value)

  -- Crossing Dealing Capacity: 2 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.crossing_dealing_capacity, range, value)

  -- Reserved: 5 Bit
  tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.reserved, range, value)
end

-- Dissect: Match Attributes
asx_asxsecurities_trade_ouch_v2_0.match_attributes.dissect = function(buffer, offset, packet, parent)
  local size = asx_asxsecurities_trade_ouch_v2_0.match_attributes.size
  local range = buffer(offset, size)
  local value = asx_asxsecurities_trade_ouch_v2_0.match_attributes.parse(range)
  local display = asx_asxsecurities_trade_ouch_v2_0.match_attributes.display(range, value, packet, parent)
  local element = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.match_attributes, range, display)

  if show.structs then
    asx_asxsecurities_trade_ouch_v2_0.match_attributes.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Order Executed Message: The Order Executed message is returned when an order partially or fully
-- trades.

asx_asxsecurities_trade_ouch_v2_0.order_executed_message = {}

-- Size: Order Executed Message
asx_asxsecurities_trade_ouch_v2_0.order_executed_message.size =
  asx_asxsecurities_trade_ouch_v2_0.timestamp_nanoseconds.size + 
  asx_asxsecurities_trade_ouch_v2_0.order_token.size + 
  asx_asxsecurities_trade_ouch_v2_0.order_book_id.size + 
  asx_asxsecurities_trade_ouch_v2_0.traded_quantity.size + 
  asx_asxsecurities_trade_ouch_v2_0.trade_price.size + 
  asx_asxsecurities_trade_ouch_v2_0.match_id.size + 
  asx_asxsecurities_trade_ouch_v2_0.deal_source.size + 
  asx_asxsecurities_trade_ouch_v2_0.match_attributes.size

-- Display: Order Executed Message
asx_asxsecurities_trade_ouch_v2_0.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
asx_asxsecurities_trade_ouch_v2_0.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp Nanoseconds: Timestamp
  index, timestamp_nanoseconds = asx_asxsecurities_trade_ouch_v2_0.timestamp_nanoseconds.dissect(buffer, index, packet, parent)

  -- Order Token: Alpha
  index, order_token = asx_asxsecurities_trade_ouch_v2_0.order_token.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = asx_asxsecurities_trade_ouch_v2_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Traded Quantity: Numeric
  index, traded_quantity = asx_asxsecurities_trade_ouch_v2_0.traded_quantity.dissect(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = asx_asxsecurities_trade_ouch_v2_0.trade_price.dissect(buffer, index, packet, parent)

  -- Match Id: Numeric
  index, match_id = asx_asxsecurities_trade_ouch_v2_0.match_id.dissect(buffer, index, packet, parent)

  -- Deal Source: Numeric
  index, deal_source = asx_asxsecurities_trade_ouch_v2_0.deal_source.dissect(buffer, index, packet, parent)

  -- Match Attributes: Struct of 3 fields
  index, match_attributes = asx_asxsecurities_trade_ouch_v2_0.match_attributes.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
asx_asxsecurities_trade_ouch_v2_0.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.order_executed_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_ouch_v2_0.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_ouch_v2_0.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_ouch_v2_0.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancelled Message: The Order Cancelled message informs the ASX Trade OUCH user that an
-- order has been cancelled. This could be to acknowledge a Cancel Order or Cancel By Order Id
-- message, or it could be as a result of system cancellation of an order.

asx_asxsecurities_trade_ouch_v2_0.order_cancelled_message = {}

-- Size: Order Cancelled Message
asx_asxsecurities_trade_ouch_v2_0.order_cancelled_message.size =
  asx_asxsecurities_trade_ouch_v2_0.timestamp_nanoseconds.size + 
  asx_asxsecurities_trade_ouch_v2_0.order_token.size + 
  asx_asxsecurities_trade_ouch_v2_0.order_book_id.size + 
  asx_asxsecurities_trade_ouch_v2_0.side.size + 
  asx_asxsecurities_trade_ouch_v2_0.order_id.size + 
  asx_asxsecurities_trade_ouch_v2_0.reason.size

-- Display: Order Cancelled Message
asx_asxsecurities_trade_ouch_v2_0.order_cancelled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancelled Message
asx_asxsecurities_trade_ouch_v2_0.order_cancelled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp Nanoseconds: Timestamp
  index, timestamp_nanoseconds = asx_asxsecurities_trade_ouch_v2_0.timestamp_nanoseconds.dissect(buffer, index, packet, parent)

  -- Order Token: Alpha
  index, order_token = asx_asxsecurities_trade_ouch_v2_0.order_token.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = asx_asxsecurities_trade_ouch_v2_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxsecurities_trade_ouch_v2_0.side.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = asx_asxsecurities_trade_ouch_v2_0.order_id.dissect(buffer, index, packet, parent)

  -- Reason: Numeric
  index, reason = asx_asxsecurities_trade_ouch_v2_0.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancelled Message
asx_asxsecurities_trade_ouch_v2_0.order_cancelled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.order_cancelled_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_ouch_v2_0.order_cancelled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_ouch_v2_0.order_cancelled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_ouch_v2_0.order_cancelled_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Replaced Message: The Order Replaced message acknowledges the receipt and acceptance of a
-- valid Replace Order message.

asx_asxsecurities_trade_ouch_v2_0.order_replaced_message = {}

-- Size: Order Replaced Message
asx_asxsecurities_trade_ouch_v2_0.order_replaced_message.size =
  asx_asxsecurities_trade_ouch_v2_0.timestamp_nanoseconds.size + 
  asx_asxsecurities_trade_ouch_v2_0.replacement_order_token.size + 
  asx_asxsecurities_trade_ouch_v2_0.previous_order_token.size + 
  asx_asxsecurities_trade_ouch_v2_0.order_book_id.size + 
  asx_asxsecurities_trade_ouch_v2_0.side.size + 
  asx_asxsecurities_trade_ouch_v2_0.order_id.size + 
  asx_asxsecurities_trade_ouch_v2_0.quantity.size + 
  asx_asxsecurities_trade_ouch_v2_0.price.size + 
  asx_asxsecurities_trade_ouch_v2_0.time_in_force.size + 
  asx_asxsecurities_trade_ouch_v2_0.open_close.size + 
  asx_asxsecurities_trade_ouch_v2_0.client_account.size + 
  asx_asxsecurities_trade_ouch_v2_0.order_state.size + 
  asx_asxsecurities_trade_ouch_v2_0.customer_info.size + 
  asx_asxsecurities_trade_ouch_v2_0.exchange_info.size + 
  asx_asxsecurities_trade_ouch_v2_0.clearing_participant.size + 
  asx_asxsecurities_trade_ouch_v2_0.crossing_key.size + 
  asx_asxsecurities_trade_ouch_v2_0.capacity_of_participant.size + 
  asx_asxsecurities_trade_ouch_v2_0.directed_wholesale.size + 
  asx_asxsecurities_trade_ouch_v2_0.execution_venue.size + 
  asx_asxsecurities_trade_ouch_v2_0.intermediary_id.size + 
  asx_asxsecurities_trade_ouch_v2_0.order_origin.size + 
  asx_asxsecurities_trade_ouch_v2_0.filler.size + 
  asx_asxsecurities_trade_ouch_v2_0.ouch_order_type.size + 
  asx_asxsecurities_trade_ouch_v2_0.short_sell_quantity.size + 
  asx_asxsecurities_trade_ouch_v2_0.minimum_acceptable_quantity.size

-- Display: Order Replaced Message
asx_asxsecurities_trade_ouch_v2_0.order_replaced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replaced Message
asx_asxsecurities_trade_ouch_v2_0.order_replaced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp Nanoseconds: Timestamp
  index, timestamp_nanoseconds = asx_asxsecurities_trade_ouch_v2_0.timestamp_nanoseconds.dissect(buffer, index, packet, parent)

  -- Replacement Order Token: Alpha
  index, replacement_order_token = asx_asxsecurities_trade_ouch_v2_0.replacement_order_token.dissect(buffer, index, packet, parent)

  -- Previous Order Token: Alpha
  index, previous_order_token = asx_asxsecurities_trade_ouch_v2_0.previous_order_token.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = asx_asxsecurities_trade_ouch_v2_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxsecurities_trade_ouch_v2_0.side.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = asx_asxsecurities_trade_ouch_v2_0.order_id.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = asx_asxsecurities_trade_ouch_v2_0.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = asx_asxsecurities_trade_ouch_v2_0.price.dissect(buffer, index, packet, parent)

  -- Time In Force: Numeric
  index, time_in_force = asx_asxsecurities_trade_ouch_v2_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Open Close: Numeric
  index, open_close = asx_asxsecurities_trade_ouch_v2_0.open_close.dissect(buffer, index, packet, parent)

  -- Client Account: Alpha
  index, client_account = asx_asxsecurities_trade_ouch_v2_0.client_account.dissect(buffer, index, packet, parent)

  -- Order State: Numeric
  index, order_state = asx_asxsecurities_trade_ouch_v2_0.order_state.dissect(buffer, index, packet, parent)

  -- Customer Info: Alpha
  index, customer_info = asx_asxsecurities_trade_ouch_v2_0.customer_info.dissect(buffer, index, packet, parent)

  -- Exchange Info: Alpha
  index, exchange_info = asx_asxsecurities_trade_ouch_v2_0.exchange_info.dissect(buffer, index, packet, parent)

  -- Clearing Participant: Alpha
  index, clearing_participant = asx_asxsecurities_trade_ouch_v2_0.clearing_participant.dissect(buffer, index, packet, parent)

  -- Crossing Key: Numeric
  index, crossing_key = asx_asxsecurities_trade_ouch_v2_0.crossing_key.dissect(buffer, index, packet, parent)

  -- Capacity Of Participant: Alpha
  index, capacity_of_participant = asx_asxsecurities_trade_ouch_v2_0.capacity_of_participant.dissect(buffer, index, packet, parent)

  -- Directed Wholesale: Alpha
  index, directed_wholesale = asx_asxsecurities_trade_ouch_v2_0.directed_wholesale.dissect(buffer, index, packet, parent)

  -- Execution Venue: Alpha
  index, execution_venue = asx_asxsecurities_trade_ouch_v2_0.execution_venue.dissect(buffer, index, packet, parent)

  -- Intermediary Id: Alpha
  index, intermediary_id = asx_asxsecurities_trade_ouch_v2_0.intermediary_id.dissect(buffer, index, packet, parent)

  -- Order Origin: Alpha
  index, order_origin = asx_asxsecurities_trade_ouch_v2_0.order_origin.dissect(buffer, index, packet, parent)

  -- Filler: Alpha
  index, filler = asx_asxsecurities_trade_ouch_v2_0.filler.dissect(buffer, index, packet, parent)

  -- Ouch Order Type: Alpha
  index, ouch_order_type = asx_asxsecurities_trade_ouch_v2_0.ouch_order_type.dissect(buffer, index, packet, parent)

  -- Short Sell Quantity: Numeric
  index, short_sell_quantity = asx_asxsecurities_trade_ouch_v2_0.short_sell_quantity.dissect(buffer, index, packet, parent)

  -- Minimum Acceptable Quantity: Numeric
  index, minimum_acceptable_quantity = asx_asxsecurities_trade_ouch_v2_0.minimum_acceptable_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replaced Message
asx_asxsecurities_trade_ouch_v2_0.order_replaced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.order_replaced_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_ouch_v2_0.order_replaced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_ouch_v2_0.order_replaced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_ouch_v2_0.order_replaced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Rejected Message: This message is returned when an Enter Order, Replace Order, Cancel Order
-- or Cancel By Order ID message is rejected

asx_asxsecurities_trade_ouch_v2_0.order_rejected_message = {}

-- Size: Order Rejected Message
asx_asxsecurities_trade_ouch_v2_0.order_rejected_message.size =
  asx_asxsecurities_trade_ouch_v2_0.timestamp_nanoseconds.size + 
  asx_asxsecurities_trade_ouch_v2_0.order_token.size + 
  asx_asxsecurities_trade_ouch_v2_0.reject_code.size

-- Display: Order Rejected Message
asx_asxsecurities_trade_ouch_v2_0.order_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Rejected Message
asx_asxsecurities_trade_ouch_v2_0.order_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp Nanoseconds: Timestamp
  index, timestamp_nanoseconds = asx_asxsecurities_trade_ouch_v2_0.timestamp_nanoseconds.dissect(buffer, index, packet, parent)

  -- Order Token: Alpha
  index, order_token = asx_asxsecurities_trade_ouch_v2_0.order_token.dissect(buffer, index, packet, parent)

  -- Reject Code: Numeric
  index, reject_code = asx_asxsecurities_trade_ouch_v2_0.reject_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Rejected Message
asx_asxsecurities_trade_ouch_v2_0.order_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.order_rejected_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_ouch_v2_0.order_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_ouch_v2_0.order_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_ouch_v2_0.order_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Accepted Message: The Order Accepted message acknowledges the receipt and acceptance of a
-- valid Enter Order message. The data fields from the Enter Order message are echoed back in the
-- Order Accepted message, but some of the accepted values may differ from the entered values for
-- some fields, depending on the state of the order. If the order for example traded immediately at
-- entry, the Order Accepted message will show the state of the order after the trade.

asx_asxsecurities_trade_ouch_v2_0.order_accepted_message = {}

-- Size: Order Accepted Message
asx_asxsecurities_trade_ouch_v2_0.order_accepted_message.size =
  asx_asxsecurities_trade_ouch_v2_0.timestamp_nanoseconds.size + 
  asx_asxsecurities_trade_ouch_v2_0.order_token.size + 
  asx_asxsecurities_trade_ouch_v2_0.order_book_id.size + 
  asx_asxsecurities_trade_ouch_v2_0.side.size + 
  asx_asxsecurities_trade_ouch_v2_0.order_id.size + 
  asx_asxsecurities_trade_ouch_v2_0.quantity.size + 
  asx_asxsecurities_trade_ouch_v2_0.price.size + 
  asx_asxsecurities_trade_ouch_v2_0.time_in_force.size + 
  asx_asxsecurities_trade_ouch_v2_0.open_close.size + 
  asx_asxsecurities_trade_ouch_v2_0.client_account.size + 
  asx_asxsecurities_trade_ouch_v2_0.order_state.size + 
  asx_asxsecurities_trade_ouch_v2_0.customer_info.size + 
  asx_asxsecurities_trade_ouch_v2_0.exchange_info.size + 
  asx_asxsecurities_trade_ouch_v2_0.clearing_participant.size + 
  asx_asxsecurities_trade_ouch_v2_0.crossing_key.size + 
  asx_asxsecurities_trade_ouch_v2_0.capacity_of_participant.size + 
  asx_asxsecurities_trade_ouch_v2_0.directed_wholesale.size + 
  asx_asxsecurities_trade_ouch_v2_0.execution_venue.size + 
  asx_asxsecurities_trade_ouch_v2_0.intermediary_id.size + 
  asx_asxsecurities_trade_ouch_v2_0.order_origin.size + 
  asx_asxsecurities_trade_ouch_v2_0.filler.size + 
  asx_asxsecurities_trade_ouch_v2_0.ouch_order_type.size + 
  asx_asxsecurities_trade_ouch_v2_0.short_sell_quantity.size + 
  asx_asxsecurities_trade_ouch_v2_0.minimum_acceptable_quantity.size

-- Display: Order Accepted Message
asx_asxsecurities_trade_ouch_v2_0.order_accepted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Accepted Message
asx_asxsecurities_trade_ouch_v2_0.order_accepted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp Nanoseconds: Timestamp
  index, timestamp_nanoseconds = asx_asxsecurities_trade_ouch_v2_0.timestamp_nanoseconds.dissect(buffer, index, packet, parent)

  -- Order Token: Alpha
  index, order_token = asx_asxsecurities_trade_ouch_v2_0.order_token.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = asx_asxsecurities_trade_ouch_v2_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxsecurities_trade_ouch_v2_0.side.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = asx_asxsecurities_trade_ouch_v2_0.order_id.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = asx_asxsecurities_trade_ouch_v2_0.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = asx_asxsecurities_trade_ouch_v2_0.price.dissect(buffer, index, packet, parent)

  -- Time In Force: Numeric
  index, time_in_force = asx_asxsecurities_trade_ouch_v2_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Open Close: Numeric
  index, open_close = asx_asxsecurities_trade_ouch_v2_0.open_close.dissect(buffer, index, packet, parent)

  -- Client Account: Alpha
  index, client_account = asx_asxsecurities_trade_ouch_v2_0.client_account.dissect(buffer, index, packet, parent)

  -- Order State: Numeric
  index, order_state = asx_asxsecurities_trade_ouch_v2_0.order_state.dissect(buffer, index, packet, parent)

  -- Customer Info: Alpha
  index, customer_info = asx_asxsecurities_trade_ouch_v2_0.customer_info.dissect(buffer, index, packet, parent)

  -- Exchange Info: Alpha
  index, exchange_info = asx_asxsecurities_trade_ouch_v2_0.exchange_info.dissect(buffer, index, packet, parent)

  -- Clearing Participant: Alpha
  index, clearing_participant = asx_asxsecurities_trade_ouch_v2_0.clearing_participant.dissect(buffer, index, packet, parent)

  -- Crossing Key: Numeric
  index, crossing_key = asx_asxsecurities_trade_ouch_v2_0.crossing_key.dissect(buffer, index, packet, parent)

  -- Capacity Of Participant: Alpha
  index, capacity_of_participant = asx_asxsecurities_trade_ouch_v2_0.capacity_of_participant.dissect(buffer, index, packet, parent)

  -- Directed Wholesale: Alpha
  index, directed_wholesale = asx_asxsecurities_trade_ouch_v2_0.directed_wholesale.dissect(buffer, index, packet, parent)

  -- Execution Venue: Alpha
  index, execution_venue = asx_asxsecurities_trade_ouch_v2_0.execution_venue.dissect(buffer, index, packet, parent)

  -- Intermediary Id: Alpha
  index, intermediary_id = asx_asxsecurities_trade_ouch_v2_0.intermediary_id.dissect(buffer, index, packet, parent)

  -- Order Origin: Alpha
  index, order_origin = asx_asxsecurities_trade_ouch_v2_0.order_origin.dissect(buffer, index, packet, parent)

  -- Filler: Alpha
  index, filler = asx_asxsecurities_trade_ouch_v2_0.filler.dissect(buffer, index, packet, parent)

  -- Ouch Order Type: Alpha
  index, ouch_order_type = asx_asxsecurities_trade_ouch_v2_0.ouch_order_type.dissect(buffer, index, packet, parent)

  -- Short Sell Quantity: Numeric
  index, short_sell_quantity = asx_asxsecurities_trade_ouch_v2_0.short_sell_quantity.dissect(buffer, index, packet, parent)

  -- Minimum Acceptable Quantity: Numeric
  index, minimum_acceptable_quantity = asx_asxsecurities_trade_ouch_v2_0.minimum_acceptable_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Accepted Message
asx_asxsecurities_trade_ouch_v2_0.order_accepted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.order_accepted_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_ouch_v2_0.order_accepted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_ouch_v2_0.order_accepted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_ouch_v2_0.order_accepted_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

asx_asxsecurities_trade_ouch_v2_0.sequenced_message = {}

-- Dispatch: Sequenced Message
asx_asxsecurities_trade_ouch_v2_0.sequenced_message.dispatch = {
  ["A"] = asx_asxsecurities_trade_ouch_v2_0.order_accepted_message.dissect,
  ["J"] = asx_asxsecurities_trade_ouch_v2_0.order_rejected_message.dissect,
  ["U"] = asx_asxsecurities_trade_ouch_v2_0.order_replaced_message.dissect,
  ["C"] = asx_asxsecurities_trade_ouch_v2_0.order_cancelled_message.dissect,
  ["E"] = asx_asxsecurities_trade_ouch_v2_0.order_executed_message.dissect,
}

-- Dissect: Sequenced Message
asx_asxsecurities_trade_ouch_v2_0.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = asx_asxsecurities_trade_ouch_v2_0.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

asx_asxsecurities_trade_ouch_v2_0.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
asx_asxsecurities_trade_ouch_v2_0.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
asx_asxsecurities_trade_ouch_v2_0.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
asx_asxsecurities_trade_ouch_v2_0.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = asx_asxsecurities_trade_ouch_v2_0.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(asx_asxsecurities_trade_ouch_v2_0.accepted_sequence_number.current)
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
          local sequence = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if asx_asxsecurities_trade_ouch_v2_0.stream_frame ~= packet.number or asx_asxsecurities_trade_ouch_v2_0.stream_occurrence >= #memo then
          asx_asxsecurities_trade_ouch_v2_0.stream_frame = packet.number
          asx_asxsecurities_trade_ouch_v2_0.stream_occurrence = 0
        end
        asx_asxsecurities_trade_ouch_v2_0.stream_occurrence = asx_asxsecurities_trade_ouch_v2_0.stream_occurrence + 1
        local value = memo[asx_asxsecurities_trade_ouch_v2_0.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 5 values
  index, sequenced_message_type = asx_asxsecurities_trade_ouch_v2_0.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 5 branches
  index = asx_asxsecurities_trade_ouch_v2_0.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
asx_asxsecurities_trade_ouch_v2_0.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = asx_asxsecurities_trade_ouch_v2_0.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.sequenced_data_packet, buffer(offset, 0))
    local current = asx_asxsecurities_trade_ouch_v2_0.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = asx_asxsecurities_trade_ouch_v2_0.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    asx_asxsecurities_trade_ouch_v2_0.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

asx_asxsecurities_trade_ouch_v2_0.login_rejected_packet = {}

-- Size: Login Rejected Packet
asx_asxsecurities_trade_ouch_v2_0.login_rejected_packet.size =
  asx_asxsecurities_trade_ouch_v2_0.reject_reason_code.size

-- Display: Login Rejected Packet
asx_asxsecurities_trade_ouch_v2_0.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
asx_asxsecurities_trade_ouch_v2_0.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = asx_asxsecurities_trade_ouch_v2_0.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
asx_asxsecurities_trade_ouch_v2_0.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.login_rejected_packet, buffer(offset, 0))
    local index = asx_asxsecurities_trade_ouch_v2_0.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_ouch_v2_0.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_ouch_v2_0.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

asx_asxsecurities_trade_ouch_v2_0.login_accepted_packet = {}

-- Size: Login Accepted Packet
asx_asxsecurities_trade_ouch_v2_0.login_accepted_packet.size =
  asx_asxsecurities_trade_ouch_v2_0.accepted_session.size + 
  asx_asxsecurities_trade_ouch_v2_0.accepted_sequence_number.size

-- Display: Login Accepted Packet
asx_asxsecurities_trade_ouch_v2_0.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
asx_asxsecurities_trade_ouch_v2_0.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = asx_asxsecurities_trade_ouch_v2_0.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = asx_asxsecurities_trade_ouch_v2_0.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  asx_asxsecurities_trade_ouch_v2_0.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    asx_asxsecurities_trade_ouch_v2_0.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
asx_asxsecurities_trade_ouch_v2_0.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.login_accepted_packet, buffer(offset, 0))
    local index = asx_asxsecurities_trade_ouch_v2_0.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_ouch_v2_0.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_ouch_v2_0.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

asx_asxsecurities_trade_ouch_v2_0.debug_packet = {}

-- Calculate size of: Debug Packet
asx_asxsecurities_trade_ouch_v2_0.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
asx_asxsecurities_trade_ouch_v2_0.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
asx_asxsecurities_trade_ouch_v2_0.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = asx_asxsecurities_trade_ouch_v2_0.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
asx_asxsecurities_trade_ouch_v2_0.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.debug_packet, buffer(offset, 0))
    local index = asx_asxsecurities_trade_ouch_v2_0.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_ouch_v2_0.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_ouch_v2_0.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

asx_asxsecurities_trade_ouch_v2_0.server_payload = {}

-- Dispatch: Server Payload
asx_asxsecurities_trade_ouch_v2_0.server_payload.dispatch = {
  ["+"] = asx_asxsecurities_trade_ouch_v2_0.debug_packet.dissect,
  ["A"] = asx_asxsecurities_trade_ouch_v2_0.login_accepted_packet.dissect,
  ["J"] = asx_asxsecurities_trade_ouch_v2_0.login_rejected_packet.dissect,
  ["S"] = asx_asxsecurities_trade_ouch_v2_0.sequenced_data_packet.dissect,
  ["H"] = asx_asxsecurities_trade_ouch_v2_0.server_heartbeat.dissect,
  ["Z"] = asx_asxsecurities_trade_ouch_v2_0.end_of_session.dissect,
}

-- Dissect: Server Payload
asx_asxsecurities_trade_ouch_v2_0.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = asx_asxsecurities_trade_ouch_v2_0.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: Packet header of a packet sent by the server

asx_asxsecurities_trade_ouch_v2_0.server_packet_header = {}

-- Size: Server Packet Header
asx_asxsecurities_trade_ouch_v2_0.server_packet_header.size =
  asx_asxsecurities_trade_ouch_v2_0.packet_length.size + 
  asx_asxsecurities_trade_ouch_v2_0.server_packet_type.size

-- Display: Server Packet Header
asx_asxsecurities_trade_ouch_v2_0.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
asx_asxsecurities_trade_ouch_v2_0.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = asx_asxsecurities_trade_ouch_v2_0.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = asx_asxsecurities_trade_ouch_v2_0.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
asx_asxsecurities_trade_ouch_v2_0.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.server_packet_header, buffer(offset, 0))
    local index = asx_asxsecurities_trade_ouch_v2_0.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_ouch_v2_0.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_ouch_v2_0.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

asx_asxsecurities_trade_ouch_v2_0.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
asx_asxsecurities_trade_ouch_v2_0.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
asx_asxsecurities_trade_ouch_v2_0.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = asx_asxsecurities_trade_ouch_v2_0.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = asx_asxsecurities_trade_ouch_v2_0.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
asx_asxsecurities_trade_ouch_v2_0.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(asx_asxsecurities_trade_ouch_v2_0.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_asx_asxsecurities_trade_ouch_v2_0.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_asx_asxsecurities_trade_ouch_v2_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = asx_asxsecurities_trade_ouch_v2_0.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(asx_asxsecurities_trade_ouch_v2_0.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_asx_asxsecurities_trade_ouch_v2_0.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_asx_asxsecurities_trade_ouch_v2_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < asx_asxsecurities_trade_ouch_v2_0.server_packet_header.size then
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

asx_asxsecurities_trade_ouch_v2_0.server_packet = {}

-- Verify required size of Tcp packet
asx_asxsecurities_trade_ouch_v2_0.server_packet.requiredsize = function(buffer)
  return buffer:len() >= asx_asxsecurities_trade_ouch_v2_0.server_packet_header.size
end

-- Dissect Server Packet
asx_asxsecurities_trade_ouch_v2_0.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = asx_asxsecurities_trade_ouch_v2_0.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
  end
  asx_asxsecurities_trade_ouch_v2_0.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  asx_asxsecurities_trade_ouch_v2_0.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_asx_asxsecurities_trade_ouch_v2_0.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = asx_asxsecurities_trade_ouch_v2_0.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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

asx_asxsecurities_trade_ouch_v2_0.logout_request = {}

-- Display: Logout Request
asx_asxsecurities_trade_ouch_v2_0.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
asx_asxsecurities_trade_ouch_v2_0.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = asx_asxsecurities_trade_ouch_v2_0.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

asx_asxsecurities_trade_ouch_v2_0.client_heartbeat = {}

-- Display: Client Heartbeat
asx_asxsecurities_trade_ouch_v2_0.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
asx_asxsecurities_trade_ouch_v2_0.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = asx_asxsecurities_trade_ouch_v2_0.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Cancel By Order Id Message: The Cancel By Order ID message is used to cancel an existing own
-- customer order that was entered with ASX Trade OUCH or another protocol (for example the OMNet
-- API), using the order ID to identify the order being cancelled. The response to a successful
-- Cancel By Order ID message is an Order Cancelled message. If the cancellation is rejected, the
-- Order Rejected message will be returned.

asx_asxsecurities_trade_ouch_v2_0.cancel_by_order_id_message = {}

-- Size: Cancel By Order Id Message
asx_asxsecurities_trade_ouch_v2_0.cancel_by_order_id_message.size =
  asx_asxsecurities_trade_ouch_v2_0.order_book_id.size + 
  asx_asxsecurities_trade_ouch_v2_0.side.size + 
  asx_asxsecurities_trade_ouch_v2_0.order_id.size

-- Display: Cancel By Order Id Message
asx_asxsecurities_trade_ouch_v2_0.cancel_by_order_id_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel By Order Id Message
asx_asxsecurities_trade_ouch_v2_0.cancel_by_order_id_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Book Id: Numeric
  index, order_book_id = asx_asxsecurities_trade_ouch_v2_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxsecurities_trade_ouch_v2_0.side.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = asx_asxsecurities_trade_ouch_v2_0.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel By Order Id Message
asx_asxsecurities_trade_ouch_v2_0.cancel_by_order_id_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.cancel_by_order_id_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_ouch_v2_0.cancel_by_order_id_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_ouch_v2_0.cancel_by_order_id_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_ouch_v2_0.cancel_by_order_id_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cancel Order Message: The Cancel Order message is used to cancel an existing order that was
-- entered with ASX Trade OUCH, using the order token to identify the order being cancelled. The
-- response to a successful Cancel Order message is an Order Cancelled message. If the cancellation
-- is rejected, the Order Rejected message will be returned.

asx_asxsecurities_trade_ouch_v2_0.cancel_order_message = {}

-- Size: Cancel Order Message
asx_asxsecurities_trade_ouch_v2_0.cancel_order_message.size =
  asx_asxsecurities_trade_ouch_v2_0.order_token.size

-- Display: Cancel Order Message
asx_asxsecurities_trade_ouch_v2_0.cancel_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order Message
asx_asxsecurities_trade_ouch_v2_0.cancel_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token: Alpha
  index, order_token = asx_asxsecurities_trade_ouch_v2_0.order_token.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Order Message
asx_asxsecurities_trade_ouch_v2_0.cancel_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.cancel_order_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_ouch_v2_0.cancel_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_ouch_v2_0.cancel_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_ouch_v2_0.cancel_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Replace Order Message: The Replace Order message is used to amend an existing order that was
-- entered with ASX Trade OUCH. The response to a successful Replace Order message is an Order
-- Replaced message. If the amendment is rejected, the Order Rejected message will be returned.

asx_asxsecurities_trade_ouch_v2_0.replace_order_message = {}

-- Size: Replace Order Message
asx_asxsecurities_trade_ouch_v2_0.replace_order_message.size =
  asx_asxsecurities_trade_ouch_v2_0.existing_order_token.size + 
  asx_asxsecurities_trade_ouch_v2_0.replacement_order_token.size + 
  asx_asxsecurities_trade_ouch_v2_0.quantity.size + 
  asx_asxsecurities_trade_ouch_v2_0.price.size + 
  asx_asxsecurities_trade_ouch_v2_0.open_close.size + 
  asx_asxsecurities_trade_ouch_v2_0.client_account.size + 
  asx_asxsecurities_trade_ouch_v2_0.customer_info.size + 
  asx_asxsecurities_trade_ouch_v2_0.exchange_info.size + 
  asx_asxsecurities_trade_ouch_v2_0.capacity_of_participant.size + 
  asx_asxsecurities_trade_ouch_v2_0.directed_wholesale.size + 
  asx_asxsecurities_trade_ouch_v2_0.execution_venue.size + 
  asx_asxsecurities_trade_ouch_v2_0.intermediary_id.size + 
  asx_asxsecurities_trade_ouch_v2_0.order_origin.size + 
  asx_asxsecurities_trade_ouch_v2_0.filler.size + 
  asx_asxsecurities_trade_ouch_v2_0.short_sell_quantity.size + 
  asx_asxsecurities_trade_ouch_v2_0.minimum_acceptable_quantity.size

-- Display: Replace Order Message
asx_asxsecurities_trade_ouch_v2_0.replace_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replace Order Message
asx_asxsecurities_trade_ouch_v2_0.replace_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Existing Order Token: Alpha
  index, existing_order_token = asx_asxsecurities_trade_ouch_v2_0.existing_order_token.dissect(buffer, index, packet, parent)

  -- Replacement Order Token: Alpha
  index, replacement_order_token = asx_asxsecurities_trade_ouch_v2_0.replacement_order_token.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = asx_asxsecurities_trade_ouch_v2_0.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = asx_asxsecurities_trade_ouch_v2_0.price.dissect(buffer, index, packet, parent)

  -- Open Close: Numeric
  index, open_close = asx_asxsecurities_trade_ouch_v2_0.open_close.dissect(buffer, index, packet, parent)

  -- Client Account: Alpha
  index, client_account = asx_asxsecurities_trade_ouch_v2_0.client_account.dissect(buffer, index, packet, parent)

  -- Customer Info: Alpha
  index, customer_info = asx_asxsecurities_trade_ouch_v2_0.customer_info.dissect(buffer, index, packet, parent)

  -- Exchange Info: Alpha
  index, exchange_info = asx_asxsecurities_trade_ouch_v2_0.exchange_info.dissect(buffer, index, packet, parent)

  -- Capacity Of Participant: Alpha
  index, capacity_of_participant = asx_asxsecurities_trade_ouch_v2_0.capacity_of_participant.dissect(buffer, index, packet, parent)

  -- Directed Wholesale: Alpha
  index, directed_wholesale = asx_asxsecurities_trade_ouch_v2_0.directed_wholesale.dissect(buffer, index, packet, parent)

  -- Execution Venue: Alpha
  index, execution_venue = asx_asxsecurities_trade_ouch_v2_0.execution_venue.dissect(buffer, index, packet, parent)

  -- Intermediary Id: Alpha
  index, intermediary_id = asx_asxsecurities_trade_ouch_v2_0.intermediary_id.dissect(buffer, index, packet, parent)

  -- Order Origin: Alpha
  index, order_origin = asx_asxsecurities_trade_ouch_v2_0.order_origin.dissect(buffer, index, packet, parent)

  -- Filler: Alpha
  index, filler = asx_asxsecurities_trade_ouch_v2_0.filler.dissect(buffer, index, packet, parent)

  -- Short Sell Quantity: Numeric
  index, short_sell_quantity = asx_asxsecurities_trade_ouch_v2_0.short_sell_quantity.dissect(buffer, index, packet, parent)

  -- Minimum Acceptable Quantity: Numeric
  index, minimum_acceptable_quantity = asx_asxsecurities_trade_ouch_v2_0.minimum_acceptable_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replace Order Message
asx_asxsecurities_trade_ouch_v2_0.replace_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.replace_order_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_ouch_v2_0.replace_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_ouch_v2_0.replace_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_ouch_v2_0.replace_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Enter Order Message: The Enter Order message is used to enter a new order into the market. The
-- response to a successful Enter Order message is an Order Accepted message. If the order is
-- rejected, the Order Rejected message will be returned.

asx_asxsecurities_trade_ouch_v2_0.enter_order_message = {}

-- Size: Enter Order Message
asx_asxsecurities_trade_ouch_v2_0.enter_order_message.size =
  asx_asxsecurities_trade_ouch_v2_0.order_token.size + 
  asx_asxsecurities_trade_ouch_v2_0.order_book_id.size + 
  asx_asxsecurities_trade_ouch_v2_0.side.size + 
  asx_asxsecurities_trade_ouch_v2_0.quantity.size + 
  asx_asxsecurities_trade_ouch_v2_0.price.size + 
  asx_asxsecurities_trade_ouch_v2_0.time_in_force.size + 
  asx_asxsecurities_trade_ouch_v2_0.open_close.size + 
  asx_asxsecurities_trade_ouch_v2_0.client_account.size + 
  asx_asxsecurities_trade_ouch_v2_0.customer_info.size + 
  asx_asxsecurities_trade_ouch_v2_0.exchange_info.size + 
  asx_asxsecurities_trade_ouch_v2_0.clearing_participant.size + 
  asx_asxsecurities_trade_ouch_v2_0.crossing_key.size + 
  asx_asxsecurities_trade_ouch_v2_0.capacity_of_participant.size + 
  asx_asxsecurities_trade_ouch_v2_0.directed_wholesale.size + 
  asx_asxsecurities_trade_ouch_v2_0.execution_venue.size + 
  asx_asxsecurities_trade_ouch_v2_0.intermediary_id.size + 
  asx_asxsecurities_trade_ouch_v2_0.order_origin.size + 
  asx_asxsecurities_trade_ouch_v2_0.filler.size + 
  asx_asxsecurities_trade_ouch_v2_0.ouch_order_type.size + 
  asx_asxsecurities_trade_ouch_v2_0.short_sell_quantity.size + 
  asx_asxsecurities_trade_ouch_v2_0.minimum_acceptable_quantity.size

-- Display: Enter Order Message
asx_asxsecurities_trade_ouch_v2_0.enter_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enter Order Message
asx_asxsecurities_trade_ouch_v2_0.enter_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token: Alpha
  index, order_token = asx_asxsecurities_trade_ouch_v2_0.order_token.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = asx_asxsecurities_trade_ouch_v2_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxsecurities_trade_ouch_v2_0.side.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = asx_asxsecurities_trade_ouch_v2_0.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = asx_asxsecurities_trade_ouch_v2_0.price.dissect(buffer, index, packet, parent)

  -- Time In Force: Numeric
  index, time_in_force = asx_asxsecurities_trade_ouch_v2_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Open Close: Numeric
  index, open_close = asx_asxsecurities_trade_ouch_v2_0.open_close.dissect(buffer, index, packet, parent)

  -- Client Account: Alpha
  index, client_account = asx_asxsecurities_trade_ouch_v2_0.client_account.dissect(buffer, index, packet, parent)

  -- Customer Info: Alpha
  index, customer_info = asx_asxsecurities_trade_ouch_v2_0.customer_info.dissect(buffer, index, packet, parent)

  -- Exchange Info: Alpha
  index, exchange_info = asx_asxsecurities_trade_ouch_v2_0.exchange_info.dissect(buffer, index, packet, parent)

  -- Clearing Participant: Alpha
  index, clearing_participant = asx_asxsecurities_trade_ouch_v2_0.clearing_participant.dissect(buffer, index, packet, parent)

  -- Crossing Key: Numeric
  index, crossing_key = asx_asxsecurities_trade_ouch_v2_0.crossing_key.dissect(buffer, index, packet, parent)

  -- Capacity Of Participant: Alpha
  index, capacity_of_participant = asx_asxsecurities_trade_ouch_v2_0.capacity_of_participant.dissect(buffer, index, packet, parent)

  -- Directed Wholesale: Alpha
  index, directed_wholesale = asx_asxsecurities_trade_ouch_v2_0.directed_wholesale.dissect(buffer, index, packet, parent)

  -- Execution Venue: Alpha
  index, execution_venue = asx_asxsecurities_trade_ouch_v2_0.execution_venue.dissect(buffer, index, packet, parent)

  -- Intermediary Id: Alpha
  index, intermediary_id = asx_asxsecurities_trade_ouch_v2_0.intermediary_id.dissect(buffer, index, packet, parent)

  -- Order Origin: Alpha
  index, order_origin = asx_asxsecurities_trade_ouch_v2_0.order_origin.dissect(buffer, index, packet, parent)

  -- Filler: Alpha
  index, filler = asx_asxsecurities_trade_ouch_v2_0.filler.dissect(buffer, index, packet, parent)

  -- Ouch Order Type: Alpha
  index, ouch_order_type = asx_asxsecurities_trade_ouch_v2_0.ouch_order_type.dissect(buffer, index, packet, parent)

  -- Short Sell Quantity: Numeric
  index, short_sell_quantity = asx_asxsecurities_trade_ouch_v2_0.short_sell_quantity.dissect(buffer, index, packet, parent)

  -- Minimum Acceptable Quantity: Numeric
  index, minimum_acceptable_quantity = asx_asxsecurities_trade_ouch_v2_0.minimum_acceptable_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Enter Order Message
asx_asxsecurities_trade_ouch_v2_0.enter_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.enter_order_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_ouch_v2_0.enter_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_ouch_v2_0.enter_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_ouch_v2_0.enter_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

asx_asxsecurities_trade_ouch_v2_0.unsequenced_message = {}

-- Dispatch: Unsequenced Message
asx_asxsecurities_trade_ouch_v2_0.unsequenced_message.dispatch = {
  ["O"] = asx_asxsecurities_trade_ouch_v2_0.enter_order_message.dissect,
  ["U"] = asx_asxsecurities_trade_ouch_v2_0.replace_order_message.dissect,
  ["X"] = asx_asxsecurities_trade_ouch_v2_0.cancel_order_message.dissect,
  ["Y"] = asx_asxsecurities_trade_ouch_v2_0.cancel_by_order_id_message.dissect,
}

-- Dissect: Unsequenced Message
asx_asxsecurities_trade_ouch_v2_0.unsequenced_message.dissect = function(buffer, offset, packet, parent, unsequenced_message_type)
  local dissect = asx_asxsecurities_trade_ouch_v2_0.unsequenced_message.dispatch[unsequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

asx_asxsecurities_trade_ouch_v2_0.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
asx_asxsecurities_trade_ouch_v2_0.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
asx_asxsecurities_trade_ouch_v2_0.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
asx_asxsecurities_trade_ouch_v2_0.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String Enum with 4 values
  index, unsequenced_message_type = asx_asxsecurities_trade_ouch_v2_0.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Unsequenced Message: Runtime Type with 4 branches
  index = asx_asxsecurities_trade_ouch_v2_0.unsequenced_message.dissect(buffer, index, packet, parent, unsequenced_message_type)

  return index
end

-- Dissect: Unsequenced Data Packet
asx_asxsecurities_trade_ouch_v2_0.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = asx_asxsecurities_trade_ouch_v2_0.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = asx_asxsecurities_trade_ouch_v2_0.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = asx_asxsecurities_trade_ouch_v2_0.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    asx_asxsecurities_trade_ouch_v2_0.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

asx_asxsecurities_trade_ouch_v2_0.login_request_packet = {}

-- Size: Login Request Packet
asx_asxsecurities_trade_ouch_v2_0.login_request_packet.size =
  asx_asxsecurities_trade_ouch_v2_0.username.size + 
  asx_asxsecurities_trade_ouch_v2_0.password.size + 
  asx_asxsecurities_trade_ouch_v2_0.requested_session.size + 
  asx_asxsecurities_trade_ouch_v2_0.requested_sequence_number.size

-- Display: Login Request Packet
asx_asxsecurities_trade_ouch_v2_0.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
asx_asxsecurities_trade_ouch_v2_0.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = asx_asxsecurities_trade_ouch_v2_0.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = asx_asxsecurities_trade_ouch_v2_0.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = asx_asxsecurities_trade_ouch_v2_0.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = asx_asxsecurities_trade_ouch_v2_0.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
asx_asxsecurities_trade_ouch_v2_0.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.login_request_packet, buffer(offset, 0))
    local index = asx_asxsecurities_trade_ouch_v2_0.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_ouch_v2_0.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_ouch_v2_0.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

asx_asxsecurities_trade_ouch_v2_0.client_payload = {}

-- Dispatch: Client Payload
asx_asxsecurities_trade_ouch_v2_0.client_payload.dispatch = {
  ["+"] = asx_asxsecurities_trade_ouch_v2_0.debug_packet.dissect,
  ["L"] = asx_asxsecurities_trade_ouch_v2_0.login_request_packet.dissect,
  ["U"] = asx_asxsecurities_trade_ouch_v2_0.unsequenced_data_packet.dissect,
  ["R"] = asx_asxsecurities_trade_ouch_v2_0.client_heartbeat.dissect,
  ["O"] = asx_asxsecurities_trade_ouch_v2_0.logout_request.dissect,
}

-- Dissect: Client Payload
asx_asxsecurities_trade_ouch_v2_0.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = asx_asxsecurities_trade_ouch_v2_0.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: Packet header of a packet sent by the client

asx_asxsecurities_trade_ouch_v2_0.client_packet_header = {}

-- Size: Client Packet Header
asx_asxsecurities_trade_ouch_v2_0.client_packet_header.size =
  asx_asxsecurities_trade_ouch_v2_0.packet_length.size + 
  asx_asxsecurities_trade_ouch_v2_0.client_packet_type.size

-- Display: Client Packet Header
asx_asxsecurities_trade_ouch_v2_0.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
asx_asxsecurities_trade_ouch_v2_0.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = asx_asxsecurities_trade_ouch_v2_0.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = asx_asxsecurities_trade_ouch_v2_0.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
asx_asxsecurities_trade_ouch_v2_0.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.client_packet_header, buffer(offset, 0))
    local index = asx_asxsecurities_trade_ouch_v2_0.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_ouch_v2_0.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_ouch_v2_0.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

asx_asxsecurities_trade_ouch_v2_0.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
asx_asxsecurities_trade_ouch_v2_0.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
asx_asxsecurities_trade_ouch_v2_0.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = asx_asxsecurities_trade_ouch_v2_0.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = asx_asxsecurities_trade_ouch_v2_0.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
asx_asxsecurities_trade_ouch_v2_0.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(asx_asxsecurities_trade_ouch_v2_0.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_asx_asxsecurities_trade_ouch_v2_0.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_asx_asxsecurities_trade_ouch_v2_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = asx_asxsecurities_trade_ouch_v2_0.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(asx_asxsecurities_trade_ouch_v2_0.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_asx_asxsecurities_trade_ouch_v2_0.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_asx_asxsecurities_trade_ouch_v2_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < asx_asxsecurities_trade_ouch_v2_0.client_packet_header.size then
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

asx_asxsecurities_trade_ouch_v2_0.client_packet = {}

-- Verify required size of Tcp packet
asx_asxsecurities_trade_ouch_v2_0.client_packet.requiredsize = function(buffer)
  return buffer:len() >= asx_asxsecurities_trade_ouch_v2_0.client_packet_header.size
end

-- Dissect Client Packet
asx_asxsecurities_trade_ouch_v2_0.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_asx_asxsecurities_trade_ouch_v2_0.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = asx_asxsecurities_trade_ouch_v2_0.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_asx_asxsecurities_trade_ouch_v2_0.init()
  asx_asxsecurities_trade_ouch_v2_0.accepted_sequence_number.current = nil
  asx_asxsecurities_trade_ouch_v2_0.conversation.current = nil
  asx_asxsecurities_trade_ouch_v2_0.conversation.flows = {}
end

-- Connection roles for Asx AsxSecurities Trade Ouch 2.0: Client is the initiator, Server is the acceptor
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
asx_asxsecurities_trade_ouch_v2_0.role = function(packet, buffer)
  if omi_asx_asxsecurities_trade_ouch_v2_0.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_asx_asxsecurities_trade_ouch_v2_0.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_asx_asxsecurities_trade_ouch_v2_0.prefs.acceptor_port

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
    if buffer ~= nil and not asx_asxsecurities_trade_ouch_v2_0.client_packet.fingerprint(buffer) and asx_asxsecurities_trade_ouch_v2_0.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_asx_asxsecurities_trade_ouch_v2_0.prefs.swap_sides then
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
asx_asxsecurities_trade_ouch_v2_0.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Asx AsxSecurities Trade Ouch 2.0
function omi_asx_asxsecurities_trade_ouch_v2_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_asx_asxsecurities_trade_ouch_v2_0.name

  local role = asx_asxsecurities_trade_ouch_v2_0.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0, buffer(), omi_asx_asxsecurities_trade_ouch_v2_0.description, "("..buffer:len().." Bytes)")
    return asx_asxsecurities_trade_ouch_v2_0.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_asx_asxsecurities_trade_ouch_v2_0, buffer(), omi_asx_asxsecurities_trade_ouch_v2_0.description, "("..buffer:len().." Bytes)")
  return asx_asxsecurities_trade_ouch_v2_0.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
asx_asxsecurities_trade_ouch_v2_0.client_packet.fingerprint = function(buffer)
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
asx_asxsecurities_trade_ouch_v2_0.server_packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for Asx AsxSecurities Trade Ouch 2.0 (Tcp)
local function omi_asx_asxsecurities_trade_ouch_v2_0_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not asx_asxsecurities_trade_ouch_v2_0.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not asx_asxsecurities_trade_ouch_v2_0.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_asx_asxsecurities_trade_ouch_v2_0
  omi_asx_asxsecurities_trade_ouch_v2_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Asx AsxSecurities Trade Ouch 2.0 (Tcp)
local function omi_asx_asxsecurities_trade_ouch_v2_0_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not asx_asxsecurities_trade_ouch_v2_0.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not asx_asxsecurities_trade_ouch_v2_0.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_asx_asxsecurities_trade_ouch_v2_0
  omi_asx_asxsecurities_trade_ouch_v2_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Asx AsxSecurities Trade Ouch 2.0 (Tcp): apply the heuristic of the sender's connection role
local function omi_asx_asxsecurities_trade_ouch_v2_0_tcp_heuristic(buffer, packet, parent)
  local role = asx_asxsecurities_trade_ouch_v2_0.role(packet)
  local initiator = omi_asx_asxsecurities_trade_ouch_v2_0_tcp_initiator_heuristic
  local acceptor = omi_asx_asxsecurities_trade_ouch_v2_0_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  asx_asxsecurities_trade_ouch_v2_0.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  asx_asxsecurities_trade_ouch_v2_0.swap(packet)

  return false
end

-- Register Heuristics for Asx AsxSecurities Trade Ouch 2.0
omi_asx_asxsecurities_trade_ouch_v2_0:register_heuristic("tcp", omi_asx_asxsecurities_trade_ouch_v2_0_tcp_heuristic)

-- Register Asx AsxSecurities Trade Ouch 2.0 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_asx_asxsecurities_trade_ouch_v2_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Australian Securities Exchange
--   Version: 2.0
--   Date: Wednesday, April 1, 2015
--   Specification: asx_036435.pdf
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
