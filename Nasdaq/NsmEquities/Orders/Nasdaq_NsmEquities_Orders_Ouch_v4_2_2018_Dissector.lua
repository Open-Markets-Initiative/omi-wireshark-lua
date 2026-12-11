-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NsmEquities Orders Ouch 4.2.2018 Protocol
local omi_nasdaq_nsmequities_orders_ouch_v4_2_2018 = Proto("Omi.Nasdaq.NsmEquities.Orders.Ouch.v4.2.2018", "Nasdaq NsmEquities Orders Ouch 4.2.2018")

-- Protocol table
local nasdaq_nsmequities_orders_ouch_v4_2_2018 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NsmEquities Orders Ouch 4.2.2018 Fields
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "nasdaq.nsmequities.orders.ouch.v4.2.2018.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.accepted_session = ProtoField.new("Accepted Session", "nasdaq.nsmequities.orders.ouch.v4.2.2018.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.bbo_weight_indicator = ProtoField.new("Bbo Weight Indicator", "nasdaq.nsmequities.orders.ouch.v4.2.2018.bboweightindicator", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.broken_trade_reason = ProtoField.new("Broken Trade Reason", "nasdaq.nsmequities.orders.ouch.v4.2.2018.brokentradereason", ftypes.STRING, nil, nil, nil, "The reason the trade was broken. See currently supported Broken Trade Reasons table below. Clients should anticipate additions to this list and thus support all capital letters of the English alphabet.")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.buy_sell_indicator = ProtoField.new("Buy Sell Indicator", "nasdaq.nsmequities.orders.ouch.v4.2.2018.buysellindicator", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.cancel_order_reason = ProtoField.new("Cancel Order Reason", "nasdaq.nsmequities.orders.ouch.v4.2.2018.cancelorderreason", ftypes.STRING, nil, nil, nil, "Reason the order was reduced or canceled. See currently supported Cancel Order Reasons below. Clients should anticipate additions to this list and thus support all capital letters of the English alphabet.")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.capacity = ProtoField.new("Capacity", "nasdaq.nsmequities.orders.ouch.v4.2.2018.capacity", ftypes.STRING, nil, nil, nil, "Values other than “A”, “P”, or “R” will be converted to “O” = Other")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.client_packet_type = ProtoField.new("Packet Type", "nasdaq.nsmequities.orders.ouch.v4.2.2018.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.cross_type = ProtoField.new("Cross Type", "nasdaq.nsmequities.orders.ouch.v4.2.2018.crosstype", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.customer_type = ProtoField.new("Customer Type", "nasdaq.nsmequities.orders.ouch.v4.2.2018.customertype", ftypes.STRING, nil, nil, nil, "Indicates if the order is a retail designated order (optional field)")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.debug_text = ProtoField.new("Debug Text", "nasdaq.nsmequities.orders.ouch.v4.2.2018.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.decrement_shares = ProtoField.new("Decrement Shares", "nasdaq.nsmequities.orders.ouch.v4.2.2018.decrementshares", ftypes.UINT32, nil, nil, nil, "The number of shares just decremented from the order. This number is incremental, not cumulative.")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.display = ProtoField.new("Display", "nasdaq.nsmequities.orders.ouch.v4.2.2018.display", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.event_code = ProtoField.new("Event Code", "nasdaq.nsmequities.orders.ouch.v4.2.2018.eventcode", ftypes.STRING, nil, nil, nil, "See Event Codes below.")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.executed_shares = ProtoField.new("Executed Shares", "nasdaq.nsmequities.orders.ouch.v4.2.2018.executedshares", ftypes.UINT32, nil, nil, nil, "Incremental number of shares executed")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.execution_price = ProtoField.new("Execution Price", "nasdaq.nsmequities.orders.ouch.v4.2.2018.executionprice", ftypes.DOUBLE, nil, nil, nil, "Price at which the trade would have occurred")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.existing_order_token = ProtoField.new("Existing Order Token", "nasdaq.nsmequities.orders.ouch.v4.2.2018.existingordertoken", ftypes.STRING, nil, nil, nil, "This must be filled out with the exact Order Token sent on the Enter Order Message or last Replace Order Message.")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.firm = ProtoField.new("Firm", "nasdaq.nsmequities.orders.ouch.v4.2.2018.firm", ftypes.STRING, nil, nil, nil, "This field should contain all caps. Firm Identifier for the order entry firm. One logical OUCH Account can potentially enter orders for multiple firms in a Service Bureau configuration. If this field is blank-filled, the default firm for the OUCH Account will be used.")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.intermarket_sweep_eligibility = ProtoField.new("Intermarket Sweep Eligibility", "nasdaq.nsmequities.orders.ouch.v4.2.2018.intermarketsweepeligibility", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.liquidity_flag = ProtoField.new("Liquidity Flag", "nasdaq.nsmequities.orders.ouch.v4.2.2018.liquidityflag", ftypes.STRING, nil, nil, nil, "Liquidity flag the order would have received")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.match_number = ProtoField.new("Match Number", "nasdaq.nsmequities.orders.ouch.v4.2.2018.matchnumber", ftypes.UINT64, nil, nil, nil, "Assigned by NASDAQ to each match executed. Each match consists of one buy and one sell. The matching buy and sell executions share the same match number.")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.minimum_quantity = ProtoField.new("Minimum Quantity", "nasdaq.nsmequities.orders.ouch.v4.2.2018.minimumquantity", ftypes.UINT32, nil, nil, nil, "Specifies the minimum acceptable quantity to execute")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.order_reference_number = ProtoField.new("Order Reference Number", "nasdaq.nsmequities.orders.ouch.v4.2.2018.orderreferencenumber", ftypes.UINT64, nil, nil, nil, "The day-unique Order Reference Number assigned by NASDAQ to this order")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.order_state = ProtoField.new("Order State", "nasdaq.nsmequities.orders.ouch.v4.2.2018.orderstate", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.order_token = ProtoField.new("Order Token", "nasdaq.nsmequities.orders.ouch.v4.2.2018.ordertoken", ftypes.STRING, nil, nil, nil, "As described above in Data Types. You can put any information you like. Token must be day-unique for each OUCH account.")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.packet_length = ProtoField.new("Packet Length", "nasdaq.nsmequities.orders.ouch.v4.2.2018.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.password = ProtoField.new("Password", "nasdaq.nsmequities.orders.ouch.v4.2.2018.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.previous_order_token = ProtoField.new("Previous Order Token", "nasdaq.nsmequities.orders.ouch.v4.2.2018.previousordertoken", ftypes.STRING, nil, nil, nil, "The Order Token of the order that was replaced")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.price = ProtoField.new("Price", "nasdaq.nsmequities.orders.ouch.v4.2.2018.price", ftypes.DOUBLE, nil, nil, nil, "The price of the order. Please refer to the section in Data Types for more clarification.")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.quantity_prevented_from_trading = ProtoField.new("Quantity Prevented From Trading", "nasdaq.nsmequities.orders.ouch.v4.2.2018.quantitypreventedfromtrading", ftypes.UINT32, nil, nil, nil, "Shares that would have executed if the trade would have occurred. Depending on AIQ type and the sizes of orders in question the value for this field could either be the same or different than the Decrement Shares field. For “Decrement both” they are always the same. For “Cancel oldest” they will be different if the incoming order is smaller than the resting order.")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.reason = ProtoField.new("Reason", "nasdaq.nsmequities.orders.ouch.v4.2.2018.reason", ftypes.STRING, nil, nil, nil, "Only value currently allowed is: N = Adjusted to NAV")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.reference_price = ProtoField.new("Reference Price", "nasdaq.nsmequities.orders.ouch.v4.2.2018.referenceprice", ftypes.DOUBLE, nil, nil, nil, "The reference price associated with the execution")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.reference_price_type = ProtoField.new("Reference Price Type", "nasdaq.nsmequities.orders.ouch.v4.2.2018.referencepricetype", ftypes.STRING, nil, nil, nil, "Only value currently supported is: I = Intraday Indicative Value")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "nasdaq.nsmequities.orders.ouch.v4.2.2018.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.rejected_order_reason = ProtoField.new("Rejected Order Reason", "nasdaq.nsmequities.orders.ouch.v4.2.2018.rejectedorderreason", ftypes.STRING, nil, nil, nil, "The reason the order was rejected. See currently supported Rejected Order Reasons below. Clients should anticipate additions to this list and thus support all capital letters of the English alphabet.")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.replacement_order_token = ProtoField.new("Replacement Order Token", "nasdaq.nsmequities.orders.ouch.v4.2.2018.replacementordertoken", ftypes.STRING, nil, nil, nil, "The Replacement Order Token field as entered")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "nasdaq.nsmequities.orders.ouch.v4.2.2018.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.requested_session = ProtoField.new("Requested Session", "nasdaq.nsmequities.orders.ouch.v4.2.2018.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "nasdaq.nsmequities.orders.ouch.v4.2.2018.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.server_packet_type = ProtoField.new("Packet Type", "nasdaq.nsmequities.orders.ouch.v4.2.2018.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.shares = ProtoField.new("Shares", "nasdaq.nsmequities.orders.ouch.v4.2.2018.shares", ftypes.UINT32, nil, nil, nil, "Total number of shares. Must be greater than zero and less than 1,000,000")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.stock = ProtoField.new("Stock", "nasdaq.nsmequities.orders.ouch.v4.2.2018.stock", ftypes.STRING, nil, nil, nil, "Stock Symbol")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.time_in_force = ProtoField.new("Time In Force", "nasdaq.nsmequities.orders.ouch.v4.2.2018.timeinforce", ftypes.UINT32, nil, nil, nil, "The number of seconds that this order should live before being automatically canceled. Special values for Time in Force are listed in Data Types above.")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.nsmequities.orders.ouch.v4.2.2018.timestamp", ftypes.UINT64, nil, nil, nil, "Timestamp – reflected as the number of nanoseconds past midnight.")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "nasdaq.nsmequities.orders.ouch.v4.2.2018.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.username = ProtoField.new("Username", "nasdaq.nsmequities.orders.ouch.v4.2.2018.username", ftypes.STRING, nil, nil, nil, "Session username")

-- Nasdaq NsmEquities Orders Ouch 4.2.2018 Framing
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.client_packet = ProtoField.new("Packet", "nasdaq.nsmequities.orders.ouch.v4.2.2018.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.client_packet_header = ProtoField.new("Packet Header", "nasdaq.nsmequities.orders.ouch.v4.2.2018.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.nsmequities.orders.ouch.v4.2.2018.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.server_packet = ProtoField.new("Packet", "nasdaq.nsmequities.orders.ouch.v4.2.2018.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.server_packet_header = ProtoField.new("Packet Header", "nasdaq.nsmequities.orders.ouch.v4.2.2018.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.nsmequities.orders.ouch.v4.2.2018.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Nasdaq NsmEquities Orders 4.2.2018 Application Messages
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.accepted_message = ProtoField.new("Accepted Message", "nasdaq.nsmequities.orders.ouch.v4.2.2018.acceptedmessage", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.aiq_cancelled_message = ProtoField.new("Aiq Cancelled Message", "nasdaq.nsmequities.orders.ouch.v4.2.2018.aiqcancelledmessage", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.broken_trade_message = ProtoField.new("Broken Trade Message", "nasdaq.nsmequities.orders.ouch.v4.2.2018.brokentrademessage", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.cancel_order_message = ProtoField.new("Cancel Order Message", "nasdaq.nsmequities.orders.ouch.v4.2.2018.cancelordermessage", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.cancel_pending_message = ProtoField.new("Cancel Pending Message", "nasdaq.nsmequities.orders.ouch.v4.2.2018.cancelpendingmessage", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.cancel_reject_message = ProtoField.new("Cancel Reject Message", "nasdaq.nsmequities.orders.ouch.v4.2.2018.cancelrejectmessage", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.canceled_message = ProtoField.new("Canceled Message", "nasdaq.nsmequities.orders.ouch.v4.2.2018.canceledmessage", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.enter_order_message = ProtoField.new("Enter Order Message", "nasdaq.nsmequities.orders.ouch.v4.2.2018.enterordermessage", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.executed_message = ProtoField.new("Executed Message", "nasdaq.nsmequities.orders.ouch.v4.2.2018.executedmessage", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.executed_with_reference_price_message = ProtoField.new("Executed With Reference Price Message", "nasdaq.nsmequities.orders.ouch.v4.2.2018.executedwithreferencepricemessage", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.modify_order_message = ProtoField.new("Modify Order Message", "nasdaq.nsmequities.orders.ouch.v4.2.2018.modifyordermessage", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.order_modified_message = ProtoField.new("Order Modified Message", "nasdaq.nsmequities.orders.ouch.v4.2.2018.ordermodifiedmessage", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.order_priority_update_message = ProtoField.new("Order Priority Update Message", "nasdaq.nsmequities.orders.ouch.v4.2.2018.orderpriorityupdatemessage", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.rejected_order_message = ProtoField.new("Rejected Order Message", "nasdaq.nsmequities.orders.ouch.v4.2.2018.rejectedordermessage", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.replace_order_message = ProtoField.new("Replace Order Message", "nasdaq.nsmequities.orders.ouch.v4.2.2018.replaceordermessage", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.replaced_message = ProtoField.new("Replaced Message", "nasdaq.nsmequities.orders.ouch.v4.2.2018.replacedmessage", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.sequenced_trade_now_message = ProtoField.new("Sequenced Trade Now Message", "nasdaq.nsmequities.orders.ouch.v4.2.2018.sequencedtradenowmessage", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.nsmequities.orders.ouch.v4.2.2018.systemeventmessage", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.trade_correction_message = ProtoField.new("Trade Correction Message", "nasdaq.nsmequities.orders.ouch.v4.2.2018.tradecorrectionmessage", ftypes.STRING)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.trade_now_message = ProtoField.new("Trade Now Message", "nasdaq.nsmequities.orders.ouch.v4.2.2018.tradenowmessage", ftypes.STRING)

-- Nasdaq NsmEquities Orders 4.2.2018 Session Messages
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "nasdaq.nsmequities.orders.ouch.v4.2.2018.clientheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.debug_packet = ProtoField.new("Debug Packet", "nasdaq.nsmequities.orders.ouch.v4.2.2018.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.nsmequities.orders.ouch.v4.2.2018.endofsession", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "nasdaq.nsmequities.orders.ouch.v4.2.2018.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "nasdaq.nsmequities.orders.ouch.v4.2.2018.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.login_request_packet = ProtoField.new("Login Request Packet", "nasdaq.nsmequities.orders.ouch.v4.2.2018.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.logout_request = ProtoField.new("Logout Request", "nasdaq.nsmequities.orders.ouch.v4.2.2018.logoutrequest", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "nasdaq.nsmequities.orders.ouch.v4.2.2018.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "nasdaq.nsmequities.orders.ouch.v4.2.2018.serverheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "nasdaq.nsmequities.orders.ouch.v4.2.2018.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Nasdaq NsmEquities Orders Ouch 4.2.2018 Generated Fields
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "nasdaq.nsmequities.orders.ouch.v4.2.2018.sequenceddatapacketsequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.experts.not_a_number = ProtoExpert.new("nasdaq.nsmequities.orders.ouch.v4.2.2018.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.experts.undecoded = ProtoExpert.new("nasdaq.nsmequities.orders.ouch.v4.2.2018.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.experts.trailing_bytes = ProtoExpert.new("nasdaq.nsmequities.orders.ouch.v4.2.2018.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.experts.packet_length_too_small = ProtoExpert.new("nasdaq.nsmequities.orders.ouch.v4.2.2018.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Nasdaq NsmEquities Orders Ouch 4.2.2018 Formatting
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
nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp_format = 3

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

-- Nasdaq NsmEquities Orders Ouch 4.2.2018 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.sequences = true

-- Register Nasdaq NsmEquities Orders Ouch 4.2.2018 Show Options
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.show_headers then
    show.headers = omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.show_headers
  end
  if show.session_messages ~= omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.show_session_messages then
    show.session_messages = omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.show_session_messages
  end
  if show.structs ~= omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.show_structs then
    show.structs = omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.show_structs
  end
  if show.sequences ~= omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.show_sequences then
    show.sequences = omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.show_sequences
  end
  if nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp_format ~= omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.timestamp_format then
    nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp_format = omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.timestamp_format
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
nasdaq_nsmequities_orders_ouch_v4_2_2018.conversation = {}
nasdaq_nsmequities_orders_ouch_v4_2_2018.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
nasdaq_nsmequities_orders_ouch_v4_2_2018.stream_frame = nil
nasdaq_nsmequities_orders_ouch_v4_2_2018.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
nasdaq_nsmequities_orders_ouch_v4_2_2018.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nasdaq_nsmequities_orders_ouch_v4_2_2018.conversation.data = function(packet)
  local key = nasdaq_nsmequities_orders_ouch_v4_2_2018.conversation.key(packet)
  local data = nasdaq_nsmequities_orders_ouch_v4_2_2018.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    nasdaq_nsmequities_orders_ouch_v4_2_2018.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nasdaq_nsmequities_orders_ouch_v4_2_2018.conversation.current = nil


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
-- Nasdaq NsmEquities Orders Ouch 4.2.2018 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_session = {}

-- Size: Accepted Session
nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_session.size = 10

-- Display: Accepted Session
nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.accepted_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bbo Weight Indicator

nasdaq_nsmequities_orders_ouch_v4_2_2018.bbo_weight_indicator = {}

-- Size: Bbo Weight Indicator
nasdaq_nsmequities_orders_ouch_v4_2_2018.bbo_weight_indicator.size = 1

-- Parse: Bbo Weight Indicator
nasdaq_nsmequities_orders_ouch_v4_2_2018.bbo_weight_indicator.parse = TvbRange.string

-- Display: Bbo Weight Indicator
nasdaq_nsmequities_orders_ouch_v4_2_2018.bbo_weight_indicator.display = function(value)
  if value == "0" then
    return "Bbo Weight Indicator: Less Than Point Two Percent (0)"
  end
  if value == "1" then
    return "Bbo Weight Indicator: Less Than One Percent (1)"
  end
  if value == "2" then
    return "Bbo Weight Indicator: Less Than Two Percent (2)"
  end
  if value == "3" then
    return "Bbo Weight Indicator: Greater Than Two Percent (3)"
  end
  if value == " " then
    return "Bbo Weight Indicator: Unspecified (<whitespace>)"
  end
  if value == "S" then
    return "Bbo Weight Indicator: Sets The Qbbo (S)"
  end
  if value == "N" then
    return "Bbo Weight Indicator: Improves The Nbbo Upon Entry (N)"
  end

  return "Bbo Weight Indicator: Unknown("..value..")"
end

-- Dissect: Bbo Weight Indicator
nasdaq_nsmequities_orders_ouch_v4_2_2018.bbo_weight_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.bbo_weight_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.bbo_weight_indicator.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.bbo_weight_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.bbo_weight_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broken Trade Reason: The reason the trade was broken. See currently supported Broken Trade
-- Reasons table below. Clients should anticipate additions to this list and thus support all
-- capital letters of the English alphabet.

nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_reason = {}

-- Size: Broken Trade Reason
nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_reason.size = 1

-- Parse: Broken Trade Reason
nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_reason.parse = TvbRange.string

-- Display: Broken Trade Reason
nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_reason.labels = {
  ["E"] = "Broken Trade Reason: Erroneous (E)",
  ["C"] = "Broken Trade Reason: Consent (C)",
  ["S"] = "Broken Trade Reason: Supervisory (S)",
  ["X"] = "Broken Trade Reason: External (X)",
}

nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_reason.display = function(value)
  return nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_reason.labels[value] or "Broken Trade Reason: Unknown("..value..")"
end

-- Dissect: Broken Trade Reason
nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_reason.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.broken_trade_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Sell Indicator

nasdaq_nsmequities_orders_ouch_v4_2_2018.buy_sell_indicator = {}

-- Size: Buy Sell Indicator
nasdaq_nsmequities_orders_ouch_v4_2_2018.buy_sell_indicator.size = 1

-- Parse: Buy Sell Indicator
nasdaq_nsmequities_orders_ouch_v4_2_2018.buy_sell_indicator.parse = TvbRange.string

-- Display: Buy Sell Indicator
nasdaq_nsmequities_orders_ouch_v4_2_2018.buy_sell_indicator.labels = {
  ["B"] = "Buy Sell Indicator: Buy (B)",
  ["S"] = "Buy Sell Indicator: Sell (S)",
  ["T"] = "Buy Sell Indicator: Sell Short (T)",
  ["E"] = "Buy Sell Indicator: Sell Short Exempt (E)",
}

nasdaq_nsmequities_orders_ouch_v4_2_2018.buy_sell_indicator.display = function(value)
  return nasdaq_nsmequities_orders_ouch_v4_2_2018.buy_sell_indicator.labels[value] or "Buy Sell Indicator: Unknown("..value..")"
end

-- Dissect: Buy Sell Indicator
nasdaq_nsmequities_orders_ouch_v4_2_2018.buy_sell_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.buy_sell_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.buy_sell_indicator.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.buy_sell_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.buy_sell_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Order Reason: Reason the order was reduced or canceled. See currently supported Cancel
-- Order Reasons below. Clients should anticipate additions to this list and thus support all
-- capital letters of the English alphabet.

nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_reason = {}

-- Size: Cancel Order Reason
nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_reason.size = 1

-- Parse: Cancel Order Reason
nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_reason.parse = TvbRange.string

-- Display: Cancel Order Reason
nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_reason.labels = {
  ["Q"] = "Cancel Order Reason: Self Match Prevention (Q)",
}

nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_reason.display = function(value)
  return nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_reason.labels[value] or "Cancel Order Reason: Unknown("..value..")"
end

-- Dissect: Cancel Order Reason
nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_reason.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.cancel_order_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Capacity: Values other than “A”, “P”, or “R” will be converted to “O” = Other

nasdaq_nsmequities_orders_ouch_v4_2_2018.capacity = {}

-- Size: Capacity
nasdaq_nsmequities_orders_ouch_v4_2_2018.capacity.size = 1

-- Parse: Capacity
nasdaq_nsmequities_orders_ouch_v4_2_2018.capacity.parse = TvbRange.string

-- Display: Capacity
nasdaq_nsmequities_orders_ouch_v4_2_2018.capacity.labels = {
  ["O"] = "Capacity: Other (O)",
  ["A"] = "Capacity: Agency (A)",
  ["P"] = "Capacity: Principal (P)",
  ["R"] = "Capacity: Riskless (R)",
}

nasdaq_nsmequities_orders_ouch_v4_2_2018.capacity.display = function(value)
  return nasdaq_nsmequities_orders_ouch_v4_2_2018.capacity.labels[value] or "Capacity: Unknown("..value..")"
end

-- Dissect: Capacity
nasdaq_nsmequities_orders_ouch_v4_2_2018.capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.capacity.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.capacity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Packet Type: Code identifying this packet type sent by the client

nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_type = {}

-- Size: Client Packet Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_type.size = 1

-- Parse: Client Packet Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_type.display = function(value)
  return nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_type.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cross Type

nasdaq_nsmequities_orders_ouch_v4_2_2018.cross_type = {}

-- Size: Cross Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.cross_type.size = 1

-- Parse: Cross Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.cross_type.parse = TvbRange.string

-- Display: Cross Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.cross_type.labels = {
  ["N"] = "Cross Type: No Cross (N)",
  ["O"] = "Cross Type: Opening (O)",
  ["C"] = "Cross Type: Closing (C)",
  ["H"] = "Cross Type: Halt Ipo Cross (H)",
  ["S"] = "Cross Type: Supplemental (S)",
  ["R"] = "Cross Type: Retail (R)",
  ["E"] = "Cross Type: Extended (E)",
}

nasdaq_nsmequities_orders_ouch_v4_2_2018.cross_type.display = function(value)
  return nasdaq_nsmequities_orders_ouch_v4_2_2018.cross_type.labels[value] or "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.cross_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.cross_type.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.cross_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Customer Type: Indicates if the order is a retail designated order (optional field)

nasdaq_nsmequities_orders_ouch_v4_2_2018.customer_type = {}

-- Size: Customer Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.customer_type.size = 1

-- Parse: Customer Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.customer_type.parse = TvbRange.string

-- Display: Customer Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.customer_type.display = function(value)
  if value == "R" then
    return "Customer Type: Retail Designated (R)"
  end
  if value == "N" then
    return "Customer Type: Not A Retail Designated (N)"
  end
  if value == " " then
    return "Customer Type: Default (<whitespace>)"
  end

  return "Customer Type: Unknown("..value..")"
end

-- Dissect: Customer Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.customer_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.customer_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.customer_type.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.customer_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.customer_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Debug Text: Free form human readable text

nasdaq_nsmequities_orders_ouch_v4_2_2018.debug_text = {}

-- Display: Debug Text
nasdaq_nsmequities_orders_ouch_v4_2_2018.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
nasdaq_nsmequities_orders_ouch_v4_2_2018.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.debug_text, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Decrement Shares: The number of shares just decremented from the order. This number is
-- incremental, not cumulative.

nasdaq_nsmequities_orders_ouch_v4_2_2018.decrement_shares = {}

-- Size: Decrement Shares
nasdaq_nsmequities_orders_ouch_v4_2_2018.decrement_shares.size = 4

-- Parse: Decrement Shares
nasdaq_nsmequities_orders_ouch_v4_2_2018.decrement_shares.parse = TvbRange.uint

-- Display: Decrement Shares
nasdaq_nsmequities_orders_ouch_v4_2_2018.decrement_shares.display = function(value)
  return "Decrement Shares: "..value
end

-- Dissect: Decrement Shares
nasdaq_nsmequities_orders_ouch_v4_2_2018.decrement_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.decrement_shares.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.decrement_shares.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.decrement_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.decrement_shares, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Display

nasdaq_nsmequities_orders_ouch_v4_2_2018.display = {}

-- Size: Display
nasdaq_nsmequities_orders_ouch_v4_2_2018.display.size = 1

-- Parse: Display
nasdaq_nsmequities_orders_ouch_v4_2_2018.display.parse = TvbRange.string

-- Display: Display
nasdaq_nsmequities_orders_ouch_v4_2_2018.display.labels = {
  ["Y"] = "Display: Anonymous Price (Y)",
}

nasdaq_nsmequities_orders_ouch_v4_2_2018.display.display = function(value)
  return nasdaq_nsmequities_orders_ouch_v4_2_2018.display.labels[value] or "Display: Unknown("..value..")"
end

-- Dissect: Display
nasdaq_nsmequities_orders_ouch_v4_2_2018.display.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.display.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.display.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.display.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.display, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Code: See Event Codes below.

nasdaq_nsmequities_orders_ouch_v4_2_2018.event_code = {}

-- Size: Event Code
nasdaq_nsmequities_orders_ouch_v4_2_2018.event_code.size = 1

-- Parse: Event Code
nasdaq_nsmequities_orders_ouch_v4_2_2018.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_nsmequities_orders_ouch_v4_2_2018.event_code.labels = {
  ["S"] = "Event Code: Start Of Day— This Is Always The First Message Each Day (S)",
  ["E"] = "Event Code: End Of Day— This Indicates That Nasdaq Is Now Closed And Will Not Accept Any New Orders Or Replaces In This Session (E)",
}

nasdaq_nsmequities_orders_ouch_v4_2_2018.event_code.display = function(value)
  return nasdaq_nsmequities_orders_ouch_v4_2_2018.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_nsmequities_orders_ouch_v4_2_2018.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.event_code.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.event_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Executed Shares: Incremental number of shares executed

nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_shares = {}

-- Size: Executed Shares
nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_shares.size = 4

-- Parse: Executed Shares
nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_shares.parse = TvbRange.uint

-- Display: Executed Shares
nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_shares.display = function(value)
  return "Executed Shares: "..value
end

-- Dissect: Executed Shares
nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_shares.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_shares.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.executed_shares, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Execution Price: Price at which the trade would have occurred

nasdaq_nsmequities_orders_ouch_v4_2_2018.execution_price = {}

-- Size: Execution Price
nasdaq_nsmequities_orders_ouch_v4_2_2018.execution_price.size = 4

-- Parse: Execution Price
nasdaq_nsmequities_orders_ouch_v4_2_2018.execution_price.parse = TvbRange.uint

-- Display: Execution Price
nasdaq_nsmequities_orders_ouch_v4_2_2018.execution_price.display = function(value)
  return "Execution Price: "..value
end

-- Translate: Execution Price
nasdaq_nsmequities_orders_ouch_v4_2_2018.execution_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Execution Price
nasdaq_nsmequities_orders_ouch_v4_2_2018.execution_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.execution_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_orders_ouch_v4_2_2018.execution_price.parse(range)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.execution_price.translate(raw)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.execution_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.execution_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Existing Order Token: This must be filled out with the exact Order Token sent on the Enter Order
-- Message or last Replace Order Message.

nasdaq_nsmequities_orders_ouch_v4_2_2018.existing_order_token = {}

-- Size: Existing Order Token
nasdaq_nsmequities_orders_ouch_v4_2_2018.existing_order_token.size = 14

-- Display: Existing Order Token
nasdaq_nsmequities_orders_ouch_v4_2_2018.existing_order_token.display = function(value)
  return "Existing Order Token: "..value
end

-- Dissect: Existing Order Token
nasdaq_nsmequities_orders_ouch_v4_2_2018.existing_order_token.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.existing_order_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.existing_order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.existing_order_token, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Firm: This field should contain all caps. Firm Identifier for the order entry firm. One logical
-- OUCH Account can potentially enter orders for multiple firms in a Service Bureau configuration.
-- If this field is blank-filled, the default firm for the OUCH Account will be used.

nasdaq_nsmequities_orders_ouch_v4_2_2018.firm = {}

-- Size: Firm
nasdaq_nsmequities_orders_ouch_v4_2_2018.firm.size = 4

-- Display: Firm
nasdaq_nsmequities_orders_ouch_v4_2_2018.firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Firm: No Value"
  end

  return "Firm: "..value
end

-- Dissect: Firm
nasdaq_nsmequities_orders_ouch_v4_2_2018.firm.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.firm.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Firm: No Value"
  end

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Intermarket Sweep Eligibility

nasdaq_nsmequities_orders_ouch_v4_2_2018.intermarket_sweep_eligibility = {}

-- Size: Intermarket Sweep Eligibility
nasdaq_nsmequities_orders_ouch_v4_2_2018.intermarket_sweep_eligibility.size = 1

-- Parse: Intermarket Sweep Eligibility
nasdaq_nsmequities_orders_ouch_v4_2_2018.intermarket_sweep_eligibility.parse = TvbRange.string

-- Display: Intermarket Sweep Eligibility
nasdaq_nsmequities_orders_ouch_v4_2_2018.intermarket_sweep_eligibility.labels = {
  ["Y"] = "Intermarket Sweep Eligibility: Eligible (Y)",
  ["N"] = "Intermarket Sweep Eligibility: Not Eligible (N)",
  ["y"] = "Intermarket Sweep Eligibility: Trade At (y)",
}

nasdaq_nsmequities_orders_ouch_v4_2_2018.intermarket_sweep_eligibility.display = function(value)
  return nasdaq_nsmequities_orders_ouch_v4_2_2018.intermarket_sweep_eligibility.labels[value] or "Intermarket Sweep Eligibility: Unknown("..value..")"
end

-- Dissect: Intermarket Sweep Eligibility
nasdaq_nsmequities_orders_ouch_v4_2_2018.intermarket_sweep_eligibility.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.intermarket_sweep_eligibility.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.intermarket_sweep_eligibility.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.intermarket_sweep_eligibility.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.intermarket_sweep_eligibility, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidity Flag: Liquidity flag the order would have received

nasdaq_nsmequities_orders_ouch_v4_2_2018.liquidity_flag = {}

-- Size: Liquidity Flag
nasdaq_nsmequities_orders_ouch_v4_2_2018.liquidity_flag.size = 1

-- Parse: Liquidity Flag
nasdaq_nsmequities_orders_ouch_v4_2_2018.liquidity_flag.parse = TvbRange.string

-- Display: Liquidity Flag
nasdaq_nsmequities_orders_ouch_v4_2_2018.liquidity_flag.labels = {
  ["A"] = "Liquidity Flag: Added (A)",
  ["R"] = "Liquidity Flag: Removed (R)",
  ["O"] = "Liquidity Flag: Opening (O)",
  ["M"] = "Liquidity Flag: Opening Cross (M)",
  ["C"] = "Liquidity Flag: Closing (C)",
  ["L"] = "Liquidity Flag: Closing Cross (L)",
  ["H"] = "Liquidity Flag: Halt Ipo (H)",
  ["K"] = "Liquidity Flag: Halt (K)",
  ["J"] = "Liquidity Flag: Non Displayed (J)",
  ["W"] = "Liquidity Flag: Added Post Only (W)",
  ["m"] = "Liquidity Flag: Removed At Midpoint (m)",
  ["k"] = "Liquidity Flag: Added Via Midpoint (k)",
  ["0"] = "Liquidity Flag: Supplemental (0)",
  ["7"] = "Liquidity Flag: Improves Nbbo (7)",
  ["8"] = "Liquidity Flag: Sets Qbbo While Joining Nbbo (8)",
  ["d"] = "Liquidity Flag: Retail Designated Removed Liquidity (d)",
  ["e"] = "Liquidity Flag: Retail Designated Added Displayed Liquidity (e)",
  ["f"] = "Liquidity Flag: Retail Designated Added Non Displayed Liquidity (f)",
  ["j"] = "Liquidity Flag: Rpi Retail Price Improving (j)",
  ["r"] = "Liquidity Flag: Retail Order Removes Rpi Liquidity (r)",
  ["t"] = "Liquidity Flag: Retail Order Removes Other Price Improving Liquidity (t)",
  ["4"] = "Liquidity Flag: Added Displayed In Group A (4)",
  ["5"] = "Liquidity Flag: Added Non Displayed In Group A (5)",
  ["6"] = "Liquidity Flag: Removed In Group A (6)",
  ["g"] = "Liquidity Flag: Added Non Displayed Mid Point In Group A (g)",
  ["n"] = "Liquidity Flag: Midpoint (n)",
}

nasdaq_nsmequities_orders_ouch_v4_2_2018.liquidity_flag.display = function(value)
  return nasdaq_nsmequities_orders_ouch_v4_2_2018.liquidity_flag.labels[value] or "Liquidity Flag: Unknown("..value..")"
end

-- Dissect: Liquidity Flag
nasdaq_nsmequities_orders_ouch_v4_2_2018.liquidity_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.liquidity_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.liquidity_flag.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.liquidity_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.liquidity_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Match Number: Assigned by NASDAQ to each match executed. Each match consists of one buy and one
-- sell. The matching buy and sell executions share the same match number.

nasdaq_nsmequities_orders_ouch_v4_2_2018.match_number = {}

-- Size: Match Number
nasdaq_nsmequities_orders_ouch_v4_2_2018.match_number.size = 8

-- Parse: Match Number
nasdaq_nsmequities_orders_ouch_v4_2_2018.match_number.parse = TvbRange.uint64

-- Display: Match Number
nasdaq_nsmequities_orders_ouch_v4_2_2018.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
nasdaq_nsmequities_orders_ouch_v4_2_2018.match_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.match_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.match_number.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.match_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Minimum Quantity: Specifies the minimum acceptable quantity to execute

nasdaq_nsmequities_orders_ouch_v4_2_2018.minimum_quantity = {}

-- Size: Minimum Quantity
nasdaq_nsmequities_orders_ouch_v4_2_2018.minimum_quantity.size = 4

-- Parse: Minimum Quantity
nasdaq_nsmequities_orders_ouch_v4_2_2018.minimum_quantity.parse = TvbRange.uint

-- Display: Minimum Quantity
nasdaq_nsmequities_orders_ouch_v4_2_2018.minimum_quantity.display = function(value)
  return "Minimum Quantity: "..value
end

-- Dissect: Minimum Quantity
nasdaq_nsmequities_orders_ouch_v4_2_2018.minimum_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.minimum_quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.minimum_quantity.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.minimum_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.minimum_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Reference Number: The day-unique Order Reference Number assigned by NASDAQ to this order

nasdaq_nsmequities_orders_ouch_v4_2_2018.order_reference_number = {}

-- Size: Order Reference Number
nasdaq_nsmequities_orders_ouch_v4_2_2018.order_reference_number.size = 8

-- Parse: Order Reference Number
nasdaq_nsmequities_orders_ouch_v4_2_2018.order_reference_number.parse = TvbRange.uint64

-- Display: Order Reference Number
nasdaq_nsmequities_orders_ouch_v4_2_2018.order_reference_number.display = function(value)
  return "Order Reference Number: "..value
end

-- Dissect: Order Reference Number
nasdaq_nsmequities_orders_ouch_v4_2_2018.order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_reference_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_reference_number.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.order_reference_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order State

nasdaq_nsmequities_orders_ouch_v4_2_2018.order_state = {}

-- Size: Order State
nasdaq_nsmequities_orders_ouch_v4_2_2018.order_state.size = 1

-- Parse: Order State
nasdaq_nsmequities_orders_ouch_v4_2_2018.order_state.parse = TvbRange.string

-- Display: Order State
nasdaq_nsmequities_orders_ouch_v4_2_2018.order_state.labels = {
  ["L"] = "Order State: Order Live (L)",
  ["D"] = "Order State: Order Dead (D)",
}

nasdaq_nsmequities_orders_ouch_v4_2_2018.order_state.display = function(value)
  return nasdaq_nsmequities_orders_ouch_v4_2_2018.order_state.labels[value] or "Order State: Unknown("..value..")"
end

-- Dissect: Order State
nasdaq_nsmequities_orders_ouch_v4_2_2018.order_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_state.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_state.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.order_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Token: As described above in Data Types. You can put any information you like. Token must
-- be day-unique for each OUCH account.

nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token = {}

-- Size: Order Token
nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.size = 14

-- Display: Order Token
nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.display = function(value)
  return "Order Token: "..value
end

-- Dissect: Order Token
nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.order_token, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Length: Length of data message not including this field

nasdaq_nsmequities_orders_ouch_v4_2_2018.packet_length = {}

-- Size: Packet Length
nasdaq_nsmequities_orders_ouch_v4_2_2018.packet_length.size = 2

-- Parse: Packet Length
nasdaq_nsmequities_orders_ouch_v4_2_2018.packet_length.parse = TvbRange.uint

-- Display: Packet Length
nasdaq_nsmequities_orders_ouch_v4_2_2018.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
nasdaq_nsmequities_orders_ouch_v4_2_2018.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.packet_length.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.packet_length.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.packet_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Password: Login password

nasdaq_nsmequities_orders_ouch_v4_2_2018.password = {}

-- Size: Password
nasdaq_nsmequities_orders_ouch_v4_2_2018.password.size = 10

-- Display: Password
nasdaq_nsmequities_orders_ouch_v4_2_2018.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nasdaq_nsmequities_orders_ouch_v4_2_2018.password.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.password, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Previous Order Token: The Order Token of the order that was replaced

nasdaq_nsmequities_orders_ouch_v4_2_2018.previous_order_token = {}

-- Size: Previous Order Token
nasdaq_nsmequities_orders_ouch_v4_2_2018.previous_order_token.size = 14

-- Display: Previous Order Token
nasdaq_nsmequities_orders_ouch_v4_2_2018.previous_order_token.display = function(value)
  return "Previous Order Token: "..value
end

-- Dissect: Previous Order Token
nasdaq_nsmequities_orders_ouch_v4_2_2018.previous_order_token.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.previous_order_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.previous_order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.previous_order_token, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: The price of the order. Please refer to the section in Data Types for more clarification.

nasdaq_nsmequities_orders_ouch_v4_2_2018.price = {}

-- Size: Price
nasdaq_nsmequities_orders_ouch_v4_2_2018.price.size = 4

-- Parse: Price
nasdaq_nsmequities_orders_ouch_v4_2_2018.price.parse = TvbRange.uint

-- Display: Price
nasdaq_nsmequities_orders_ouch_v4_2_2018.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nasdaq_nsmequities_orders_ouch_v4_2_2018.price.translate = function(raw)
  return raw/10000
end

-- Dissect: Price
nasdaq_nsmequities_orders_ouch_v4_2_2018.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_orders_ouch_v4_2_2018.price.parse(range)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.price.translate(raw)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Prevented From Trading: Shares that would have executed if the trade would have
-- occurred. Depending on AIQ type and the sizes of orders in question the value for this field
-- could either be the same or different than the Decrement Shares field. For “Decrement both” they
-- are always the same. For “Cancel oldest” they will be different if the incoming order is smaller
-- than the resting order.

nasdaq_nsmequities_orders_ouch_v4_2_2018.quantity_prevented_from_trading = {}

-- Size: Quantity Prevented From Trading
nasdaq_nsmequities_orders_ouch_v4_2_2018.quantity_prevented_from_trading.size = 4

-- Parse: Quantity Prevented From Trading
nasdaq_nsmequities_orders_ouch_v4_2_2018.quantity_prevented_from_trading.parse = TvbRange.uint

-- Display: Quantity Prevented From Trading
nasdaq_nsmequities_orders_ouch_v4_2_2018.quantity_prevented_from_trading.display = function(value)
  return "Quantity Prevented From Trading: "..value
end

-- Dissect: Quantity Prevented From Trading
nasdaq_nsmequities_orders_ouch_v4_2_2018.quantity_prevented_from_trading.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.quantity_prevented_from_trading.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.quantity_prevented_from_trading.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.quantity_prevented_from_trading.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.quantity_prevented_from_trading, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reason: Only value currently allowed is: N = Adjusted to NAV

nasdaq_nsmequities_orders_ouch_v4_2_2018.reason = {}

-- Size: Reason
nasdaq_nsmequities_orders_ouch_v4_2_2018.reason.size = 1

-- Parse: Reason
nasdaq_nsmequities_orders_ouch_v4_2_2018.reason.parse = TvbRange.string

-- Display: Reason
nasdaq_nsmequities_orders_ouch_v4_2_2018.reason.labels = {
  ["N"] = "Reason: Adjusted To Nav (N)",
}

nasdaq_nsmequities_orders_ouch_v4_2_2018.reason.display = function(value)
  return nasdaq_nsmequities_orders_ouch_v4_2_2018.reason.labels[value] or "Reason: Unknown("..value..")"
end

-- Dissect: Reason
nasdaq_nsmequities_orders_ouch_v4_2_2018.reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.reason.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.reason.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Price: The reference price associated with the execution

nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price = {}

-- Size: Reference Price
nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price.size = 4

-- Parse: Reference Price
nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price.parse = TvbRange.uint

-- Display: Reference Price
nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Translate: Reference Price
nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Reference Price
nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price.parse(range)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price.translate(raw)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.reference_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Price Type: Only value currently supported is: I = Intraday Indicative Value

nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price_type = {}

-- Size: Reference Price Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price_type.size = 1

-- Parse: Reference Price Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price_type.parse = TvbRange.string

-- Display: Reference Price Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price_type.labels = {
  ["I"] = "Reference Price Type: Intraday Indicative Value (I)",
}

nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price_type.display = function(value)
  return nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price_type.labels[value] or "Reference Price Type: Unknown("..value..")"
end

-- Dissect: Reference Price Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price_type.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.reference_price_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reject Reason Code: Login Reject Codes

nasdaq_nsmequities_orders_ouch_v4_2_2018.reject_reason_code = {}

-- Size: Reject Reason Code
nasdaq_nsmequities_orders_ouch_v4_2_2018.reject_reason_code.size = 1

-- Parse: Reject Reason Code
nasdaq_nsmequities_orders_ouch_v4_2_2018.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
nasdaq_nsmequities_orders_ouch_v4_2_2018.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

nasdaq_nsmequities_orders_ouch_v4_2_2018.reject_reason_code.display = function(value)
  return nasdaq_nsmequities_orders_ouch_v4_2_2018.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
nasdaq_nsmequities_orders_ouch_v4_2_2018.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.reject_reason_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.reject_reason_code.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rejected Order Reason: The reason the order was rejected. See currently supported Rejected Order
-- Reasons below. Clients should anticipate additions to this list and thus support all capital
-- letters of the English alphabet.

nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_reason = {}

-- Size: Rejected Order Reason
nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_reason.size = 1

-- Parse: Rejected Order Reason
nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_reason.parse = TvbRange.string

-- Display: Rejected Order Reason
nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_reason.labels = {
  ["T"] = "Rejected Order Reason: Test Mode (T)",
  ["H"] = "Rejected Order Reason: Halted (H)",
  ["Z"] = "Rejected Order Reason: Shares Exceeds Configured Safety Threshold (Z)",
  ["S"] = "Rejected Order Reason: Invalid Stock (S)",
  ["D"] = "Rejected Order Reason: Invalid Display Type (D)",
  ["C"] = "Rejected Order Reason: Nasdaq Is Closed (C)",
  ["L"] = "Rejected Order Reason: Requested Firm Not Authorized For Requested Clearing Type On This Account (L)",
  ["M"] = "Rejected Order Reason: Outside Of Permitted Times (M)",
  ["R"] = "Rejected Order Reason: This Order Is Not Allowed In This Type Of Cross (R)",
  ["X"] = "Rejected Order Reason: Invalid Price (X)",
  ["N"] = "Rejected Order Reason: Invalid Minimum (N)",
  ["O"] = "Rejected Order Reason: Other (O)",
  ["W"] = "Rejected Order Reason: Invalid Midpoint (W)",
  ["o"] = "Rejected Order Reason: There Is No Reference Price (o)",
  ["q"] = "Rejected Order Reason: Midpoint Peg Orders Are Not Accepted (q)",
  ["u"] = "Rejected Order Reason: Loc Order Priced More Aggressively (u)",
  ["a"] = "Rejected Order Reason: Reject (a)",
  ["b"] = "Rejected Order Reason: Easy To Borrow Etb (b)",
  ["c"] = "Rejected Order Reason: Restricted (c)",
  ["d"] = "Rejected Order Reason: Iso (d)",
  ["e"] = "Rejected Order Reason: Odd (e)",
  ["f"] = "Rejected Order Reason: Mid Point (f)",
  ["g"] = "Rejected Order Reason: Pre Market (g)",
  ["h"] = "Rejected Order Reason: Post Market (h)",
  ["i"] = "Rejected Order Reason: Short Sale (i)",
  ["j"] = "Rejected Order Reason: On Open (j)",
  ["k"] = "Rejected Order Reason: On Close (k)",
  ["l"] = "Rejected Order Reason: Two Sided (l)",
  ["m"] = "Rejected Order Reason: Exceeded Shares Limit (m)",
  ["n"] = "Rejected Order Reason: Exceeded Dollar Value Limit (n)",
}

nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_reason.display = function(value)
  return nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_reason.labels[value] or "Rejected Order Reason: Unknown("..value..")"
end

-- Dissect: Rejected Order Reason
nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_reason.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.rejected_order_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replacement Order Token: The Replacement Order Token field as entered

nasdaq_nsmequities_orders_ouch_v4_2_2018.replacement_order_token = {}

-- Size: Replacement Order Token
nasdaq_nsmequities_orders_ouch_v4_2_2018.replacement_order_token.size = 14

-- Display: Replacement Order Token
nasdaq_nsmequities_orders_ouch_v4_2_2018.replacement_order_token.display = function(value)
  return "Replacement Order Token: "..value
end

-- Dissect: Replacement Order Token
nasdaq_nsmequities_orders_ouch_v4_2_2018.replacement_order_token.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.replacement_order_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.replacement_order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.replacement_order_token, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

nasdaq_nsmequities_orders_ouch_v4_2_2018.requested_sequence_number = {}

-- Size: Requested Sequence Number
nasdaq_nsmequities_orders_ouch_v4_2_2018.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
nasdaq_nsmequities_orders_ouch_v4_2_2018.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
nasdaq_nsmequities_orders_ouch_v4_2_2018.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

nasdaq_nsmequities_orders_ouch_v4_2_2018.requested_session = {}

-- Size: Requested Session
nasdaq_nsmequities_orders_ouch_v4_2_2018.requested_session.size = 10

-- Display: Requested Session
nasdaq_nsmequities_orders_ouch_v4_2_2018.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
nasdaq_nsmequities_orders_ouch_v4_2_2018.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.requested_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequenced Message Type: Value identifying sequenced message type

nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_message_type = {}

-- Size: Sequenced Message Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_message_type.labels = {
  ["S"] = "Sequenced Message Type: System Event Message (S)",
  ["A"] = "Sequenced Message Type: Accepted Message (A)",
  ["U"] = "Sequenced Message Type: Replaced Message (U)",
  ["C"] = "Sequenced Message Type: Canceled Message (C)",
  ["D"] = "Sequenced Message Type: Aiq Cancelled Message (D)",
  ["E"] = "Sequenced Message Type: Executed Message (E)",
  ["B"] = "Sequenced Message Type: Broken Trade Message (B)",
  ["G"] = "Sequenced Message Type: Executed With Reference Price Message (G)",
  ["F"] = "Sequenced Message Type: Trade Correction Message (F)",
  ["J"] = "Sequenced Message Type: Rejected Order Message (J)",
  ["P"] = "Sequenced Message Type: Cancel Pending Message (P)",
  ["I"] = "Sequenced Message Type: Cancel Reject Message (I)",
  ["T"] = "Sequenced Message Type: Order Priority Update Message (T)",
  ["M"] = "Sequenced Message Type: Order Modified Message (M)",
  ["N"] = "Sequenced Message Type: Sequenced Trade Now Message (N)",
}

nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_message_type.display = function(value)
  return nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_message_type.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Server Packet Type: Code identifying this packet type sent by the server

nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_type = {}

-- Size: Server Packet Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_type.size = 1

-- Parse: Server Packet Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_type.display = function(value)
  return nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_type.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Shares: Total number of shares. Must be greater than zero and less than 1,000,000

nasdaq_nsmequities_orders_ouch_v4_2_2018.shares = {}

-- Size: Shares
nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.size = 4

-- Parse: Shares
nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.parse = TvbRange.uint

-- Display: Shares
nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.display = function(value)
  return "Shares: "..value
end

-- Dissect: Shares
nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.shares, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stock: Stock Symbol

nasdaq_nsmequities_orders_ouch_v4_2_2018.stock = {}

-- Size: Stock
nasdaq_nsmequities_orders_ouch_v4_2_2018.stock.size = 8

-- Display: Stock
nasdaq_nsmequities_orders_ouch_v4_2_2018.stock.display = function(value)
  return "Stock: "..value
end

-- Dissect: Stock
nasdaq_nsmequities_orders_ouch_v4_2_2018.stock.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.stock.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.stock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.stock, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time In Force: The number of seconds that this order should live before being automatically
-- canceled. Special values for Time in Force are listed in Data Types above.

nasdaq_nsmequities_orders_ouch_v4_2_2018.time_in_force = {}

-- Size: Time In Force
nasdaq_nsmequities_orders_ouch_v4_2_2018.time_in_force.size = 4

-- Parse: Time In Force
nasdaq_nsmequities_orders_ouch_v4_2_2018.time_in_force.parse = TvbRange.uint

-- Display: Time In Force
nasdaq_nsmequities_orders_ouch_v4_2_2018.time_in_force.labels = {
  [0] = "Time In Force: Immediate Or Cancel (0)",
  [99998] = "Time In Force: Market Hours (99998)",
  [99999] = "Time In Force: System Hours (99999)",
}

nasdaq_nsmequities_orders_ouch_v4_2_2018.time_in_force.display = function(value)
  return nasdaq_nsmequities_orders_ouch_v4_2_2018.time_in_force.labels[value] or "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
nasdaq_nsmequities_orders_ouch_v4_2_2018.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.time_in_force.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.time_in_force.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.time_in_force, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp: Timestamp – reflected as the number of nanoseconds past midnight.

nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp = {}

-- Size: Timestamp
nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.size = 8

-- Parse: Timestamp
nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.timestamp, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unsequenced Message Type: Value identifying unsequenced message type

nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_message_type.labels = {
  ["O"] = "Unsequenced Message Type: Enter Order Message (O)",
  ["U"] = "Unsequenced Message Type: Replace Order Message (U)",
  ["X"] = "Unsequenced Message Type: Cancel Order Message (X)",
  ["M"] = "Unsequenced Message Type: Modify Order Message (M)",
  ["N"] = "Unsequenced Message Type: Trade Now Message (N)",
}

nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_message_type.display = function(value)
  return nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_message_type.labels[value] or "Unsequenced Message Type: Unknown("..value..")"
end

-- Dissect: Unsequenced Message Type
nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_message_type.parse(range)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Username: Session username

nasdaq_nsmequities_orders_ouch_v4_2_2018.username = {}

-- Size: Username
nasdaq_nsmequities_orders_ouch_v4_2_2018.username.size = 6

-- Display: Username
nasdaq_nsmequities_orders_ouch_v4_2_2018.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nasdaq_nsmequities_orders_ouch_v4_2_2018.username.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_orders_ouch_v4_2_2018.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NsmEquities Orders Ouch 4.2.2018
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- End Of Session: SoupBinTCP server signals end of session; client may now disconnect. Carries no
-- payload

nasdaq_nsmequities_orders_ouch_v4_2_2018.end_of_session = {}

-- Display: End Of Session
nasdaq_nsmequities_orders_ouch_v4_2_2018.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_nsmequities_orders_ouch_v4_2_2018.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Server Heartbeat: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_nsmequities_orders_ouch_v4_2_2018.server_heartbeat = {}

-- Display: Server Heartbeat
nasdaq_nsmequities_orders_ouch_v4_2_2018.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
nasdaq_nsmequities_orders_ouch_v4_2_2018.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Sequenced Trade Now Message

nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_trade_now_message = {}

-- Size: Sequenced Trade Now Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_trade_now_message.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.size

-- Display: Sequenced Trade Now Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_trade_now_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Trade Now Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_trade_now_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Unsigned Fixed Width Integer
  index, timestamp = nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: 14 Byte Ascii String
  index, order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequenced Trade Now Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_trade_now_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.sequenced_trade_now_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_trade_now_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_trade_now_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_trade_now_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Modified Message

nasdaq_nsmequities_orders_ouch_v4_2_2018.order_modified_message = {}

-- Size: Order Modified Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.order_modified_message.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.buy_sell_indicator.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.size

-- Display: Order Modified Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.order_modified_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modified Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.order_modified_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Unsigned Fixed Width Integer
  index, timestamp = nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: 14 Byte Ascii String
  index, order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: 1 Byte Ascii String Enum with 4 values
  index, buy_sell_indicator = nasdaq_nsmequities_orders_ouch_v4_2_2018.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Shares: 4 Byte Unsigned Fixed Width Integer
  index, shares = nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Modified Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.order_modified_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.order_modified_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_modified_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_modified_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.order_modified_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Priority Update Message

nasdaq_nsmequities_orders_ouch_v4_2_2018.order_priority_update_message = {}

-- Size: Order Priority Update Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.order_priority_update_message.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.price.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.display.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_reference_number.size

-- Display: Order Priority Update Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.order_priority_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Priority Update Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.order_priority_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Unsigned Fixed Width Integer
  index, timestamp = nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: 14 Byte Ascii String
  index, order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.dissect(buffer, index, packet, parent)

  -- Price: 4 Byte Unsigned Fixed Width Integer
  index, price = nasdaq_nsmequities_orders_ouch_v4_2_2018.price.dissect(buffer, index, packet, parent)

  -- Display: 1 Byte Ascii String Enum with 1 values
  index, display = nasdaq_nsmequities_orders_ouch_v4_2_2018.display.dissect(buffer, index, packet, parent)

  -- Order Reference Number: 8 Byte Unsigned Fixed Width Integer
  index, order_reference_number = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Priority Update Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.order_priority_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.order_priority_update_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_priority_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_priority_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.order_priority_update_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Reject Message

nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_reject_message = {}

-- Size: Cancel Reject Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_reject_message.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.size

-- Display: Cancel Reject Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Reject Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Unsigned Fixed Width Integer
  index, timestamp = nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: 14 Byte Ascii String
  index, order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Reject Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.cancel_reject_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Pending Message

nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_pending_message = {}

-- Size: Cancel Pending Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_pending_message.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.size

-- Display: Cancel Pending Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_pending_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Pending Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_pending_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Unsigned Fixed Width Integer
  index, timestamp = nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: 14 Byte Ascii String
  index, order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Pending Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_pending_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.cancel_pending_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_pending_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_pending_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_pending_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Rejected Order Message

nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_message = {}

-- Size: Rejected Order Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_message.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_reason.size

-- Display: Rejected Order Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rejected Order Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Unsigned Fixed Width Integer
  index, timestamp = nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: 14 Byte Ascii String
  index, order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.dissect(buffer, index, packet, parent)

  -- Rejected Order Reason: 1 Byte Ascii String Enum with 30 values
  index, rejected_order_reason = nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Rejected Order Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.rejected_order_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Correction Message

nasdaq_nsmequities_orders_ouch_v4_2_2018.trade_correction_message = {}

-- Size: Trade Correction Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.trade_correction_message.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_shares.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.execution_price.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.liquidity_flag.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.match_number.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.reason.size

-- Display: Trade Correction Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Correction Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Unsigned Fixed Width Integer
  index, timestamp = nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: 14 Byte Ascii String
  index, order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.dissect(buffer, index, packet, parent)

  -- Executed Shares: 4 Byte Unsigned Fixed Width Integer
  index, executed_shares = nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_shares.dissect(buffer, index, packet, parent)

  -- Execution Price: 4 Byte Unsigned Fixed Width Integer
  index, execution_price = nasdaq_nsmequities_orders_ouch_v4_2_2018.execution_price.dissect(buffer, index, packet, parent)

  -- Liquidity Flag: 1 Byte Ascii String Enum with 26 values
  index, liquidity_flag = nasdaq_nsmequities_orders_ouch_v4_2_2018.liquidity_flag.dissect(buffer, index, packet, parent)

  -- Match Number: 8 Byte Unsigned Fixed Width Integer
  index, match_number = nasdaq_nsmequities_orders_ouch_v4_2_2018.match_number.dissect(buffer, index, packet, parent)

  -- Reason: 1 Byte Ascii String Enum with 1 values
  index, reason = nasdaq_nsmequities_orders_ouch_v4_2_2018.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Correction Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.trade_correction_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Executed With Reference Price Message

nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_with_reference_price_message = {}

-- Size: Executed With Reference Price Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_with_reference_price_message.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_shares.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.execution_price.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.liquidity_flag.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.match_number.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price_type.size

-- Display: Executed With Reference Price Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_with_reference_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Executed With Reference Price Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_with_reference_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Unsigned Fixed Width Integer
  index, timestamp = nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: 14 Byte Ascii String
  index, order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.dissect(buffer, index, packet, parent)

  -- Executed Shares: 4 Byte Unsigned Fixed Width Integer
  index, executed_shares = nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_shares.dissect(buffer, index, packet, parent)

  -- Execution Price: 4 Byte Unsigned Fixed Width Integer
  index, execution_price = nasdaq_nsmequities_orders_ouch_v4_2_2018.execution_price.dissect(buffer, index, packet, parent)

  -- Liquidity Flag: 1 Byte Ascii String Enum with 26 values
  index, liquidity_flag = nasdaq_nsmequities_orders_ouch_v4_2_2018.liquidity_flag.dissect(buffer, index, packet, parent)

  -- Match Number: 8 Byte Unsigned Fixed Width Integer
  index, match_number = nasdaq_nsmequities_orders_ouch_v4_2_2018.match_number.dissect(buffer, index, packet, parent)

  -- Reference Price: 4 Byte Unsigned Fixed Width Integer
  index, reference_price = nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price.dissect(buffer, index, packet, parent)

  -- Reference Price Type: 1 Byte Ascii String Enum with 1 values
  index, reference_price_type = nasdaq_nsmequities_orders_ouch_v4_2_2018.reference_price_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Executed With Reference Price Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_with_reference_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.executed_with_reference_price_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_with_reference_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_with_reference_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_with_reference_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Broken Trade Message

nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_message = {}

-- Size: Broken Trade Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_message.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.match_number.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_reason.size

-- Display: Broken Trade Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broken Trade Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Unsigned Fixed Width Integer
  index, timestamp = nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: 14 Byte Ascii String
  index, order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.dissect(buffer, index, packet, parent)

  -- Match Number: 8 Byte Unsigned Fixed Width Integer
  index, match_number = nasdaq_nsmequities_orders_ouch_v4_2_2018.match_number.dissect(buffer, index, packet, parent)

  -- Broken Trade Reason: 1 Byte Ascii String Enum with 4 values
  index, broken_trade_reason = nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broken Trade Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.broken_trade_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Executed Message

nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_message = {}

-- Size: Executed Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_message.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_shares.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.execution_price.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.liquidity_flag.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.match_number.size

-- Display: Executed Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Executed Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Unsigned Fixed Width Integer
  index, timestamp = nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: 14 Byte Ascii String
  index, order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.dissect(buffer, index, packet, parent)

  -- Executed Shares: 4 Byte Unsigned Fixed Width Integer
  index, executed_shares = nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_shares.dissect(buffer, index, packet, parent)

  -- Execution Price: 4 Byte Unsigned Fixed Width Integer
  index, execution_price = nasdaq_nsmequities_orders_ouch_v4_2_2018.execution_price.dissect(buffer, index, packet, parent)

  -- Liquidity Flag: 1 Byte Ascii String Enum with 26 values
  index, liquidity_flag = nasdaq_nsmequities_orders_ouch_v4_2_2018.liquidity_flag.dissect(buffer, index, packet, parent)

  -- Match Number: 8 Byte Unsigned Fixed Width Integer
  index, match_number = nasdaq_nsmequities_orders_ouch_v4_2_2018.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Executed Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.executed_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Aiq Cancelled Message

nasdaq_nsmequities_orders_ouch_v4_2_2018.aiq_cancelled_message = {}

-- Size: Aiq Cancelled Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.aiq_cancelled_message.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.decrement_shares.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_reason.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.quantity_prevented_from_trading.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.execution_price.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.liquidity_flag.size

-- Display: Aiq Cancelled Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.aiq_cancelled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Aiq Cancelled Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.aiq_cancelled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Unsigned Fixed Width Integer
  index, timestamp = nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: 14 Byte Ascii String
  index, order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.dissect(buffer, index, packet, parent)

  -- Decrement Shares: 4 Byte Unsigned Fixed Width Integer
  index, decrement_shares = nasdaq_nsmequities_orders_ouch_v4_2_2018.decrement_shares.dissect(buffer, index, packet, parent)

  -- Cancel Order Reason: 1 Byte Ascii String Enum with 1 values
  index, cancel_order_reason = nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_reason.dissect(buffer, index, packet, parent)

  -- Quantity Prevented From Trading: 4 Byte Unsigned Fixed Width Integer
  index, quantity_prevented_from_trading = nasdaq_nsmequities_orders_ouch_v4_2_2018.quantity_prevented_from_trading.dissect(buffer, index, packet, parent)

  -- Execution Price: 4 Byte Unsigned Fixed Width Integer
  index, execution_price = nasdaq_nsmequities_orders_ouch_v4_2_2018.execution_price.dissect(buffer, index, packet, parent)

  -- Liquidity Flag: 1 Byte Ascii String Enum with 26 values
  index, liquidity_flag = nasdaq_nsmequities_orders_ouch_v4_2_2018.liquidity_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Aiq Cancelled Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.aiq_cancelled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.aiq_cancelled_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.aiq_cancelled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.aiq_cancelled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.aiq_cancelled_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Canceled Message

nasdaq_nsmequities_orders_ouch_v4_2_2018.canceled_message = {}

-- Size: Canceled Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.canceled_message.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.decrement_shares.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_reason.size

-- Display: Canceled Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.canceled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Canceled Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.canceled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Unsigned Fixed Width Integer
  index, timestamp = nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: 14 Byte Ascii String
  index, order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.dissect(buffer, index, packet, parent)

  -- Decrement Shares: 4 Byte Unsigned Fixed Width Integer
  index, decrement_shares = nasdaq_nsmequities_orders_ouch_v4_2_2018.decrement_shares.dissect(buffer, index, packet, parent)

  -- Cancel Order Reason: 1 Byte Ascii String Enum with 14 values
  index, cancel_order_reason = nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Canceled Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.canceled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.canceled_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.canceled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.canceled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.canceled_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replaced Message

nasdaq_nsmequities_orders_ouch_v4_2_2018.replaced_message = {}

-- Size: Replaced Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.replaced_message.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.replacement_order_token.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.buy_sell_indicator.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.stock.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.price.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.time_in_force.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.firm.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.display.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_reference_number.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.capacity.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.intermarket_sweep_eligibility.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.minimum_quantity.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.cross_type.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_state.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.previous_order_token.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.bbo_weight_indicator.size

-- Display: Replaced Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.replaced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replaced Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.replaced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Unsigned Fixed Width Integer
  index, timestamp = nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.dissect(buffer, index, packet, parent)

  -- Replacement Order Token: 14 Byte Ascii String
  index, replacement_order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.replacement_order_token.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: 1 Byte Ascii String Enum with 4 values
  index, buy_sell_indicator = nasdaq_nsmequities_orders_ouch_v4_2_2018.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Shares: 4 Byte Unsigned Fixed Width Integer
  index, shares = nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.dissect(buffer, index, packet, parent)

  -- Stock: 8 Byte Ascii String
  index, stock = nasdaq_nsmequities_orders_ouch_v4_2_2018.stock.dissect(buffer, index, packet, parent)

  -- Price: 4 Byte Unsigned Fixed Width Integer
  index, price = nasdaq_nsmequities_orders_ouch_v4_2_2018.price.dissect(buffer, index, packet, parent)

  -- Time In Force: 4 Byte Unsigned Fixed Width Integer Enum with 3 values
  index, time_in_force = nasdaq_nsmequities_orders_ouch_v4_2_2018.time_in_force.dissect(buffer, index, packet, parent)

  -- Firm: 4 Byte Ascii String Nullable
  index, firm = nasdaq_nsmequities_orders_ouch_v4_2_2018.firm.dissect(buffer, index, packet, parent)

  -- Display: 1 Byte Ascii String Enum with 12 values
  index, display = nasdaq_nsmequities_orders_ouch_v4_2_2018.display.dissect(buffer, index, packet, parent)

  -- Order Reference Number: 8 Byte Unsigned Fixed Width Integer
  index, order_reference_number = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_reference_number.dissect(buffer, index, packet, parent)

  -- Capacity: 1 Byte Ascii String Enum with 4 values
  index, capacity = nasdaq_nsmequities_orders_ouch_v4_2_2018.capacity.dissect(buffer, index, packet, parent)

  -- Intermarket Sweep Eligibility: 1 Byte Ascii String Enum with 3 values
  index, intermarket_sweep_eligibility = nasdaq_nsmequities_orders_ouch_v4_2_2018.intermarket_sweep_eligibility.dissect(buffer, index, packet, parent)

  -- Minimum Quantity: 4 Byte Unsigned Fixed Width Integer
  index, minimum_quantity = nasdaq_nsmequities_orders_ouch_v4_2_2018.minimum_quantity.dissect(buffer, index, packet, parent)

  -- Cross Type: 1 Byte Ascii String Enum with 7 values
  index, cross_type = nasdaq_nsmequities_orders_ouch_v4_2_2018.cross_type.dissect(buffer, index, packet, parent)

  -- Order State: 1 Byte Ascii String Enum with 2 values
  index, order_state = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_state.dissect(buffer, index, packet, parent)

  -- Previous Order Token: 14 Byte Ascii String
  index, previous_order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.previous_order_token.dissect(buffer, index, packet, parent)

  -- Bbo Weight Indicator: 1 Byte Ascii String Enum with 7 values
  index, bbo_weight_indicator = nasdaq_nsmequities_orders_ouch_v4_2_2018.bbo_weight_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replaced Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.replaced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.replaced_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.replaced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.replaced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.replaced_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Accepted Message

nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_message = {}

-- Size: Accepted Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_message.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.buy_sell_indicator.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.stock.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.price.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.time_in_force.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.firm.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.display.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_reference_number.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.capacity.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.intermarket_sweep_eligibility.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.minimum_quantity.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.cross_type.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_state.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.bbo_weight_indicator.size

-- Display: Accepted Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Accepted Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Unsigned Fixed Width Integer
  index, timestamp = nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: 14 Byte Ascii String
  index, order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: 1 Byte Ascii String Enum with 4 values
  index, buy_sell_indicator = nasdaq_nsmequities_orders_ouch_v4_2_2018.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Shares: 4 Byte Unsigned Fixed Width Integer
  index, shares = nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.dissect(buffer, index, packet, parent)

  -- Stock: 8 Byte Ascii String
  index, stock = nasdaq_nsmequities_orders_ouch_v4_2_2018.stock.dissect(buffer, index, packet, parent)

  -- Price: 4 Byte Unsigned Fixed Width Integer
  index, price = nasdaq_nsmequities_orders_ouch_v4_2_2018.price.dissect(buffer, index, packet, parent)

  -- Time In Force: 4 Byte Unsigned Fixed Width Integer Enum with 3 values
  index, time_in_force = nasdaq_nsmequities_orders_ouch_v4_2_2018.time_in_force.dissect(buffer, index, packet, parent)

  -- Firm: 4 Byte Ascii String Nullable
  index, firm = nasdaq_nsmequities_orders_ouch_v4_2_2018.firm.dissect(buffer, index, packet, parent)

  -- Display: 1 Byte Ascii String Enum with 13 values
  index, display = nasdaq_nsmequities_orders_ouch_v4_2_2018.display.dissect(buffer, index, packet, parent)

  -- Order Reference Number: 8 Byte Unsigned Fixed Width Integer
  index, order_reference_number = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_reference_number.dissect(buffer, index, packet, parent)

  -- Capacity: 1 Byte Ascii String Enum with 4 values
  index, capacity = nasdaq_nsmequities_orders_ouch_v4_2_2018.capacity.dissect(buffer, index, packet, parent)

  -- Intermarket Sweep Eligibility: 1 Byte Ascii String Enum with 3 values
  index, intermarket_sweep_eligibility = nasdaq_nsmequities_orders_ouch_v4_2_2018.intermarket_sweep_eligibility.dissect(buffer, index, packet, parent)

  -- Minimum Quantity: 4 Byte Unsigned Fixed Width Integer
  index, minimum_quantity = nasdaq_nsmequities_orders_ouch_v4_2_2018.minimum_quantity.dissect(buffer, index, packet, parent)

  -- Cross Type: 1 Byte Ascii String Enum with 7 values
  index, cross_type = nasdaq_nsmequities_orders_ouch_v4_2_2018.cross_type.dissect(buffer, index, packet, parent)

  -- Order State: 1 Byte Ascii String Enum with 2 values
  index, order_state = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_state.dissect(buffer, index, packet, parent)

  -- Bbo Weight Indicator: 1 Byte Ascii String Enum with 7 values
  index, bbo_weight_indicator = nasdaq_nsmequities_orders_ouch_v4_2_2018.bbo_weight_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Accepted Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.accepted_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- System Event Message

nasdaq_nsmequities_orders_ouch_v4_2_2018.system_event_message = {}

-- Size: System Event Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.system_event_message.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.event_code.size

-- Display: System Event Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Unsigned Fixed Width Integer
  index, timestamp = nasdaq_nsmequities_orders_ouch_v4_2_2018.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: 1 Byte Ascii String Enum with 2 values
  index, event_code = nasdaq_nsmequities_orders_ouch_v4_2_2018.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_message = {}

-- Dispatch: Sequenced Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_message.dispatch = {
  ["S"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.system_event_message.dissect,
  ["A"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_message.dissect,
  ["U"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.replaced_message.dissect,
  ["C"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.canceled_message.dissect,
  ["D"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.aiq_cancelled_message.dissect,
  ["E"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_message.dissect,
  ["B"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.broken_trade_message.dissect,
  ["G"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.executed_with_reference_price_message.dissect,
  ["F"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.trade_correction_message.dissect,
  ["J"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.rejected_order_message.dissect,
  ["P"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_pending_message.dissect,
  ["I"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_reject_message.dissect,
  ["T"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_priority_update_message.dissect,
  ["M"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_modified_message.dissect,
  ["N"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_trade_now_message.dissect,
}

-- Dissect: Sequenced Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = nasdaq_nsmequities_orders_ouch_v4_2_2018.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_sequence_number.current)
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
          local sequence = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if nasdaq_nsmequities_orders_ouch_v4_2_2018.stream_frame ~= packet.number or nasdaq_nsmequities_orders_ouch_v4_2_2018.stream_occurrence >= #memo then
          nasdaq_nsmequities_orders_ouch_v4_2_2018.stream_frame = packet.number
          nasdaq_nsmequities_orders_ouch_v4_2_2018.stream_occurrence = 0
        end
        nasdaq_nsmequities_orders_ouch_v4_2_2018.stream_occurrence = nasdaq_nsmequities_orders_ouch_v4_2_2018.stream_occurrence + 1
        local value = memo[nasdaq_nsmequities_orders_ouch_v4_2_2018.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 15 values
  index, sequenced_message_type = nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 15 branches
  index = nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.sequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-----------------------------------------------------------------------
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

nasdaq_nsmequities_orders_ouch_v4_2_2018.login_rejected_packet = {}

-- Size: Login Rejected Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.login_rejected_packet.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.reject_reason_code.size

-- Display: Login Rejected Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = nasdaq_nsmequities_orders_ouch_v4_2_2018.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.login_rejected_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

nasdaq_nsmequities_orders_ouch_v4_2_2018.login_accepted_packet = {}

-- Size: Login Accepted Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.login_accepted_packet.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_session.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_sequence_number.size

-- Display: Login Accepted Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    nasdaq_nsmequities_orders_ouch_v4_2_2018.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.login_accepted_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

nasdaq_nsmequities_orders_ouch_v4_2_2018.debug_packet = {}

-- Calculate size of: Debug Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = nasdaq_nsmequities_orders_ouch_v4_2_2018.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.debug_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Payload: Branch

nasdaq_nsmequities_orders_ouch_v4_2_2018.server_payload = {}

-- Dispatch: Server Payload
nasdaq_nsmequities_orders_ouch_v4_2_2018.server_payload.dispatch = {
  ["+"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.debug_packet.dissect,
  ["A"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.login_accepted_packet.dissect,
  ["J"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.login_rejected_packet.dissect,
  ["S"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.sequenced_data_packet.dissect,
  ["H"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.server_heartbeat.dissect,
  ["Z"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.end_of_session.dissect,
}

-- Dissect: Server Payload
nasdaq_nsmequities_orders_ouch_v4_2_2018.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = nasdaq_nsmequities_orders_ouch_v4_2_2018.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Server Packet Header: Packet header of a packet sent by the server

nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_header = {}

-- Size: Server Packet Header
nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_header.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.packet_length.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_type.size

-- Display: Server Packet Header
nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_nsmequities_orders_ouch_v4_2_2018.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.server_packet_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

nasdaq_nsmequities_orders_ouch_v4_2_2018.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = nasdaq_nsmequities_orders_ouch_v4_2_2018.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_nsmequities_orders_ouch_v4_2_2018.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_nsmequities_orders_ouch_v4_2_2018.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_header.size then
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

-----------------------------------------------------------------------
-- Server Packet: SoupBinTCP Packet sent by the server

nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet = {}

-- Verify required size of Tcp packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet_header.size
end

-- Dissect Server Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nasdaq_nsmequities_orders_ouch_v4_2_2018.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
  end
  nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  nasdaq_nsmequities_orders_ouch_v4_2_2018.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = nasdaq_nsmequities_orders_ouch_v4_2_2018.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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
-- Logout Request: SoupBinTCP client requests session logout; server completes any in-flight
-- messages then closes. Carries no payload

nasdaq_nsmequities_orders_ouch_v4_2_2018.logout_request = {}

-- Display: Logout Request
nasdaq_nsmequities_orders_ouch_v4_2_2018.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
nasdaq_nsmequities_orders_ouch_v4_2_2018.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Client Heartbeat: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_nsmequities_orders_ouch_v4_2_2018.client_heartbeat = {}

-- Display: Client Heartbeat
nasdaq_nsmequities_orders_ouch_v4_2_2018.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
nasdaq_nsmequities_orders_ouch_v4_2_2018.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Trade Now Message

nasdaq_nsmequities_orders_ouch_v4_2_2018.trade_now_message = {}

-- Size: Trade Now Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.trade_now_message.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.size

-- Display: Trade Now Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.trade_now_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Now Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.trade_now_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token: 14 Byte Ascii String
  index, order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Now Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.trade_now_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.trade_now_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.trade_now_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.trade_now_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.trade_now_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Modify Order Message

nasdaq_nsmequities_orders_ouch_v4_2_2018.modify_order_message = {}

-- Size: Modify Order Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.modify_order_message.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.buy_sell_indicator.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.size

-- Display: Modify Order Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.modify_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.modify_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token: 14 Byte Ascii String
  index, order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: 1 Byte Ascii String Enum with 4 values
  index, buy_sell_indicator = nasdaq_nsmequities_orders_ouch_v4_2_2018.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Shares: 4 Byte Unsigned Fixed Width Integer
  index, shares = nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.modify_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.modify_order_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.modify_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.modify_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.modify_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Order Message

nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_message = {}

-- Size: Cancel Order Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_message.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.size

-- Display: Cancel Order Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token: 14 Byte Ascii String
  index, order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.dissect(buffer, index, packet, parent)

  -- Shares: 4 Byte Unsigned Fixed Width Integer
  index, shares = nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Order Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.cancel_order_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replace Order Message

nasdaq_nsmequities_orders_ouch_v4_2_2018.replace_order_message = {}

-- Size: Replace Order Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.replace_order_message.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.existing_order_token.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.replacement_order_token.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.price.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.time_in_force.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.display.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.intermarket_sweep_eligibility.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.minimum_quantity.size

-- Display: Replace Order Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.replace_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replace Order Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.replace_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Existing Order Token: 14 Byte Ascii String
  index, existing_order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.existing_order_token.dissect(buffer, index, packet, parent)

  -- Replacement Order Token: 14 Byte Ascii String
  index, replacement_order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.replacement_order_token.dissect(buffer, index, packet, parent)

  -- Shares: 4 Byte Unsigned Fixed Width Integer
  index, shares = nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.dissect(buffer, index, packet, parent)

  -- Price: 4 Byte Unsigned Fixed Width Integer
  index, price = nasdaq_nsmequities_orders_ouch_v4_2_2018.price.dissect(buffer, index, packet, parent)

  -- Time In Force: 4 Byte Unsigned Fixed Width Integer Enum with 3 values
  index, time_in_force = nasdaq_nsmequities_orders_ouch_v4_2_2018.time_in_force.dissect(buffer, index, packet, parent)

  -- Display: 1 Byte Ascii String Enum with 13 values
  index, display = nasdaq_nsmequities_orders_ouch_v4_2_2018.display.dissect(buffer, index, packet, parent)

  -- Intermarket Sweep Eligibility: 1 Byte Ascii String Enum with 3 values
  index, intermarket_sweep_eligibility = nasdaq_nsmequities_orders_ouch_v4_2_2018.intermarket_sweep_eligibility.dissect(buffer, index, packet, parent)

  -- Minimum Quantity: 4 Byte Unsigned Fixed Width Integer
  index, minimum_quantity = nasdaq_nsmequities_orders_ouch_v4_2_2018.minimum_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replace Order Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.replace_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.replace_order_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.replace_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.replace_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.replace_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Enter Order Message

nasdaq_nsmequities_orders_ouch_v4_2_2018.enter_order_message = {}

-- Size: Enter Order Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.enter_order_message.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.buy_sell_indicator.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.stock.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.price.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.time_in_force.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.firm.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.display.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.capacity.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.intermarket_sweep_eligibility.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.minimum_quantity.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.cross_type.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.customer_type.size

-- Display: Enter Order Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.enter_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enter Order Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.enter_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token: 14 Byte Ascii String
  index, order_token = nasdaq_nsmequities_orders_ouch_v4_2_2018.order_token.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: 1 Byte Ascii String Enum with 4 values
  index, buy_sell_indicator = nasdaq_nsmequities_orders_ouch_v4_2_2018.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Shares: 4 Byte Unsigned Fixed Width Integer
  index, shares = nasdaq_nsmequities_orders_ouch_v4_2_2018.shares.dissect(buffer, index, packet, parent)

  -- Stock: 8 Byte Ascii String
  index, stock = nasdaq_nsmequities_orders_ouch_v4_2_2018.stock.dissect(buffer, index, packet, parent)

  -- Price: 4 Byte Unsigned Fixed Width Integer
  index, price = nasdaq_nsmequities_orders_ouch_v4_2_2018.price.dissect(buffer, index, packet, parent)

  -- Time In Force: 4 Byte Unsigned Fixed Width Integer Enum with 3 values
  index, time_in_force = nasdaq_nsmequities_orders_ouch_v4_2_2018.time_in_force.dissect(buffer, index, packet, parent)

  -- Firm: 4 Byte Ascii String Nullable
  index, firm = nasdaq_nsmequities_orders_ouch_v4_2_2018.firm.dissect(buffer, index, packet, parent)

  -- Display: 1 Byte Ascii String Enum with 13 values
  index, display = nasdaq_nsmequities_orders_ouch_v4_2_2018.display.dissect(buffer, index, packet, parent)

  -- Capacity: 1 Byte Ascii String Enum with 4 values
  index, capacity = nasdaq_nsmequities_orders_ouch_v4_2_2018.capacity.dissect(buffer, index, packet, parent)

  -- Intermarket Sweep Eligibility: 1 Byte Ascii String Enum with 3 values
  index, intermarket_sweep_eligibility = nasdaq_nsmequities_orders_ouch_v4_2_2018.intermarket_sweep_eligibility.dissect(buffer, index, packet, parent)

  -- Minimum Quantity: 4 Byte Unsigned Fixed Width Integer
  index, minimum_quantity = nasdaq_nsmequities_orders_ouch_v4_2_2018.minimum_quantity.dissect(buffer, index, packet, parent)

  -- Cross Type: 1 Byte Ascii String Enum with 7 values
  index, cross_type = nasdaq_nsmequities_orders_ouch_v4_2_2018.cross_type.dissect(buffer, index, packet, parent)

  -- Customer Type: 1 Byte Ascii String Enum with 3 values
  index, customer_type = nasdaq_nsmequities_orders_ouch_v4_2_2018.customer_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Enter Order Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.enter_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.enter_order_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.enter_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.enter_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.enter_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_message = {}

-- Dispatch: Unsequenced Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_message.dispatch = {
  ["O"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.enter_order_message.dissect,
  ["U"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.replace_order_message.dissect,
  ["X"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.cancel_order_message.dissect,
  ["M"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.modify_order_message.dissect,
  ["N"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.trade_now_message.dissect,
}

-- Dissect: Unsequenced Message
nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_message.dissect = function(buffer, offset, packet, parent, unsequenced_message_type)
  local dissect = nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_message.dispatch[unsequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String Enum with 5 values
  index, unsequenced_message_type = nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Unsequenced Message: Runtime Type with 5 branches
  index = nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_message.dissect(buffer, index, packet, parent, unsequenced_message_type)

  return index
end

-- Dissect: Unsequenced Data Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-----------------------------------------------------------------------
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

nasdaq_nsmequities_orders_ouch_v4_2_2018.login_request_packet = {}

-- Size: Login Request Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.login_request_packet.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.username.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.password.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.requested_session.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.requested_sequence_number.size

-- Display: Login Request Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = nasdaq_nsmequities_orders_ouch_v4_2_2018.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = nasdaq_nsmequities_orders_ouch_v4_2_2018.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = nasdaq_nsmequities_orders_ouch_v4_2_2018.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = nasdaq_nsmequities_orders_ouch_v4_2_2018.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.login_request_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Payload: Branch

nasdaq_nsmequities_orders_ouch_v4_2_2018.client_payload = {}

-- Dispatch: Client Payload
nasdaq_nsmequities_orders_ouch_v4_2_2018.client_payload.dispatch = {
  ["+"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.debug_packet.dissect,
  ["L"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.login_request_packet.dissect,
  ["U"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.unsequenced_data_packet.dissect,
  ["R"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.client_heartbeat.dissect,
  ["O"] = nasdaq_nsmequities_orders_ouch_v4_2_2018.logout_request.dissect,
}

-- Dissect: Client Payload
nasdaq_nsmequities_orders_ouch_v4_2_2018.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = nasdaq_nsmequities_orders_ouch_v4_2_2018.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Client Packet Header: Packet header of a packet sent by the client

nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_header = {}

-- Size: Client Packet Header
nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_header.size =
  nasdaq_nsmequities_orders_ouch_v4_2_2018.packet_length.size + 
  nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_type.size

-- Display: Client Packet Header
nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_nsmequities_orders_ouch_v4_2_2018.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.client_packet_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

nasdaq_nsmequities_orders_ouch_v4_2_2018.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = nasdaq_nsmequities_orders_ouch_v4_2_2018.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_nsmequities_orders_ouch_v4_2_2018.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = nasdaq_nsmequities_orders_ouch_v4_2_2018.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_nsmequities_orders_ouch_v4_2_2018.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_header.size then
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

-----------------------------------------------------------------------
-- Client Packet: SoupBinTCP Packet sent by the client

nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet = {}

-- Verify required size of Tcp packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet_header.size
end

-- Dissect Client Packet
nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = nasdaq_nsmequities_orders_ouch_v4_2_2018.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.init()
  nasdaq_nsmequities_orders_ouch_v4_2_2018.accepted_sequence_number.current = nil
  nasdaq_nsmequities_orders_ouch_v4_2_2018.conversation.current = nil
  nasdaq_nsmequities_orders_ouch_v4_2_2018.conversation.flows = {}
end

-- Connection roles for Nasdaq NsmEquities Orders Ouch 4.2.2018: Client is the initiator, Server is the acceptor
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
nasdaq_nsmequities_orders_ouch_v4_2_2018.role = function(packet, buffer)
  if omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.acceptor_port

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
    if buffer ~= nil and not nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet.fingerprint(buffer) and nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.prefs.swap_sides then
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
nasdaq_nsmequities_orders_ouch_v4_2_2018.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nasdaq NsmEquities Orders Ouch 4.2.2018
function omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.name

  local role = nasdaq_nsmequities_orders_ouch_v4_2_2018.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018, buffer(), omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.description, "("..buffer:len().." Bytes)")
    return nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_nsmequities_orders_ouch_v4_2_2018, buffer(), omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.description, "("..buffer:len().." Bytes)")
  return nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet.fingerprint = function(buffer)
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
nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for Nasdaq NsmEquities Orders Ouch 4.2.2018 (Tcp)
local function omi_nasdaq_nsmequities_orders_ouch_v4_2_2018_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nasdaq_nsmequities_orders_ouch_v4_2_2018.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nsmequities_orders_ouch_v4_2_2018
  omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NsmEquities Orders Ouch 4.2.2018 (Tcp)
local function omi_nasdaq_nsmequities_orders_ouch_v4_2_2018_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nasdaq_nsmequities_orders_ouch_v4_2_2018.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nsmequities_orders_ouch_v4_2_2018
  omi_nasdaq_nsmequities_orders_ouch_v4_2_2018.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NsmEquities Orders Ouch 4.2.2018 (Tcp): apply the heuristic of the sender's connection role
local function omi_nasdaq_nsmequities_orders_ouch_v4_2_2018_tcp_heuristic(buffer, packet, parent)
  local role = nasdaq_nsmequities_orders_ouch_v4_2_2018.role(packet)
  local initiator = omi_nasdaq_nsmequities_orders_ouch_v4_2_2018_tcp_initiator_heuristic
  local acceptor = omi_nasdaq_nsmequities_orders_ouch_v4_2_2018_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nasdaq_nsmequities_orders_ouch_v4_2_2018.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nasdaq_nsmequities_orders_ouch_v4_2_2018.swap(packet)

  return false
end

-- Register Heuristics for Nasdaq NsmEquities Orders Ouch 4.2.2018
omi_nasdaq_nsmequities_orders_ouch_v4_2_2018:register_heuristic("tcp", omi_nasdaq_nsmequities_orders_ouch_v4_2_2018_tcp_heuristic)

-- Register Nasdaq NsmEquities Orders Ouch 4.2.2018 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_nsmequities_orders_ouch_v4_2_2018)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 4.2.2018
--   Date: Friday, December 7, 2018
--   Specification: OUCH4.2.pdf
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
