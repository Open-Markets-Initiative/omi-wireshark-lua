-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NsmEquities Rash AsciiRash 1.0 Protocol
local omi_nasdaq_nsmequities_rash_asciirash_v1_0 = Proto("Omi.Nasdaq.NsmEquities.Rash.AsciiRash.v1.0", "Nasdaq NsmEquities Rash AsciiRash 1.0")

-- Protocol table
local nasdaq_nsmequities_rash_asciirash_v1_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NsmEquities Rash AsciiRash 1.0 Fields
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "nasdaq.nsmequities.rash.asciirash.v1.0.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.accepted_session = ProtoField.new("Accepted Session", "nasdaq.nsmequities.rash.asciirash.v1.0.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.broken_trade_reason = ProtoField.new("Broken Trade Reason", "nasdaq.nsmequities.rash.asciirash.v1.0.brokentradereason", ftypes.STRING, nil, nil, nil, "The reason the trade was broken. See Broken Trade Reasons.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.cancel_reason = ProtoField.new("Cancel Reason", "nasdaq.nsmequities.rash.asciirash.v1.0.cancelreason", ftypes.STRING, nil, nil, nil, "The reason the order was reduced or canceled. See Cancel Order Reasons.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.capacity_rule_80_a_indicator = ProtoField.new("Capacity Rule 80 A Indicator", "nasdaq.nsmequities.rash.asciirash.v1.0.capacityrule80aindicator", ftypes.STRING, nil, nil, nil, "Capacity code.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.client_packet_type = ProtoField.new("Client Packet Type", "nasdaq.nsmequities.rash.asciirash.v1.0.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.cross_type = ProtoField.new("Cross Type", "nasdaq.nsmequities.rash.asciirash.v1.0.crosstype", ftypes.STRING, nil, nil, nil, "Cross type.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.cust_terminal_id_sender_sub_id = ProtoField.new("Cust Terminal Id Sender Sub Id", "nasdaq.nsmequities.rash.asciirash.v1.0.custterminalidsendersubid", ftypes.STRING, nil, nil, nil, "Client initiated; pass-thru. Must be left-justified.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.customer_type = ProtoField.new("Customer Type", "nasdaq.nsmequities.rash.asciirash.v1.0.customertype", ftypes.STRING, nil, nil, nil, "Indicates if the order is a retail designated order (optional field).")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.debug_packet = ProtoField.new("Debug Packet", "nasdaq.nsmequities.rash.asciirash.v1.0.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.discretion_peg_difference = ProtoField.new("Discretion Peg Difference", "nasdaq.nsmequities.rash.asciirash.v1.0.discretionpegdifference", ftypes.DOUBLE, nil, nil, nil, "Amount; 6.4 (implied decimal). If peg type is set to N, specify 0.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.discretion_peg_difference_sign = ProtoField.new("Discretion Peg Difference Sign", "nasdaq.nsmequities.rash.asciirash.v1.0.discretionpegdifferencesign", ftypes.STRING, nil, nil, nil, "+ or -. If peg type is set to N, specify +.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.discretion_peg_type = ProtoField.new("Discretion Peg Type", "nasdaq.nsmequities.rash.asciirash.v1.0.discretionpegtype", ftypes.STRING, nil, nil, nil, "Discretion peg type.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.discretion_price = ProtoField.new("Discretion Price", "nasdaq.nsmequities.rash.asciirash.v1.0.discretionprice", ftypes.DOUBLE, nil, nil, nil, "Discretion Price for Discretionary Order. If set to 0, this order does not have discretion.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.display = ProtoField.new("Display", "nasdaq.nsmequities.rash.asciirash.v1.0.display", ftypes.STRING, nil, nil, nil, "Display instruction; see the Display values.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.event_code = ProtoField.new("Event Code", "nasdaq.nsmequities.rash.asciirash.v1.0.eventcode", ftypes.STRING, nil, nil, nil, "See System Event Codes.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.firm_client_id = ProtoField.new("Firm Client Id", "nasdaq.nsmequities.rash.asciirash.v1.0.firmclientid", ftypes.STRING, nil, nil, nil, "MPID.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.inter_market_sweep_eligibility = ProtoField.new("Inter Market Sweep Eligibility", "nasdaq.nsmequities.rash.asciirash.v1.0.intermarketsweepeligibility", ftypes.STRING, nil, nil, nil, "Inter-market sweep eligibility.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.liquidity = ProtoField.new("Liquidity", "nasdaq.nsmequities.rash.asciirash.v1.0.liquidity", ftypes.STRING, nil, nil, nil, "See Liquidity Flags.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "nasdaq.nsmequities.rash.asciirash.v1.0.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupTcp server sends a Login Accepted Packet in response to receiving a valid Login Request from the client.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "nasdaq.nsmequities.rash.asciirash.v1.0.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupTcp server sends this packet in response to an invalid Login Request Packet from the client.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.login_request_packet = ProtoField.new("Login Request Packet", "nasdaq.nsmequities.rash.asciirash.v1.0.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupTcp client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.match_number = ProtoField.new("Match Number", "nasdaq.nsmequities.rash.asciirash.v1.0.matchnumber", ftypes.UINT32, nil, nil, nil, "Assigned to each match executed. Each match consists of one buy and one sell; the matching buy and sell executions share the same match number.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.max_floor = ProtoField.new("Max Floor", "nasdaq.nsmequities.rash.asciirash.v1.0.maxfloor", ftypes.UINT24, nil, nil, nil, "Shares to display. If zero this field will default to the order quantity. Use the display field to specify a hidden order.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.min_qty = ProtoField.new("Min Qty", "nasdaq.nsmequities.rash.asciirash.v1.0.minqty", ftypes.UINT24, nil, nil, nil, "Minimum fill amount allowed.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.order_reference_number = ProtoField.new("Order Reference Number", "nasdaq.nsmequities.rash.asciirash.v1.0.orderreferencenumber", ftypes.UINT32, nil, nil, nil, "The day-unique Order Reference Number assigned by the system to this order.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.order_token = ProtoField.new("Order Token", "nasdaq.nsmequities.rash.asciirash.v1.0.ordertoken", ftypes.STRING, nil, nil, nil, "The order Token field as entered.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.order_token_client_order_id = ProtoField.new("Order Token Client Order Id", "nasdaq.nsmequities.rash.asciirash.v1.0.ordertokenclientorderid", ftypes.STRING, nil, nil, nil, "Token must be day unique for each RASH port account.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.password = ProtoField.new("Password", "nasdaq.nsmequities.rash.asciirash.v1.0.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.peg_difference = ProtoField.new("Peg Difference", "nasdaq.nsmequities.rash.asciirash.v1.0.pegdifference", ftypes.DOUBLE, nil, nil, nil, "Amount; 6.4 (implied decimal). If peg type is set to N, specify 0.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.peg_difference_sign = ProtoField.new("Peg Difference Sign", "nasdaq.nsmequities.rash.asciirash.v1.0.pegdifferencesign", ftypes.STRING, nil, nil, nil, "+ or -. If peg type is set to N, specify +.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.peg_type = ProtoField.new("Peg Type", "nasdaq.nsmequities.rash.asciirash.v1.0.pegtype", ftypes.STRING, nil, nil, nil, "Peg type.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.price = ProtoField.new("Price", "nasdaq.nsmequities.rash.asciirash.v1.0.price", ftypes.DOUBLE, nil, nil, nil, "Price, 6 whole and 4 implied decimal digits.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.random_reserve = ProtoField.new("Random Reserve", "nasdaq.nsmequities.rash.asciirash.v1.0.randomreserve", ftypes.UINT24, nil, nil, nil, "Shares to do random reserve with.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.reactive_trade_now = ProtoField.new("Reactive Trade Now", "nasdaq.nsmequities.rash.asciirash.v1.0.reactivetradenow", ftypes.STRING, nil, nil, nil, "Indicates if the order is a reactive trade now order (optional field).")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.reference_price = ProtoField.new("Reference Price", "nasdaq.nsmequities.rash.asciirash.v1.0.referenceprice", ftypes.DOUBLE, nil, nil, nil, "The reference price associated with the execution.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.reference_price_type = ProtoField.new("Reference Price Type", "nasdaq.nsmequities.rash.asciirash.v1.0.referencepricetype", ftypes.STRING, nil, nil, nil, "Reference price type.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.reject_reason = ProtoField.new("Reject Reason", "nasdaq.nsmequities.rash.asciirash.v1.0.rejectreason", ftypes.STRING, nil, nil, nil, "See Rejected Order Reasons.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "nasdaq.nsmequities.rash.asciirash.v1.0.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "nasdaq.nsmequities.rash.asciirash.v1.0.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.requested_session = ProtoField.new("Requested Session", "nasdaq.nsmequities.rash.asciirash.v1.0.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.route_dest_exec_broker = ProtoField.new("Route Dest Exec Broker", "nasdaq.nsmequities.rash.asciirash.v1.0.routedestexecbroker", ftypes.STRING, nil, nil, nil, "Target ID: a routing strategy or a directed order destination code.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "nasdaq.nsmequities.rash.asciirash.v1.0.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "nasdaq.nsmequities.rash.asciirash.v1.0.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Code identifying the RASH outbound message type")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.server_packet_type = ProtoField.new("Server Packet Type", "nasdaq.nsmequities.rash.asciirash.v1.0.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.shares = ProtoField.new("Shares", "nasdaq.nsmequities.rash.asciirash.v1.0.shares", ftypes.UINT24, nil, nil, nil, "Specify zero to cancel the order; otherwise the new intended order size.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.shares_order_qty = ProtoField.new("Shares Order Qty", "nasdaq.nsmequities.rash.asciirash.v1.0.sharesorderqty", ftypes.UINT24, nil, nil, nil, "Total number of shares entered. Must be greater than zero.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.side = ProtoField.new("Side", "nasdaq.nsmequities.rash.asciirash.v1.0.side", ftypes.STRING, nil, nil, nil, "B/S/T/E: Buy, Sell, Short, Short Exempt. For sell short and sell short exempt, the subscriber affirms the ability to borrow securities in good deliverable form for delivery within three business days.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.soup_lf = ProtoField.new("Soup Lf", "nasdaq.nsmequities.rash.asciirash.v1.0.souplf", ftypes.UINT8, nil, nil, nil, "Terminating line feed character")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.stock_symbol = ProtoField.new("Stock Symbol", "nasdaq.nsmequities.rash.asciirash.v1.0.stocksymbol", ftypes.STRING, nil, nil, nil, "Stock symbol.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.text = ProtoField.new("Text", "nasdaq.nsmequities.rash.asciirash.v1.0.text", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.time_in_force = ProtoField.new("Time In Force", "nasdaq.nsmequities.rash.asciirash.v1.0.timeinforce", ftypes.UINT24, nil, nil, nil, "The number of seconds that this order should live before being automatically canceled; special values (0 = Immediate or Cancel, 99998 = Market Day, 99999 = system day and the others the document lists) are listed in section 2.1.1.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.nsmequities.rash.asciirash.v1.0.timestamp", ftypes.UINT32, nil, nil, nil, "Milliseconds past midnight Eastern, 8 ascii digits right justified and zero filled")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.trade_correction_reason = ProtoField.new("Trade Correction Reason", "nasdaq.nsmequities.rash.asciirash.v1.0.tradecorrectionreason", ftypes.STRING, nil, nil, nil, "Trade correction reason.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "nasdaq.nsmequities.rash.asciirash.v1.0.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server. These messages are not sequenced and may be lost in the event of a socket failure.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "nasdaq.nsmequities.rash.asciirash.v1.0.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Code identifying the RASH inbound message type")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.username = ProtoField.new("Username", "nasdaq.nsmequities.rash.asciirash.v1.0.username", ftypes.STRING, nil, nil, nil, "Session username")

-- Nasdaq NsmEquities Rash AsciiRash 1.0 Framing
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.client_frame = ProtoField.new("Client Frame", "nasdaq.nsmequities.rash.asciirash.v1.0.clientframe", ftypes.STRING, nil, nil, nil, "One SoupTcp packet sent by the client, closed by a line feed")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.client_packet = ProtoField.new("Client Packet", "nasdaq.nsmequities.rash.asciirash.v1.0.clientpacket", ftypes.STRING, nil, nil, nil, "SoupTcp Packet")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.client_packet_header = ProtoField.new("Client Packet Header", "nasdaq.nsmequities.rash.asciirash.v1.0.clientpacketheader", ftypes.STRING, nil, nil, nil, "SoupTcp Packet Header sent by the client")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.sequenced_message_header = ProtoField.new("Sequenced Message Header", "nasdaq.nsmequities.rash.asciirash.v1.0.sequencedmessageheader", ftypes.STRING, nil, nil, nil, "Time Stamp and type carried ahead of every RASH outbound sequenced message")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.server_frame = ProtoField.new("Server Frame", "nasdaq.nsmequities.rash.asciirash.v1.0.serverframe", ftypes.STRING, nil, nil, nil, "One SoupTcp packet sent by the server, closed by a line feed")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.server_packet = ProtoField.new("Server Packet", "nasdaq.nsmequities.rash.asciirash.v1.0.serverpacket", ftypes.STRING, nil, nil, nil, "SoupTcp Packet")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.server_packet_header = ProtoField.new("Server Packet Header", "nasdaq.nsmequities.rash.asciirash.v1.0.serverpacketheader", ftypes.STRING, nil, nil, nil, "SoupTcp Packet Header sent by the server")

-- Nasdaq NsmEquities Rash 1.0 Application Messages
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.accepted_order_message = ProtoField.new("Accepted Order Message", "nasdaq.nsmequities.rash.asciirash.v1.0.acceptedordermessage", ftypes.STRING, nil, nil, nil, "An Accepted Order Message acknowledges the receipt of a valid Enter Order Message. The data fields from the Enter Order Message are echoed back; the accepted values may differ from the entered values for some fields.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.accepted_order_message_with_cross_functionality = ProtoField.new("Accepted Order Message With Cross Functionality", "nasdaq.nsmequities.rash.asciirash.v1.0.acceptedordermessagewithcrossfunctionality", ftypes.STRING, nil, nil, nil, "Similar to the regular Accepted Order Message, with the additional information provided upon order entry using the Enter Order Message with Cross Functionality.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.broken_trade_message = ProtoField.new("Broken Trade Message", "nasdaq.nsmequities.rash.asciirash.v1.0.brokentrademessage", ftypes.STRING, nil, nil, nil, "A Broken Trade Message informs you that an execution has been broken. The trade is no longer good and will not clear.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.cancel_order_message = ProtoField.new("Cancel Order Message", "nasdaq.nsmequities.rash.asciirash.v1.0.cancelordermessage", ftypes.STRING, nil, nil, nil, "Requests that an order be canceled. A Shares field of zero cancels the entire balance of the order; otherwise Shares is the new intended order size.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.canceled_order_message = ProtoField.new("Canceled Order Message", "nasdaq.nsmequities.rash.asciirash.v1.0.canceledordermessage", ftypes.STRING, nil, nil, nil, "A Canceled Order Message informs you that an order has been reduced or canceled. Canceled shares reflect the number of shares that are out.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.enter_order_message = ProtoField.new("Enter Order Message", "nasdaq.nsmequities.rash.asciirash.v1.0.enterordermessage", ftypes.STRING, nil, nil, nil, "The Enter Order Message lets you enter a new order. Each new order must have a Token that is unique to the day and that logical RASH Port account. If you send a valid order, you should receive an Accepted Order Message.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.enter_order_message_with_cross_functionality = ProtoField.new("Enter Order Message With Cross Functionality", "nasdaq.nsmequities.rash.asciirash.v1.0.enterordermessagewithcrossfunctionality", ftypes.STRING, nil, nil, nil, "Enters orders in much the same way as the Enter Order Message, with a few additional fields. Notably, the Cross Type Flag allows you to specify that an order begins participation in a cross.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.executed_order_message = ProtoField.new("Executed Order Message", "nasdaq.nsmequities.rash.asciirash.v1.0.executedordermessage", ftypes.STRING, nil, nil, nil, "An Executed Order Message informs you that all or part of an order has been executed.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.executed_with_reference_price_message = ProtoField.new("Executed With Reference Price Message", "nasdaq.nsmequities.rash.asciirash.v1.0.executedwithreferencepricemessage", ftypes.STRING, nil, nil, nil, "Informs you that all or part of an order has been executed, with the reference price associated with the execution.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.rejected_order_message = ProtoField.new("Rejected Order Message", "nasdaq.nsmequities.rash.asciirash.v1.0.rejectedordermessage", ftypes.STRING, nil, nil, nil, "A Rejected Order Message may be sent in response to an Enter Order Message if the order cannot be accepted at this time. The Token of a rejected order cannot be re-used.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.nsmequities.rash.asciirash.v1.0.systemeventmessage", ftypes.STRING, nil, nil, nil, "System Event Messages signal events that affect the entire system.")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.trade_correction_message = ProtoField.new("Trade Correction Message", "nasdaq.nsmequities.rash.asciirash.v1.0.tradecorrectionmessage", ftypes.STRING, nil, nil, nil, "A Trade Correction Message informs you that there has been a change to an execution.")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.not_a_number = ProtoExpert.new("nasdaq.nsmequities.rash.asciirash.v1.0.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.undecoded = ProtoExpert.new("nasdaq.nsmequities.rash.asciirash.v1.0.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.trailing_bytes = ProtoExpert.new("nasdaq.nsmequities.rash.asciirash.v1.0.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Nasdaq NsmEquities Rash AsciiRash 1.0 Formatting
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
nasdaq_nsmequities_rash_asciirash_v1_0.timestamp_format = 3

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

-- Nasdaq NsmEquities Rash AsciiRash 1.0 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true

-- Register Nasdaq NsmEquities Rash AsciiRash 1.0 Show Options
omi_nasdaq_nsmequities_rash_asciirash_v1_0.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nasdaq_nsmequities_rash_asciirash_v1_0.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_nsmequities_rash_asciirash_v1_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")

omi_nasdaq_nsmequities_rash_asciirash_v1_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_nsmequities_rash_asciirash_v1_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_nsmequities_rash_asciirash_v1_0.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_nsmequities_rash_asciirash_v1_0.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_nsmequities_rash_asciirash_v1_0.prefs.show_headers then
    show.headers = omi_nasdaq_nsmequities_rash_asciirash_v1_0.prefs.show_headers
  end
  if show.structs ~= omi_nasdaq_nsmequities_rash_asciirash_v1_0.prefs.show_structs then
    show.structs = omi_nasdaq_nsmequities_rash_asciirash_v1_0.prefs.show_structs
  end
  if nasdaq_nsmequities_rash_asciirash_v1_0.timestamp_format ~= omi_nasdaq_nsmequities_rash_asciirash_v1_0.prefs.timestamp_format then
    nasdaq_nsmequities_rash_asciirash_v1_0.timestamp_format = omi_nasdaq_nsmequities_rash_asciirash_v1_0.prefs.timestamp_format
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
-- Nasdaq NsmEquities Rash AsciiRash 1.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

nasdaq_nsmequities_rash_asciirash_v1_0.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
nasdaq_nsmequities_rash_asciirash_v1_0.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
nasdaq_nsmequities_rash_asciirash_v1_0.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
nasdaq_nsmequities_rash_asciirash_v1_0.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_rash_asciirash_v1_0.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

nasdaq_nsmequities_rash_asciirash_v1_0.accepted_session = {}

-- Size: Accepted Session
nasdaq_nsmequities_rash_asciirash_v1_0.accepted_session.size = 10

-- Display: Accepted Session
nasdaq_nsmequities_rash_asciirash_v1_0.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
nasdaq_nsmequities_rash_asciirash_v1_0.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Broken Trade Reason: The reason the trade was broken. See Broken Trade Reasons.

nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_reason = {}

-- Size: Broken Trade Reason
nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_reason.size = 1

-- Parse: Broken Trade Reason
nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_reason.parse = TvbRange.string

-- Display: Broken Trade Reason
nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_reason.labels = {
  ["E"] = "Broken Trade Reason: Erroneous (E)",
  ["C"] = "Broken Trade Reason: Consent (C)",
  ["S"] = "Broken Trade Reason: Supervisory (S)",
  ["X"] = "Broken Trade Reason: External (X)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_reason.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_reason.labels[value] or "Broken Trade Reason: Unknown("..value..")"
end

-- Dissect: Broken Trade Reason
nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_reason.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.broken_trade_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Reason: The reason the order was reduced or canceled. See Cancel Order Reasons.

nasdaq_nsmequities_rash_asciirash_v1_0.cancel_reason = {}

-- Size: Cancel Reason
nasdaq_nsmequities_rash_asciirash_v1_0.cancel_reason.size = 1

-- Parse: Cancel Reason
nasdaq_nsmequities_rash_asciirash_v1_0.cancel_reason.parse = TvbRange.string

-- Display: Cancel Reason
nasdaq_nsmequities_rash_asciirash_v1_0.cancel_reason.labels = {
  ["U"] = "Cancel Reason: User Requested Cancel (U)",
  ["I"] = "Cancel Reason: Immediate Or Cancel (I)",
  ["T"] = "Cancel Reason: Timeout (T)",
  ["S"] = "Cancel Reason: Supervisory (S)",
  ["D"] = "Cancel Reason: Regulatory Restriction (D)",
  ["Q"] = "Cancel Reason: Self Match Prevention (Q)",
  ["Z"] = "Cancel Reason: System Cancel (Z)",
  ["K"] = "Cancel Reason: Market Collars (K)",
  ["C"] = "Cancel Reason: Cross Cancel (C)",
  ["q"] = "Cancel Reason: Insufficient Quantity (q)",
  ["H"] = "Cancel Reason: Halted (H)",
  ["X"] = "Cancel Reason: Open Protection (X)",
  ["E"] = "Cancel Reason: Closed (E)",
  ["J"] = "Cancel Reason: Rejected By Away Destination (J)",
  ["A"] = "Cancel Reason: Administrative Cancel (A)",
  ["F"] = "Cancel Reason: Post Only Cancel Nms (F)",
  ["G"] = "Cancel Reason: Post Only Cancel Contra Displayed Order (G)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.cancel_reason.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.cancel_reason.labels[value] or "Cancel Reason: Unknown("..value..")"
end

-- Dissect: Cancel Reason
nasdaq_nsmequities_rash_asciirash_v1_0.cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.cancel_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.cancel_reason.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.cancel_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.cancel_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Capacity Rule 80 A Indicator: Capacity code.

nasdaq_nsmequities_rash_asciirash_v1_0.capacity_rule_80_a_indicator = {}

-- Size: Capacity Rule 80 A Indicator
nasdaq_nsmequities_rash_asciirash_v1_0.capacity_rule_80_a_indicator.size = 1

-- Parse: Capacity Rule 80 A Indicator
nasdaq_nsmequities_rash_asciirash_v1_0.capacity_rule_80_a_indicator.parse = TvbRange.string

-- Display: Capacity Rule 80 A Indicator
nasdaq_nsmequities_rash_asciirash_v1_0.capacity_rule_80_a_indicator.display = function(value)
  return "Capacity Rule 80 A Indicator: "..value
end

-- Dissect: Capacity Rule 80 A Indicator
nasdaq_nsmequities_rash_asciirash_v1_0.capacity_rule_80_a_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.capacity_rule_80_a_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.capacity_rule_80_a_indicator.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.capacity_rule_80_a_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.capacity_rule_80_a_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type

nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_type = {}

-- Size: Client Packet Type
nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_type.size = 1

-- Parse: Client Packet Type
nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_type.labels = {
  ["+"] = "Client Packet Type: Debug Packet (+)",
  ["L"] = "Client Packet Type: Login Request Packet (L)",
  ["U"] = "Client Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Client Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Client Packet Type: Logout Request Packet (O)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_type.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_type.labels[value] or "Client Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_type.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Type: Cross type.

nasdaq_nsmequities_rash_asciirash_v1_0.cross_type = {}

-- Size: Cross Type
nasdaq_nsmequities_rash_asciirash_v1_0.cross_type.size = 1

-- Parse: Cross Type
nasdaq_nsmequities_rash_asciirash_v1_0.cross_type.parse = TvbRange.string

-- Display: Cross Type
nasdaq_nsmequities_rash_asciirash_v1_0.cross_type.labels = {
  ["O"] = "Cross Type: Opening Cross (O)",
  ["C"] = "Cross Type: Closing Cross (C)",
  ["N"] = "Cross Type: Immediately Live (N)",
  ["R"] = "Cross Type: Retail Cross (R)",
  ["E"] = "Cross Type: Extended Life (E)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.cross_type.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.cross_type.labels[value] or "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
nasdaq_nsmequities_rash_asciirash_v1_0.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.cross_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.cross_type.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.cross_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cust Terminal Id Sender Sub Id: Client initiated; pass-thru. Must be left-justified.

nasdaq_nsmequities_rash_asciirash_v1_0.cust_terminal_id_sender_sub_id = {}

-- Size: Cust Terminal Id Sender Sub Id
nasdaq_nsmequities_rash_asciirash_v1_0.cust_terminal_id_sender_sub_id.size = 32

-- Display: Cust Terminal Id Sender Sub Id
nasdaq_nsmequities_rash_asciirash_v1_0.cust_terminal_id_sender_sub_id.display = function(value)
  return "Cust Terminal Id Sender Sub Id: "..value
end

-- Dissect: Cust Terminal Id Sender Sub Id
nasdaq_nsmequities_rash_asciirash_v1_0.cust_terminal_id_sender_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.cust_terminal_id_sender_sub_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.cust_terminal_id_sender_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.cust_terminal_id_sender_sub_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Type: Indicates if the order is a retail designated order (optional field).

nasdaq_nsmequities_rash_asciirash_v1_0.customer_type = {}

-- Size: Customer Type
nasdaq_nsmequities_rash_asciirash_v1_0.customer_type.size = 1

-- Parse: Customer Type
nasdaq_nsmequities_rash_asciirash_v1_0.customer_type.parse = TvbRange.string

-- Display: Customer Type
nasdaq_nsmequities_rash_asciirash_v1_0.customer_type.labels = {
  ["R"] = "Customer Type: Retail Designated Order (R)",
  ["N"] = "Customer Type: Not A Retail Designated Order (N)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.customer_type.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.customer_type.labels[value] or "Customer Type: Unknown("..value..")"
end

-- Dissect: Customer Type
nasdaq_nsmequities_rash_asciirash_v1_0.customer_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.customer_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.customer_type.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.customer_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.customer_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Discretion Peg Difference: Amount; 6.4 (implied decimal). If peg type is set to N, specify 0.

nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference = {}

-- Size: Discretion Peg Difference
nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference.size = 10

-- Display: Discretion Peg Difference
nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference.size):string(), 4)

  if text == nil then
    return "Discretion Peg Difference: "..tostring(value)
  end

  return "Discretion Peg Difference: "..text
end

-- Dissect: Discretion Peg Difference
nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.discretion_peg_difference, range, value, "Discretion Peg Difference: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.discretion_peg_difference, range, value, "Discretion Peg Difference: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.not_a_number, "Discretion Peg Difference is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.discretion_peg_difference, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Discretion Peg Difference Sign: + or -. If peg type is set to N, specify +.

nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference_sign = {}

-- Size: Discretion Peg Difference Sign
nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference_sign.size = 1

-- Parse: Discretion Peg Difference Sign
nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference_sign.parse = TvbRange.string

-- Display: Discretion Peg Difference Sign
nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference_sign.labels = {
  ["+"] = "Discretion Peg Difference Sign: Plus (+)",
  ["-"] = "Discretion Peg Difference Sign: Minus (-)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference_sign.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference_sign.labels[value] or "Discretion Peg Difference Sign: Unknown("..value..")"
end

-- Dissect: Discretion Peg Difference Sign
nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference_sign.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference_sign.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference_sign.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference_sign.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.discretion_peg_difference_sign, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Discretion Peg Type: Discretion peg type.

nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_type = {}

-- Size: Discretion Peg Type
nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_type.size = 1

-- Parse: Discretion Peg Type
nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_type.parse = TvbRange.string

-- Display: Discretion Peg Type
nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_type.labels = {
  ["M"] = "Discretion Peg Type: Midpoint (M)",
  ["N"] = "Discretion Peg Type: No Peg (N)",
  ["P"] = "Discretion Peg Type: Market (P)",
  ["R"] = "Discretion Peg Type: Primary (R)",
  ["I"] = "Discretion Peg Type: Inav Peg (I)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_type.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_type.labels[value] or "Discretion Peg Type: Unknown("..value..")"
end

-- Dissect: Discretion Peg Type
nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_type.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.discretion_peg_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Discretion Price: Discretion Price for Discretionary Order. If set to 0, this order does not have
-- discretion.

nasdaq_nsmequities_rash_asciirash_v1_0.discretion_price = {}

-- Size: Discretion Price
nasdaq_nsmequities_rash_asciirash_v1_0.discretion_price.size = 10

-- Display: Discretion Price
nasdaq_nsmequities_rash_asciirash_v1_0.discretion_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_rash_asciirash_v1_0.discretion_price.size):string(), 4)

  if text == nil then
    return "Discretion Price: "..tostring(value)
  end

  return "Discretion Price: "..text
end

-- Dissect: Discretion Price
nasdaq_nsmequities_rash_asciirash_v1_0.discretion_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.discretion_price, range, value, "Discretion Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.discretion_price, range, value, "Discretion Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.not_a_number, "Discretion Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.discretion_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display: Display instruction; see the Display values.

nasdaq_nsmequities_rash_asciirash_v1_0.display = {}

-- Size: Display
nasdaq_nsmequities_rash_asciirash_v1_0.display.size = 1

-- Parse: Display
nasdaq_nsmequities_rash_asciirash_v1_0.display.parse = TvbRange.string

-- Display: Display
nasdaq_nsmequities_rash_asciirash_v1_0.display.labels = {
  ["Y"] = "Display: Anonymous Price To Comply (Y)",
  ["N"] = "Display: Non Displayed (N)",
  ["A"] = "Display: Attributable Price To Display (A)",
  ["I"] = "Display: Imbalance Only (I)",
  ["P"] = "Display: Post Only (P)",
  ["W"] = "Display: Mid Point Peg Post Only (W)",
  ["L"] = "Display: Post Only And Attributable Price To Display (L)",
  ["O"] = "Display: Retail Order Type 1 (O)",
  ["T"] = "Display: Retail Order Type 2 (T)",
  ["Q"] = "Display: Retail Price Improvement Order (Q)",
  ["M"] = "Display: Mid Point Peg (M)",
  ["m"] = "Display: Mid Point Peg And Mid Point Trade Now (m)",
  ["n"] = "Display: Non Display And Mid Point Trade Now (n)",
  ["B"] = "Display: M Elo And Continuous Book Midpoint (B)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.display.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.display.labels[value] or "Display: Unknown("..value..")"
end

-- Dissect: Display
nasdaq_nsmequities_rash_asciirash_v1_0.display.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.display.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.display.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.display.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.display, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: See System Event Codes.

nasdaq_nsmequities_rash_asciirash_v1_0.event_code = {}

-- Size: Event Code
nasdaq_nsmequities_rash_asciirash_v1_0.event_code.size = 1

-- Parse: Event Code
nasdaq_nsmequities_rash_asciirash_v1_0.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_nsmequities_rash_asciirash_v1_0.event_code.labels = {
  ["S"] = "Event Code: Start Of Day (S)",
  ["E"] = "Event Code: End Of Day (E)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.event_code.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_nsmequities_rash_asciirash_v1_0.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.event_code.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Firm Client Id: MPID.

nasdaq_nsmequities_rash_asciirash_v1_0.firm_client_id = {}

-- Size: Firm Client Id
nasdaq_nsmequities_rash_asciirash_v1_0.firm_client_id.size = 4

-- Display: Firm Client Id
nasdaq_nsmequities_rash_asciirash_v1_0.firm_client_id.display = function(value)
  return "Firm Client Id: "..value
end

-- Dissect: Firm Client Id
nasdaq_nsmequities_rash_asciirash_v1_0.firm_client_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.firm_client_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.firm_client_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.firm_client_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inter Market Sweep Eligibility: Inter-market sweep eligibility.

nasdaq_nsmequities_rash_asciirash_v1_0.inter_market_sweep_eligibility = {}

-- Size: Inter Market Sweep Eligibility
nasdaq_nsmequities_rash_asciirash_v1_0.inter_market_sweep_eligibility.size = 1

-- Parse: Inter Market Sweep Eligibility
nasdaq_nsmequities_rash_asciirash_v1_0.inter_market_sweep_eligibility.parse = TvbRange.string

-- Display: Inter Market Sweep Eligibility
nasdaq_nsmequities_rash_asciirash_v1_0.inter_market_sweep_eligibility.labels = {
  ["Y"] = "Inter Market Sweep Eligibility: Eligible (Y)",
  ["N"] = "Inter Market Sweep Eligibility: Not Eligible (N)",
  ["y"] = "Inter Market Sweep Eligibility: Trade At Intermarket Sweep Order (y)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.inter_market_sweep_eligibility.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.inter_market_sweep_eligibility.labels[value] or "Inter Market Sweep Eligibility: Unknown("..value..")"
end

-- Dissect: Inter Market Sweep Eligibility
nasdaq_nsmequities_rash_asciirash_v1_0.inter_market_sweep_eligibility.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.inter_market_sweep_eligibility.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.inter_market_sweep_eligibility.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.inter_market_sweep_eligibility.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.inter_market_sweep_eligibility, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity: See Liquidity Flags.

nasdaq_nsmequities_rash_asciirash_v1_0.liquidity = {}

-- Size: Liquidity
nasdaq_nsmequities_rash_asciirash_v1_0.liquidity.size = 1

-- Parse: Liquidity
nasdaq_nsmequities_rash_asciirash_v1_0.liquidity.parse = TvbRange.string

-- Display: Liquidity
nasdaq_nsmequities_rash_asciirash_v1_0.liquidity.labels = {
  ["A"] = "Liquidity: Added (A)",
  ["R"] = "Liquidity: Removed (R)",
  ["J"] = "Liquidity: Non Displayed Adding Liquidity (J)",
  ["X"] = "Liquidity: Routed (X)",
  ["D"] = "Liquidity: Dot (D)",
  ["F"] = "Liquidity: Opening Trade (F)",
  ["G"] = "Liquidity: On Close Order (G)",
  ["O"] = "Liquidity: Opening Cross (O)",
  ["M"] = "Liquidity: Opening Cross Imbalance Only (M)",
  ["C"] = "Liquidity: Closing Cross (C)",
  ["L"] = "Liquidity: Closing Cross Imbalance Only (L)",
  ["H"] = "Liquidity: Halt Ipo Cross (H)",
  ["K"] = "Liquidity: Halt Cross (K)",
  ["Y"] = "Liquidity: Re Routed By Nyse (Y)",
  ["S"] = "Liquidity: Odd Lot Execution (S)",
  ["U"] = "Liquidity: Added Liquidity (U)",
  ["B"] = "Liquidity: Routed To Bx (B)",
  ["E"] = "Liquidity: Nyse Other (E)",
  ["P"] = "Liquidity: Routed To Psx (P)",
  ["T"] = "Liquidity: Executed In Open Close Or Re Open On Arca (T)",
  ["N"] = "Liquidity: Passive Midpoint Execution (N)",
  ["W"] = "Liquidity: Added Post Only (W)",
  ["m"] = "Liquidity: Removed Liquidity At A Midpoint (m)",
  ["k"] = "Liquidity: Added Liquidity Via A Midpoint Order (k)",
  ["0"] = "Liquidity: Supplemental Order Execution (0)",
  ["7"] = "Liquidity: Displayed Liquidity Adding Order Improves The Nbbo (7)",
  ["8"] = "Liquidity: Displayed Liquidity Adding Order Sets The Qbbo While Joining The Nbbo (8)",
  ["d"] = "Liquidity: Retail Designated Execution That Removed Liquidity (d)",
  ["e"] = "Liquidity: Retail Designated Execution That Added Displayed Liquidity (e)",
  ["f"] = "Liquidity: Retail Designated Execution That Added Non Displayed Liquidity (f)",
  ["j"] = "Liquidity: Rpi Order Provides Liquidity (j)",
  ["r"] = "Liquidity: Retail Order Removes Rpi Liquidity (r)",
  ["t"] = "Liquidity: Retail Order Removes Price Improving Non Displayed Liquidity Other Than Rpi Liquidity (t)",
  ["4"] = "Liquidity: Added Displayed Liquidity In A Group A Symbol (4)",
  ["5"] = "Liquidity: Added Non Displayed Liquidity In A Group A Symbol (5)",
  ["6"] = "Liquidity: Removed Liquidity In A Group A Symbol (6)",
  ["g"] = "Liquidity: Added Non Displayed Mid Point Liquidity In A Group A Symbol (g)",
  ["n"] = "Liquidity: Midpoint Extended Life Order Execution (n)",
  ["v"] = "Liquidity: Midp Order Executed On Away Nms Protected Market Center (v)",
  ["w"] = "Liquidity: Midp Order Executed On Off Exchange Venue (w)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.liquidity.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.liquidity.labels[value] or "Liquidity: Unknown("..value..")"
end

-- Dissect: Liquidity
nasdaq_nsmequities_rash_asciirash_v1_0.liquidity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.liquidity.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.liquidity.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.liquidity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.liquidity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: Assigned to each match executed. Each match consists of one buy and one sell; the
-- matching buy and sell executions share the same match number.

nasdaq_nsmequities_rash_asciirash_v1_0.match_number = {}

-- Size: Match Number
nasdaq_nsmequities_rash_asciirash_v1_0.match_number.size = 9

-- Display: Match Number
nasdaq_nsmequities_rash_asciirash_v1_0.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
nasdaq_nsmequities_rash_asciirash_v1_0.match_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.match_number.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.match_number, range, value, "Match Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.match_number, range, value, "Match Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.not_a_number, "Match Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_rash_asciirash_v1_0.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Floor: Shares to display. If zero this field will default to the order quantity. Use the
-- display field to specify a hidden order.

nasdaq_nsmequities_rash_asciirash_v1_0.max_floor = {}

-- Size: Max Floor
nasdaq_nsmequities_rash_asciirash_v1_0.max_floor.size = 6

-- Display: Max Floor
nasdaq_nsmequities_rash_asciirash_v1_0.max_floor.display = function(value)
  return "Max Floor: "..value
end

-- Dissect: Max Floor
nasdaq_nsmequities_rash_asciirash_v1_0.max_floor.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.max_floor.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.max_floor, range, value, "Max Floor: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.max_floor, range, value, "Max Floor: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.not_a_number, "Max Floor is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_rash_asciirash_v1_0.max_floor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.max_floor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Qty: Minimum fill amount allowed.

nasdaq_nsmequities_rash_asciirash_v1_0.min_qty = {}

-- Size: Min Qty
nasdaq_nsmequities_rash_asciirash_v1_0.min_qty.size = 6

-- Display: Min Qty
nasdaq_nsmequities_rash_asciirash_v1_0.min_qty.display = function(value)
  return "Min Qty: "..value
end

-- Dissect: Min Qty
nasdaq_nsmequities_rash_asciirash_v1_0.min_qty.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.min_qty.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.min_qty, range, value, "Min Qty: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.min_qty, range, value, "Min Qty: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.not_a_number, "Min Qty is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_rash_asciirash_v1_0.min_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.min_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Reference Number: The day-unique Order Reference Number assigned by the system to this
-- order.

nasdaq_nsmequities_rash_asciirash_v1_0.order_reference_number = {}

-- Size: Order Reference Number
nasdaq_nsmequities_rash_asciirash_v1_0.order_reference_number.size = 9

-- Display: Order Reference Number
nasdaq_nsmequities_rash_asciirash_v1_0.order_reference_number.display = function(value)
  return "Order Reference Number: "..value
end

-- Dissect: Order Reference Number
nasdaq_nsmequities_rash_asciirash_v1_0.order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.order_reference_number.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.order_reference_number, range, value, "Order Reference Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.order_reference_number, range, value, "Order Reference Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.not_a_number, "Order Reference Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_rash_asciirash_v1_0.order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.order_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Token: The order Token field as entered.

nasdaq_nsmequities_rash_asciirash_v1_0.order_token = {}

-- Size: Order Token
nasdaq_nsmequities_rash_asciirash_v1_0.order_token.size = 14

-- Display: Order Token
nasdaq_nsmequities_rash_asciirash_v1_0.order_token.display = function(value)
  return "Order Token: "..value
end

-- Dissect: Order Token
nasdaq_nsmequities_rash_asciirash_v1_0.order_token.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.order_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.order_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Token Client Order Id: Token must be day unique for each RASH port account.

nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id = {}

-- Size: Order Token Client Order Id
nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.size = 14

-- Display: Order Token Client Order Id
nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.display = function(value)
  return "Order Token Client Order Id: "..value
end

-- Dissect: Order Token Client Order Id
nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.order_token_client_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

nasdaq_nsmequities_rash_asciirash_v1_0.password = {}

-- Size: Password
nasdaq_nsmequities_rash_asciirash_v1_0.password.size = 10

-- Display: Password
nasdaq_nsmequities_rash_asciirash_v1_0.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nasdaq_nsmequities_rash_asciirash_v1_0.password.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Peg Difference: Amount; 6.4 (implied decimal). If peg type is set to N, specify 0.

nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference = {}

-- Size: Peg Difference
nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference.size = 10

-- Display: Peg Difference
nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference.size):string(), 4)

  if text == nil then
    return "Peg Difference: "..tostring(value)
  end

  return "Peg Difference: "..text
end

-- Dissect: Peg Difference
nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.peg_difference, range, value, "Peg Difference: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.peg_difference, range, value, "Peg Difference: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.not_a_number, "Peg Difference is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.peg_difference, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Peg Difference Sign: + or -. If peg type is set to N, specify +.

nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference_sign = {}

-- Size: Peg Difference Sign
nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference_sign.size = 1

-- Parse: Peg Difference Sign
nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference_sign.parse = TvbRange.string

-- Display: Peg Difference Sign
nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference_sign.labels = {
  ["+"] = "Peg Difference Sign: Plus (+)",
  ["-"] = "Peg Difference Sign: Minus (-)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference_sign.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference_sign.labels[value] or "Peg Difference Sign: Unknown("..value..")"
end

-- Dissect: Peg Difference Sign
nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference_sign.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference_sign.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference_sign.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference_sign.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.peg_difference_sign, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Peg Type: Peg type.

nasdaq_nsmequities_rash_asciirash_v1_0.peg_type = {}

-- Size: Peg Type
nasdaq_nsmequities_rash_asciirash_v1_0.peg_type.size = 1

-- Parse: Peg Type
nasdaq_nsmequities_rash_asciirash_v1_0.peg_type.parse = TvbRange.string

-- Display: Peg Type
nasdaq_nsmequities_rash_asciirash_v1_0.peg_type.labels = {
  ["M"] = "Peg Type: Midpoint (M)",
  ["N"] = "Peg Type: No Peg (N)",
  ["P"] = "Peg Type: Market (P)",
  ["R"] = "Peg Type: Primary (R)",
  ["Q"] = "Peg Type: Market Maker Peg (Q)",
  ["I"] = "Peg Type: Inav Peg (I)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.peg_type.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.peg_type.labels[value] or "Peg Type: Unknown("..value..")"
end

-- Dissect: Peg Type
nasdaq_nsmequities_rash_asciirash_v1_0.peg_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.peg_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.peg_type.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.peg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.peg_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Price, 6 whole and 4 implied decimal digits.

nasdaq_nsmequities_rash_asciirash_v1_0.price = {}

-- Size: Price
nasdaq_nsmequities_rash_asciirash_v1_0.price.size = 10

-- Display: Price
nasdaq_nsmequities_rash_asciirash_v1_0.price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_rash_asciirash_v1_0.price.size):string(), 4)

  if text == nil then
    return "Price: "..tostring(value)
  end

  return "Price: "..text
end

-- Dissect: Price
nasdaq_nsmequities_rash_asciirash_v1_0.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.price, range, value, "Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.price, range, value, "Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.not_a_number, "Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_rash_asciirash_v1_0.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Random Reserve: Shares to do random reserve with.

nasdaq_nsmequities_rash_asciirash_v1_0.random_reserve = {}

-- Size: Random Reserve
nasdaq_nsmequities_rash_asciirash_v1_0.random_reserve.size = 6

-- Display: Random Reserve
nasdaq_nsmequities_rash_asciirash_v1_0.random_reserve.display = function(value)
  return "Random Reserve: "..value
end

-- Dissect: Random Reserve
nasdaq_nsmequities_rash_asciirash_v1_0.random_reserve.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.random_reserve.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.random_reserve, range, value, "Random Reserve: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.random_reserve, range, value, "Random Reserve: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.not_a_number, "Random Reserve is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_rash_asciirash_v1_0.random_reserve.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.random_reserve, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reactive Trade Now: Indicates if the order is a reactive trade now order (optional field).

nasdaq_nsmequities_rash_asciirash_v1_0.reactive_trade_now = {}

-- Size: Reactive Trade Now
nasdaq_nsmequities_rash_asciirash_v1_0.reactive_trade_now.size = 1

-- Parse: Reactive Trade Now
nasdaq_nsmequities_rash_asciirash_v1_0.reactive_trade_now.parse = TvbRange.string

-- Display: Reactive Trade Now
nasdaq_nsmequities_rash_asciirash_v1_0.reactive_trade_now.labels = {
  ["B"] = "Reactive Trade Now: Reactive Trade Now (B)",
  ["N"] = "Reactive Trade Now: Not A Reactive Trade Now (N)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.reactive_trade_now.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.reactive_trade_now.labels[value] or "Reactive Trade Now: Unknown("..value..")"
end

-- Dissect: Reactive Trade Now
nasdaq_nsmequities_rash_asciirash_v1_0.reactive_trade_now.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.reactive_trade_now.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.reactive_trade_now.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.reactive_trade_now.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.reactive_trade_now, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price: The reference price associated with the execution.

nasdaq_nsmequities_rash_asciirash_v1_0.reference_price = {}

-- Size: Reference Price
nasdaq_nsmequities_rash_asciirash_v1_0.reference_price.size = 10

-- Display: Reference Price
nasdaq_nsmequities_rash_asciirash_v1_0.reference_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_rash_asciirash_v1_0.reference_price.size):string(), 4)

  if text == nil then
    return "Reference Price: "..tostring(value)
  end

  return "Reference Price: "..text
end

-- Dissect: Reference Price
nasdaq_nsmequities_rash_asciirash_v1_0.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.reference_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.reference_price, range, value, "Reference Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.reference_price, range, value, "Reference Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.not_a_number, "Reference Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_rash_asciirash_v1_0.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price Type: Reference price type.

nasdaq_nsmequities_rash_asciirash_v1_0.reference_price_type = {}

-- Size: Reference Price Type
nasdaq_nsmequities_rash_asciirash_v1_0.reference_price_type.size = 1

-- Parse: Reference Price Type
nasdaq_nsmequities_rash_asciirash_v1_0.reference_price_type.parse = TvbRange.string

-- Display: Reference Price Type
nasdaq_nsmequities_rash_asciirash_v1_0.reference_price_type.labels = {
  ["I"] = "Reference Price Type: Intraday Indicative Value (I)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.reference_price_type.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.reference_price_type.labels[value] or "Reference Price Type: Unknown("..value..")"
end

-- Dissect: Reference Price Type
nasdaq_nsmequities_rash_asciirash_v1_0.reference_price_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.reference_price_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.reference_price_type.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.reference_price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.reference_price_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason: See Rejected Order Reasons.

nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason = {}

-- Size: Reject Reason
nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason.size = 1

-- Parse: Reject Reason
nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason.parse = TvbRange.string

-- Display: Reject Reason
nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason.labels = {
  ["Y"] = "Reject Reason: No Shares Found For Routing (Y)",
  ["C"] = "Reject Reason: Nasdaq Is Closed (C)",
  ["I"] = "Reject Reason: Invalid Order Side (I)",
  ["E"] = "Reject Reason: Invalid Peg (E)",
  ["L"] = "Reject Reason: Invalid Firm (L)",
  ["Z"] = "Reject Reason: Quantity Exceeds Threshold (Z)",
  ["O"] = "Reject Reason: Other (O)",
  ["B"] = "Reject Reason: Quote Not Available For Pegged Order (B)",
  ["P"] = "Reject Reason: Pegging Not Allowed (P)",
  ["X"] = "Reject Reason: Invalid Price (X)",
  ["G"] = "Reject Reason: Destination Not Available (G)",
  ["J"] = "Reject Reason: Processing Error (J)",
  ["N"] = "Reject Reason: Invalid Routing Instructions (N)",
  ["D"] = "Reject Reason: Invalid Display Value (D)",
  ["M"] = "Reject Reason: Outside Of Permitted Times For Clearing Destination (M)",
  ["H"] = "Reject Reason: Security Is Halted (H)",
  ["S"] = "Reject Reason: Invalid Symbol (S)",
  ["Q"] = "Reject Reason: Invalid Order Quantity (Q)",
  ["K"] = "Reject Reason: Invalid Minimum Quantity (K)",
  ["W"] = "Reject Reason: Invalid Destination (W)",
  ["A"] = "Reject Reason: Advance Features Not Allowed (A)",
  ["U"] = "Reject Reason: Possible Duplicate Order (U)",
  ["V"] = "Reject Reason: Invalid Order Type (V)",
  ["T"] = "Reject Reason: Test Mode (T)",
  ["R"] = "Reject Reason: Routing Not Allowed (R)",
  ["F"] = "Reject Reason: Order Not Marketable (F)",
  ["o"] = "Reject Reason: No Noii Reference Price For Loc (o)",
  ["q"] = "Reject Reason: Midpoint Peg Not Accepted In Crossed Market (q)",
  ["u"] = "Reject Reason: Loc Priced More Aggressively Than Noii Reference Price (u)",
  ["a"] = "Reject Reason: Prm Invalid Message Format (a)",
  ["b"] = "Reject Reason: Prm No Quote (b)",
  ["c"] = "Reject Reason: Prm Invalid Account (c)",
  ["d"] = "Reject Reason: Prm Short Sale Violation (d)",
  ["e"] = "Reject Reason: Prm Iso Order Check (e)",
  ["f"] = "Reject Reason: Prm Gtc Order Check (f)",
  ["g"] = "Reject Reason: Prm Pre Market Order Check (g)",
  ["h"] = "Reject Reason: Prm Post Market Order Check (h)",
  ["i"] = "Reject Reason: Prm Delayed Checking Flag Off (i)",
  ["j"] = "Reject Reason: Prm Exceeded Maximum Shares Threshold (j)",
  ["k"] = "Reject Reason: Prm Exceeded Maximum Value Threshold (k)",
  ["m"] = "Reject Reason: Prm Reject All Orders (m)",
  ["n"] = "Reject Reason: Prm Invalid Price Fat Finger (n)",
  ["p"] = "Reject Reason: Prm Not Available (p)",
  ["r"] = "Reject Reason: Prm Snap In Process (r)",
  ["s"] = "Reject Reason: Prm Symbol Halted (s)",
  ["t"] = "Reject Reason: Prm On Open (t)",
  ["v"] = "Reject Reason: Prm Program Trading (v)",
  ["{"] = "Reject Reason: Prm Not On Restricted List ({)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason.labels[value] or "Reject Reason: Unknown("..value..")"
end

-- Dissect: Reject Reason
nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason_code = {}

-- Size: Reject Reason Code
nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason_code.size = 1

-- Parse: Reject Reason Code
nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason_code.display = function(value)
  return "Reject Reason Code: "..value
end

-- Dissect: Reject Reason Code
nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason_code.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

nasdaq_nsmequities_rash_asciirash_v1_0.requested_sequence_number = {}

-- Size: Requested Sequence Number
nasdaq_nsmequities_rash_asciirash_v1_0.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
nasdaq_nsmequities_rash_asciirash_v1_0.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
nasdaq_nsmequities_rash_asciirash_v1_0.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_rash_asciirash_v1_0.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

nasdaq_nsmequities_rash_asciirash_v1_0.requested_session = {}

-- Size: Requested Session
nasdaq_nsmequities_rash_asciirash_v1_0.requested_session.size = 10

-- Display: Requested Session
nasdaq_nsmequities_rash_asciirash_v1_0.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
nasdaq_nsmequities_rash_asciirash_v1_0.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Route Dest Exec Broker: Target ID: a routing strategy or a directed order destination code.

nasdaq_nsmequities_rash_asciirash_v1_0.route_dest_exec_broker = {}

-- Size: Route Dest Exec Broker
nasdaq_nsmequities_rash_asciirash_v1_0.route_dest_exec_broker.size = 4

-- Display: Route Dest Exec Broker
nasdaq_nsmequities_rash_asciirash_v1_0.route_dest_exec_broker.labels = {
  ["INET"] = "Route Dest Exec Broker: Inet Strategy (INET)",
  ["DOTA"] = "Route Dest Exec Broker: Dota Strategy (DOTA)",
  ["DOTD"] = "Route Dest Exec Broker: Dotd Strategy (DOTD)",
  ["DOTI"] = "Route Dest Exec Broker: Doti Strategy (DOTI)",
  ["DOTM"] = "Route Dest Exec Broker: Dotm Strategy (DOTM)",
  ["TFTY"] = "Route Dest Exec Broker: Tfty Strategy (TFTY)",
  ["MOPP"] = "Route Dest Exec Broker: Mopp Strategy (MOPP)",
  ["STGY"] = "Route Dest Exec Broker: Stgy Strategy (STGY)",
  ["SCAN"] = "Route Dest Exec Broker: Scan Strategy (SCAN)",
  ["SKIP"] = "Route Dest Exec Broker: Skip Strategy (SKIP)",
  ["SKNY"] = "Route Dest Exec Broker: Skny Strategy (SKNY)",
  ["SAVE"] = "Route Dest Exec Broker: Save Strategy (SAVE)",
  ["QSAV"] = "Route Dest Exec Broker: Qsav Strategy (QSAV)",
  ["QTFY"] = "Route Dest Exec Broker: Qtfy Strategy (QTFY)",
  ["DOTZ"] = "Route Dest Exec Broker: Dotz Strategy (DOTZ)",
  ["LIST"] = "Route Dest Exec Broker: List Strategy (LIST)",
  ["SOLV"] = "Route Dest Exec Broker: Solv Strategy (SOLV)",
  ["CART"] = "Route Dest Exec Broker: Cart Strategy (CART)",
  ["QSLV"] = "Route Dest Exec Broker: Qslv Strategy (QSLV)",
  ["ESCN"] = "Route Dest Exec Broker: Escn Strategy (ESCN)",
  ["QDRK"] = "Route Dest Exec Broker: Qdrk Strategy (QDRK)",
  ["QCST"] = "Route Dest Exec Broker: Qcst Strategy (QCST)",
  ["MOPB"] = "Route Dest Exec Broker: Mopb Strategy (MOPB)",
  ["QRTY"] = "Route Dest Exec Broker: Qrty Strategy (QRTY)",
  ["RFTY"] = "Route Dest Exec Broker: Rfty Strategy (RFTY)",
  ["SCAR"] = "Route Dest Exec Broker: Scar Strategy (SCAR)",
  ["MIDP"] = "Route Dest Exec Broker: Midp Strategy (MIDP)",
  ["ISAM"] = "Route Dest Exec Broker: Directed To Nyse American (ISAM)",
  ["ISPA"] = "Route Dest Exec Broker: Directed To Nyse Arca (ISPA)",
  ["ISBX"] = "Route Dest Exec Broker: Directed To Nasdaq Bx (ISBX)",
  ["ISCB"] = "Route Dest Exec Broker: Directed To Cboe (ISCB)",
  ["ISCX"] = "Route Dest Exec Broker: Directed To Nyse Chicago (ISCX)",
  ["ISCN"] = "Route Dest Exec Broker: Directed To Nyse National (ISCN)",
  ["ISNY"] = "Route Dest Exec Broker: Directed To Nyse (ISNY)",
  ["ISBZ"] = "Route Dest Exec Broker: Directed To Bats Z (ISBZ)",
  ["ISBY"] = "Route Dest Exec Broker: Directed To Bats Y (ISBY)",
  ["ISNA"] = "Route Dest Exec Broker: Directed To Edga (ISNA)",
  ["ISNX"] = "Route Dest Exec Broker: Directed To Edgx (ISNX)",
  ["ISPX"] = "Route Dest Exec Broker: Directed To Nasdaq Psx (ISPX)",
  ["ISIX"] = "Route Dest Exec Broker: Directed To Iex (ISIX)",
  ["ISLT"] = "Route Dest Exec Broker: Directed To Long Term Stock Exchange (ISLT)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.route_dest_exec_broker.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.route_dest_exec_broker.labels[value] or "Route Dest Exec Broker: Unknown("..value..")"
end

-- Dissect: Route Dest Exec Broker
nasdaq_nsmequities_rash_asciirash_v1_0.route_dest_exec_broker.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.route_dest_exec_broker.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.route_dest_exec_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.route_dest_exec_broker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Code identifying the RASH outbound message type

nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_type = {}

-- Size: Sequenced Message Type
nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_type.labels = {
  ["S"] = "Sequenced Message Type: System Event Message (S)",
  ["A"] = "Sequenced Message Type: Accepted Order Message (A)",
  ["R"] = "Sequenced Message Type: Accepted Order Message With Cross Functionality (R)",
  ["C"] = "Sequenced Message Type: Canceled Order Message (C)",
  ["J"] = "Sequenced Message Type: Rejected Order Message (J)",
  ["E"] = "Sequenced Message Type: Executed Order Message (E)",
  ["B"] = "Sequenced Message Type: Broken Trade Message (B)",
  ["G"] = "Sequenced Message Type: Executed With Reference Price Message (G)",
  ["F"] = "Sequenced Message Type: Trade Correction Message (F)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_type.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_type.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type

nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_type = {}

-- Size: Server Packet Type
nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_type.size = 1

-- Parse: Server Packet Type
nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_type.labels = {
  ["+"] = "Server Packet Type: Debug Packet (+)",
  ["A"] = "Server Packet Type: Login Accepted Packet (A)",
  ["J"] = "Server Packet Type: Login Rejected Packet (J)",
  ["S"] = "Server Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Server Packet Type: Server Heartbeat Packet (H)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_type.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_type.labels[value] or "Server Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_type.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares: Specify zero to cancel the order; otherwise the new intended order size.

nasdaq_nsmequities_rash_asciirash_v1_0.shares = {}

-- Size: Shares
nasdaq_nsmequities_rash_asciirash_v1_0.shares.size = 6

-- Display: Shares
nasdaq_nsmequities_rash_asciirash_v1_0.shares.display = function(value)
  return "Shares: "..value
end

-- Dissect: Shares
nasdaq_nsmequities_rash_asciirash_v1_0.shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.shares, range, value, "Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.shares, range, value, "Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.not_a_number, "Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_rash_asciirash_v1_0.shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares Order Qty: Total number of shares entered. Must be greater than zero.

nasdaq_nsmequities_rash_asciirash_v1_0.shares_order_qty = {}

-- Size: Shares Order Qty
nasdaq_nsmequities_rash_asciirash_v1_0.shares_order_qty.size = 6

-- Display: Shares Order Qty
nasdaq_nsmequities_rash_asciirash_v1_0.shares_order_qty.display = function(value)
  return "Shares Order Qty: "..value
end

-- Dissect: Shares Order Qty
nasdaq_nsmequities_rash_asciirash_v1_0.shares_order_qty.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.shares_order_qty.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.shares_order_qty, range, value, "Shares Order Qty: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.shares_order_qty, range, value, "Shares Order Qty: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.not_a_number, "Shares Order Qty is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_rash_asciirash_v1_0.shares_order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.shares_order_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: B/S/T/E: Buy, Sell, Short, Short Exempt. For sell short and sell short exempt, the
-- subscriber affirms the ability to borrow securities in good deliverable form for delivery within
-- three business days.

nasdaq_nsmequities_rash_asciirash_v1_0.side = {}

-- Size: Side
nasdaq_nsmequities_rash_asciirash_v1_0.side.size = 1

-- Parse: Side
nasdaq_nsmequities_rash_asciirash_v1_0.side.parse = TvbRange.string

-- Display: Side
nasdaq_nsmequities_rash_asciirash_v1_0.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
  ["T"] = "Side: Short (T)",
  ["E"] = "Side: Short Exempt (E)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.side.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
nasdaq_nsmequities_rash_asciirash_v1_0.side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.side.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.side.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Soup Lf: Terminating line feed character

nasdaq_nsmequities_rash_asciirash_v1_0.soup_lf = {}

-- Size: Soup Lf
nasdaq_nsmequities_rash_asciirash_v1_0.soup_lf.size = 1

-- Parse: Soup Lf
nasdaq_nsmequities_rash_asciirash_v1_0.soup_lf.parse = TvbRange.uint

-- Display: Soup Lf
nasdaq_nsmequities_rash_asciirash_v1_0.soup_lf.display = function(value)
  if value == 10 then
    return "Soup Lf: Line Feed (10)"
  end

  return "Soup Lf: Unknown("..value..")"
end

-- Dissect: Soup Lf
nasdaq_nsmequities_rash_asciirash_v1_0.soup_lf.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.soup_lf.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.soup_lf.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.soup_lf.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.soup_lf, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock Symbol: Stock symbol.

nasdaq_nsmequities_rash_asciirash_v1_0.stock_symbol = {}

-- Size: Stock Symbol
nasdaq_nsmequities_rash_asciirash_v1_0.stock_symbol.size = 6

-- Display: Stock Symbol
nasdaq_nsmequities_rash_asciirash_v1_0.stock_symbol.display = function(value)
  return "Stock Symbol: "..value
end

-- Dissect: Stock Symbol
nasdaq_nsmequities_rash_asciirash_v1_0.stock_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.stock_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.stock_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.stock_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text: Free form human readable text

nasdaq_nsmequities_rash_asciirash_v1_0.text = {}

-- Size: Text
nasdaq_nsmequities_rash_asciirash_v1_0.text.size = 1

-- Parse: Text
nasdaq_nsmequities_rash_asciirash_v1_0.text.parse = TvbRange.string

-- Display: Text
nasdaq_nsmequities_rash_asciirash_v1_0.text.display = function(value)
  return "Text: "..value
end

-- Dissect: Text
nasdaq_nsmequities_rash_asciirash_v1_0.text.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.text.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.text.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time In Force: The number of seconds that this order should live before being automatically
-- canceled; special values (0 = Immediate or Cancel, 99998 = Market Day, 99999 = system day and the
-- others the document lists) are listed in section 2.1.1.

nasdaq_nsmequities_rash_asciirash_v1_0.time_in_force = {}

-- Size: Time In Force
nasdaq_nsmequities_rash_asciirash_v1_0.time_in_force.size = 5

-- Display: Time In Force
nasdaq_nsmequities_rash_asciirash_v1_0.time_in_force.display = function(value)
  return "Time In Force: "..value
end

-- Dissect: Time In Force
nasdaq_nsmequities_rash_asciirash_v1_0.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.time_in_force.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.time_in_force, range, value, "Time In Force: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.time_in_force, range, value, "Time In Force: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.not_a_number, "Time In Force is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_rash_asciirash_v1_0.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.time_in_force, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Milliseconds past midnight Eastern, 8 ascii digits right justified and zero filled

nasdaq_nsmequities_rash_asciirash_v1_0.timestamp = {}

-- Size: Timestamp
nasdaq_nsmequities_rash_asciirash_v1_0.timestamp.size = 8

-- Display: Timestamp
nasdaq_nsmequities_rash_asciirash_v1_0.timestamp.display = function(value, buffer, offset, packet, parent)
  -- A field wide enough for a 64 bit ftype reads as a UInt64 object, a narrow one as a number
  local count = type(value) == "number" and value or tonumber(tostring(value))

  -- Digits no reader could make a number of
  if count == nil then
    return "Timestamp: "..tostring(value)
  end

  if nasdaq_nsmequities_rash_asciirash_v1_0.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(count / 1000)
  local milliseconds = count % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_nsmequities_rash_asciirash_v1_0.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_nsmequities_rash_asciirash_v1_0.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%03d", milliseconds).." America/New York"
      end

      local format = nasdaq_nsmequities_rash_asciirash_v1_0.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Timestamp
nasdaq_nsmequities_rash_asciirash_v1_0.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.timestamp.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.timestamp, range, value, "Timestamp: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.timestamp, range, value, "Timestamp: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.not_a_number, "Timestamp is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_rash_asciirash_v1_0.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Correction Reason: Trade correction reason.

nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_reason = {}

-- Size: Trade Correction Reason
nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_reason.size = 1

-- Parse: Trade Correction Reason
nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_reason.parse = TvbRange.string

-- Display: Trade Correction Reason
nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_reason.labels = {
  ["N"] = "Trade Correction Reason: Adjusted To Nav (N)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_reason.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_reason.labels[value] or "Trade Correction Reason: Unknown("..value..")"
end

-- Dissect: Trade Correction Reason
nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_reason.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.trade_correction_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Code identifying the RASH inbound message type

nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_message_type.labels = {
  ["O"] = "Unsequenced Message Type: Enter Order Message (O)",
  ["Q"] = "Unsequenced Message Type: Enter Order Message With Cross Functionality (Q)",
  ["X"] = "Unsequenced Message Type: Cancel Order Message (X)",
}

nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_message_type.display = function(value)
  return nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_message_type.labels[value] or "Unsequenced Message Type: Unknown("..value..")"
end

-- Dissect: Unsequenced Message Type
nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_message_type.parse(range)
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

nasdaq_nsmequities_rash_asciirash_v1_0.username = {}

-- Size: Username
nasdaq_nsmequities_rash_asciirash_v1_0.username.size = 6

-- Display: Username
nasdaq_nsmequities_rash_asciirash_v1_0.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nasdaq_nsmequities_rash_asciirash_v1_0.username.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_rash_asciirash_v1_0.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_rash_asciirash_v1_0.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NsmEquities Rash AsciiRash 1.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- Trade Correction Message: A Trade Correction Message informs you that there has been a change to
-- an execution.

nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_message = {}

-- Size: Trade Correction Message
nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_message.size =
  nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.shares.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.price.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.liquidity.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.match_number.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_reason.size

-- Display: Trade Correction Message
nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Correction Message
nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token Client Order Id: Alphanumeric
  index, order_token_client_order_id = nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.dissect(buffer, index, packet, parent)

  -- Shares: Numeric
  index, shares = nasdaq_nsmequities_rash_asciirash_v1_0.shares.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nsmequities_rash_asciirash_v1_0.price.dissect(buffer, index, packet, parent)

  -- Liquidity: Alpha
  index, liquidity = nasdaq_nsmequities_rash_asciirash_v1_0.liquidity.dissect(buffer, index, packet, parent)

  -- Match Number: Numeric
  index, match_number = nasdaq_nsmequities_rash_asciirash_v1_0.match_number.dissect(buffer, index, packet, parent)

  -- Trade Correction Reason: Alpha
  index, trade_correction_reason = nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Correction Message
nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.trade_correction_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Executed With Reference Price Message: Informs you that all or part of an order has been
-- executed, with the reference price associated with the execution.

nasdaq_nsmequities_rash_asciirash_v1_0.executed_with_reference_price_message = {}

-- Size: Executed With Reference Price Message
nasdaq_nsmequities_rash_asciirash_v1_0.executed_with_reference_price_message.size =
  nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.shares.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.price.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.liquidity.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.match_number.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.reference_price.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.reference_price_type.size

-- Display: Executed With Reference Price Message
nasdaq_nsmequities_rash_asciirash_v1_0.executed_with_reference_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Executed With Reference Price Message
nasdaq_nsmequities_rash_asciirash_v1_0.executed_with_reference_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token Client Order Id: Alphanumeric
  index, order_token_client_order_id = nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.dissect(buffer, index, packet, parent)

  -- Shares: Numeric
  index, shares = nasdaq_nsmequities_rash_asciirash_v1_0.shares.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nsmequities_rash_asciirash_v1_0.price.dissect(buffer, index, packet, parent)

  -- Liquidity: Alpha
  index, liquidity = nasdaq_nsmequities_rash_asciirash_v1_0.liquidity.dissect(buffer, index, packet, parent)

  -- Match Number: Numeric
  index, match_number = nasdaq_nsmequities_rash_asciirash_v1_0.match_number.dissect(buffer, index, packet, parent)

  -- Reference Price: Price
  index, reference_price = nasdaq_nsmequities_rash_asciirash_v1_0.reference_price.dissect(buffer, index, packet, parent)

  -- Reference Price Type: Alpha
  index, reference_price_type = nasdaq_nsmequities_rash_asciirash_v1_0.reference_price_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Executed With Reference Price Message
nasdaq_nsmequities_rash_asciirash_v1_0.executed_with_reference_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.executed_with_reference_price_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.executed_with_reference_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.executed_with_reference_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.executed_with_reference_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Broken Trade Message: A Broken Trade Message informs you that an execution has been broken. The
-- trade is no longer good and will not clear.

nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_message = {}

-- Size: Broken Trade Message
nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_message.size =
  nasdaq_nsmequities_rash_asciirash_v1_0.order_token.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.match_number.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_reason.size

-- Display: Broken Trade Message
nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broken Trade Message
nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token: Alphanumeric
  index, order_token = nasdaq_nsmequities_rash_asciirash_v1_0.order_token.dissect(buffer, index, packet, parent)

  -- Match Number: Numeric
  index, match_number = nasdaq_nsmequities_rash_asciirash_v1_0.match_number.dissect(buffer, index, packet, parent)

  -- Broken Trade Reason: Alpha
  index, broken_trade_reason = nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broken Trade Message
nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.broken_trade_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Executed Order Message: An Executed Order Message informs you that all or part of an order has
-- been executed.

nasdaq_nsmequities_rash_asciirash_v1_0.executed_order_message = {}

-- Size: Executed Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.executed_order_message.size =
  nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.shares.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.price.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.liquidity.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.match_number.size

-- Display: Executed Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.executed_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Executed Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.executed_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token Client Order Id: Alphanumeric
  index, order_token_client_order_id = nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.dissect(buffer, index, packet, parent)

  -- Shares: Numeric
  index, shares = nasdaq_nsmequities_rash_asciirash_v1_0.shares.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nsmequities_rash_asciirash_v1_0.price.dissect(buffer, index, packet, parent)

  -- Liquidity: Alpha
  index, liquidity = nasdaq_nsmequities_rash_asciirash_v1_0.liquidity.dissect(buffer, index, packet, parent)

  -- Match Number: Numeric
  index, match_number = nasdaq_nsmequities_rash_asciirash_v1_0.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Executed Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.executed_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.executed_order_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.executed_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.executed_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.executed_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Rejected Order Message: A Rejected Order Message may be sent in response to an Enter Order
-- Message if the order cannot be accepted at this time. The Token of a rejected order cannot be
-- re-used.

nasdaq_nsmequities_rash_asciirash_v1_0.rejected_order_message = {}

-- Size: Rejected Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.rejected_order_message.size =
  nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason.size

-- Display: Rejected Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.rejected_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rejected Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.rejected_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token Client Order Id: Alphanumeric
  index, order_token_client_order_id = nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.dissect(buffer, index, packet, parent)

  -- Reject Reason: Alpha
  index, reject_reason = nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Rejected Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.rejected_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.rejected_order_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.rejected_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.rejected_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.rejected_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Canceled Order Message: A Canceled Order Message informs you that an order has been reduced or
-- canceled. Canceled shares reflect the number of shares that are out.

nasdaq_nsmequities_rash_asciirash_v1_0.canceled_order_message = {}

-- Size: Canceled Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.canceled_order_message.size =
  nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.shares.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.cancel_reason.size

-- Display: Canceled Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.canceled_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Canceled Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.canceled_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token Client Order Id: Alphanumeric
  index, order_token_client_order_id = nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.dissect(buffer, index, packet, parent)

  -- Shares: Numeric
  index, shares = nasdaq_nsmequities_rash_asciirash_v1_0.shares.dissect(buffer, index, packet, parent)

  -- Cancel Reason: Alpha
  index, cancel_reason = nasdaq_nsmequities_rash_asciirash_v1_0.cancel_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Canceled Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.canceled_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.canceled_order_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.canceled_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.canceled_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.canceled_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Accepted Order Message With Cross Functionality: Similar to the regular Accepted Order Message,
-- with the additional information provided upon order entry using the Enter Order Message with
-- Cross Functionality.

nasdaq_nsmequities_rash_asciirash_v1_0.accepted_order_message_with_cross_functionality = {}

-- Size: Accepted Order Message With Cross Functionality
nasdaq_nsmequities_rash_asciirash_v1_0.accepted_order_message_with_cross_functionality.size =
  nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.side.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.shares_order_qty.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.stock_symbol.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.price.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.time_in_force.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.firm_client_id.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.display.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.order_reference_number.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.min_qty.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.max_floor.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.peg_type.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference_sign.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.discretion_price.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_type.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference_sign.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.capacity_rule_80_a_indicator.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.random_reserve.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.route_dest_exec_broker.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.cust_terminal_id_sender_sub_id.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.inter_market_sweep_eligibility.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.cross_type.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.customer_type.size

-- Display: Accepted Order Message With Cross Functionality
nasdaq_nsmequities_rash_asciirash_v1_0.accepted_order_message_with_cross_functionality.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Accepted Order Message With Cross Functionality
nasdaq_nsmequities_rash_asciirash_v1_0.accepted_order_message_with_cross_functionality.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token Client Order Id: Alphanumeric
  index, order_token_client_order_id = nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_nsmequities_rash_asciirash_v1_0.side.dissect(buffer, index, packet, parent)

  -- Shares Order Qty: Numeric
  index, shares_order_qty = nasdaq_nsmequities_rash_asciirash_v1_0.shares_order_qty.dissect(buffer, index, packet, parent)

  -- Stock Symbol: Alpha
  index, stock_symbol = nasdaq_nsmequities_rash_asciirash_v1_0.stock_symbol.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nsmequities_rash_asciirash_v1_0.price.dissect(buffer, index, packet, parent)

  -- Time In Force: Numeric
  index, time_in_force = nasdaq_nsmequities_rash_asciirash_v1_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Firm Client Id: Alpha
  index, firm_client_id = nasdaq_nsmequities_rash_asciirash_v1_0.firm_client_id.dissect(buffer, index, packet, parent)

  -- Display: Alpha
  index, display = nasdaq_nsmequities_rash_asciirash_v1_0.display.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Numeric
  index, order_reference_number = nasdaq_nsmequities_rash_asciirash_v1_0.order_reference_number.dissect(buffer, index, packet, parent)

  -- Min Qty: Numeric
  index, min_qty = nasdaq_nsmequities_rash_asciirash_v1_0.min_qty.dissect(buffer, index, packet, parent)

  -- Max Floor: Numeric
  index, max_floor = nasdaq_nsmequities_rash_asciirash_v1_0.max_floor.dissect(buffer, index, packet, parent)

  -- Peg Type: Alpha
  index, peg_type = nasdaq_nsmequities_rash_asciirash_v1_0.peg_type.dissect(buffer, index, packet, parent)

  -- Peg Difference Sign: Alpha
  index, peg_difference_sign = nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference_sign.dissect(buffer, index, packet, parent)

  -- Peg Difference: Price
  index, peg_difference = nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference.dissect(buffer, index, packet, parent)

  -- Discretion Price: Price
  index, discretion_price = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_price.dissect(buffer, index, packet, parent)

  -- Discretion Peg Type: Alpha
  index, discretion_peg_type = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_type.dissect(buffer, index, packet, parent)

  -- Discretion Peg Difference Sign: Alpha
  index, discretion_peg_difference_sign = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference_sign.dissect(buffer, index, packet, parent)

  -- Discretion Peg Difference: Price
  index, discretion_peg_difference = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference.dissect(buffer, index, packet, parent)

  -- Capacity Rule 80 A Indicator: Alpha
  index, capacity_rule_80_a_indicator = nasdaq_nsmequities_rash_asciirash_v1_0.capacity_rule_80_a_indicator.dissect(buffer, index, packet, parent)

  -- Random Reserve: Numeric
  index, random_reserve = nasdaq_nsmequities_rash_asciirash_v1_0.random_reserve.dissect(buffer, index, packet, parent)

  -- Route Dest Exec Broker: Alpha
  index, route_dest_exec_broker = nasdaq_nsmequities_rash_asciirash_v1_0.route_dest_exec_broker.dissect(buffer, index, packet, parent)

  -- Cust Terminal Id Sender Sub Id: Alphanumeric
  index, cust_terminal_id_sender_sub_id = nasdaq_nsmequities_rash_asciirash_v1_0.cust_terminal_id_sender_sub_id.dissect(buffer, index, packet, parent)

  -- Inter Market Sweep Eligibility: Alpha
  index, inter_market_sweep_eligibility = nasdaq_nsmequities_rash_asciirash_v1_0.inter_market_sweep_eligibility.dissect(buffer, index, packet, parent)

  -- Cross Type: Alpha
  index, cross_type = nasdaq_nsmequities_rash_asciirash_v1_0.cross_type.dissect(buffer, index, packet, parent)

  -- Customer Type: Alpha
  index, customer_type = nasdaq_nsmequities_rash_asciirash_v1_0.customer_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Accepted Order Message With Cross Functionality
nasdaq_nsmequities_rash_asciirash_v1_0.accepted_order_message_with_cross_functionality.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.accepted_order_message_with_cross_functionality, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.accepted_order_message_with_cross_functionality.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.accepted_order_message_with_cross_functionality.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.accepted_order_message_with_cross_functionality.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Accepted Order Message: An Accepted Order Message acknowledges the receipt of a valid Enter Order
-- Message. The data fields from the Enter Order Message are echoed back; the accepted values may
-- differ from the entered values for some fields.

nasdaq_nsmequities_rash_asciirash_v1_0.accepted_order_message = {}

-- Size: Accepted Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.accepted_order_message.size =
  nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.side.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.shares_order_qty.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.stock_symbol.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.price.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.time_in_force.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.firm_client_id.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.display.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.order_reference_number.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.min_qty.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.max_floor.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.peg_type.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference_sign.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.discretion_price.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_type.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference_sign.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.capacity_rule_80_a_indicator.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.random_reserve.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.route_dest_exec_broker.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.cust_terminal_id_sender_sub_id.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.customer_type.size

-- Display: Accepted Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.accepted_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Accepted Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.accepted_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token Client Order Id: Alphanumeric
  index, order_token_client_order_id = nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_nsmequities_rash_asciirash_v1_0.side.dissect(buffer, index, packet, parent)

  -- Shares Order Qty: Numeric
  index, shares_order_qty = nasdaq_nsmequities_rash_asciirash_v1_0.shares_order_qty.dissect(buffer, index, packet, parent)

  -- Stock Symbol: Alpha
  index, stock_symbol = nasdaq_nsmequities_rash_asciirash_v1_0.stock_symbol.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nsmequities_rash_asciirash_v1_0.price.dissect(buffer, index, packet, parent)

  -- Time In Force: Numeric
  index, time_in_force = nasdaq_nsmequities_rash_asciirash_v1_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Firm Client Id: Alpha
  index, firm_client_id = nasdaq_nsmequities_rash_asciirash_v1_0.firm_client_id.dissect(buffer, index, packet, parent)

  -- Display: Alpha
  index, display = nasdaq_nsmequities_rash_asciirash_v1_0.display.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Numeric
  index, order_reference_number = nasdaq_nsmequities_rash_asciirash_v1_0.order_reference_number.dissect(buffer, index, packet, parent)

  -- Min Qty: Numeric
  index, min_qty = nasdaq_nsmequities_rash_asciirash_v1_0.min_qty.dissect(buffer, index, packet, parent)

  -- Max Floor: Numeric
  index, max_floor = nasdaq_nsmequities_rash_asciirash_v1_0.max_floor.dissect(buffer, index, packet, parent)

  -- Peg Type: Alpha
  index, peg_type = nasdaq_nsmequities_rash_asciirash_v1_0.peg_type.dissect(buffer, index, packet, parent)

  -- Peg Difference Sign: Alpha
  index, peg_difference_sign = nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference_sign.dissect(buffer, index, packet, parent)

  -- Peg Difference: Price
  index, peg_difference = nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference.dissect(buffer, index, packet, parent)

  -- Discretion Price: Price
  index, discretion_price = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_price.dissect(buffer, index, packet, parent)

  -- Discretion Peg Type: Alpha
  index, discretion_peg_type = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_type.dissect(buffer, index, packet, parent)

  -- Discretion Peg Difference Sign: Alpha
  index, discretion_peg_difference_sign = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference_sign.dissect(buffer, index, packet, parent)

  -- Discretion Peg Difference: Price
  index, discretion_peg_difference = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference.dissect(buffer, index, packet, parent)

  -- Capacity Rule 80 A Indicator: Alpha
  index, capacity_rule_80_a_indicator = nasdaq_nsmequities_rash_asciirash_v1_0.capacity_rule_80_a_indicator.dissect(buffer, index, packet, parent)

  -- Random Reserve: Numeric
  index, random_reserve = nasdaq_nsmequities_rash_asciirash_v1_0.random_reserve.dissect(buffer, index, packet, parent)

  -- Route Dest Exec Broker: Alpha
  index, route_dest_exec_broker = nasdaq_nsmequities_rash_asciirash_v1_0.route_dest_exec_broker.dissect(buffer, index, packet, parent)

  -- Cust Terminal Id Sender Sub Id: Alphanumeric
  index, cust_terminal_id_sender_sub_id = nasdaq_nsmequities_rash_asciirash_v1_0.cust_terminal_id_sender_sub_id.dissect(buffer, index, packet, parent)

  -- Customer Type: Alpha
  index, customer_type = nasdaq_nsmequities_rash_asciirash_v1_0.customer_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Accepted Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.accepted_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.accepted_order_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.accepted_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.accepted_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.accepted_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: System Event Messages signal events that affect the entire system.

nasdaq_nsmequities_rash_asciirash_v1_0.system_event_message = {}

-- Size: System Event Message
nasdaq_nsmequities_rash_asciirash_v1_0.system_event_message.size =
  nasdaq_nsmequities_rash_asciirash_v1_0.event_code.size

-- Display: System Event Message
nasdaq_nsmequities_rash_asciirash_v1_0.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_nsmequities_rash_asciirash_v1_0.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Event Code: Alpha
  index, event_code = nasdaq_nsmequities_rash_asciirash_v1_0.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_nsmequities_rash_asciirash_v1_0.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: Branch

nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message = {}

-- Dispatch: Sequenced Message
nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message.dispatch = {
  ["S"] = nasdaq_nsmequities_rash_asciirash_v1_0.system_event_message.dissect,
  ["A"] = nasdaq_nsmequities_rash_asciirash_v1_0.accepted_order_message.dissect,
  ["R"] = nasdaq_nsmequities_rash_asciirash_v1_0.accepted_order_message_with_cross_functionality.dissect,
  ["C"] = nasdaq_nsmequities_rash_asciirash_v1_0.canceled_order_message.dissect,
  ["J"] = nasdaq_nsmequities_rash_asciirash_v1_0.rejected_order_message.dissect,
  ["E"] = nasdaq_nsmequities_rash_asciirash_v1_0.executed_order_message.dissect,
  ["B"] = nasdaq_nsmequities_rash_asciirash_v1_0.broken_trade_message.dissect,
  ["G"] = nasdaq_nsmequities_rash_asciirash_v1_0.executed_with_reference_price_message.dissect,
  ["F"] = nasdaq_nsmequities_rash_asciirash_v1_0.trade_correction_message.dissect,
}

-- Dissect: Sequenced Message
nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Message Header: Time Stamp and type carried ahead of every RASH outbound sequenced
-- message

nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_header = {}

-- Size: Sequenced Message Header
nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_header.size =
  nasdaq_nsmequities_rash_asciirash_v1_0.timestamp.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_type.size

-- Display: Sequenced Message Header
nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Message Header
nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Ascii String
  index, timestamp = nasdaq_nsmequities_rash_asciirash_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 9 values
  index, sequenced_message_type = nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequenced Message Header
nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.sequenced_message_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol.

nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_data_packet = {}

-- Calculate size of: Sequenced Data Packet
nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_data_packet.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_header.size

  -- Calculate runtime size of Sequenced Message field
  local sequenced_message_offset = offset + index
  local sequenced_message_type = buffer(sequenced_message_offset - 1, 1):string()
  index = index + nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message.size(buffer, sequenced_message_offset, sequenced_message_type)

  return index
end

-- Display: Sequenced Data Packet
nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_data_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequenced Message Header: Struct of 2 fields
  index, sequenced_message_header = nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Sequenced Message Type
  local sequenced_message_type = buffer(index - 1, 1):string()

  -- Sequenced Message: Runtime Type with 9 branches
  index = nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_data_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.sequenced_data_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_data_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_data_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_data_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupTcp server sends this packet in response to an invalid Login
-- Request Packet from the client.

nasdaq_nsmequities_rash_asciirash_v1_0.login_rejected_packet = {}

-- Size: Login Rejected Packet
nasdaq_nsmequities_rash_asciirash_v1_0.login_rejected_packet.size =
  nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason_code.size

-- Display: Login Rejected Packet
nasdaq_nsmequities_rash_asciirash_v1_0.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
nasdaq_nsmequities_rash_asciirash_v1_0.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String
  index, reject_reason_code = nasdaq_nsmequities_rash_asciirash_v1_0.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
nasdaq_nsmequities_rash_asciirash_v1_0.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.login_rejected_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupTcp server sends a Login Accepted Packet in response to receiving
-- a valid Login Request from the client.

nasdaq_nsmequities_rash_asciirash_v1_0.login_accepted_packet = {}

-- Size: Login Accepted Packet
nasdaq_nsmequities_rash_asciirash_v1_0.login_accepted_packet.size =
  nasdaq_nsmequities_rash_asciirash_v1_0.accepted_session.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.accepted_sequence_number.size

-- Display: Login Accepted Packet
nasdaq_nsmequities_rash_asciirash_v1_0.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
nasdaq_nsmequities_rash_asciirash_v1_0.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = nasdaq_nsmequities_rash_asciirash_v1_0.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = nasdaq_nsmequities_rash_asciirash_v1_0.accepted_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Accepted Packet
nasdaq_nsmequities_rash_asciirash_v1_0.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.login_accepted_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems.

nasdaq_nsmequities_rash_asciirash_v1_0.debug_packet = {}

-- Size: Debug Packet
nasdaq_nsmequities_rash_asciirash_v1_0.debug_packet.size =
  nasdaq_nsmequities_rash_asciirash_v1_0.text.size

-- Display: Debug Packet
nasdaq_nsmequities_rash_asciirash_v1_0.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
nasdaq_nsmequities_rash_asciirash_v1_0.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Text: 1 Byte Ascii String
  index, text = nasdaq_nsmequities_rash_asciirash_v1_0.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Debug Packet
nasdaq_nsmequities_rash_asciirash_v1_0.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.debug_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

nasdaq_nsmequities_rash_asciirash_v1_0.server_payload = {}

-- Dispatch: Server Payload
nasdaq_nsmequities_rash_asciirash_v1_0.server_payload.dispatch = {
  ["+"] = nasdaq_nsmequities_rash_asciirash_v1_0.debug_packet.dissect,
  ["A"] = nasdaq_nsmequities_rash_asciirash_v1_0.login_accepted_packet.dissect,
  ["J"] = nasdaq_nsmequities_rash_asciirash_v1_0.login_rejected_packet.dissect,
  ["S"] = nasdaq_nsmequities_rash_asciirash_v1_0.sequenced_data_packet.dissect,
}

-- Dissect: Server Payload
nasdaq_nsmequities_rash_asciirash_v1_0.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = nasdaq_nsmequities_rash_asciirash_v1_0.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: SoupTcp Packet Header sent by the server

nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_header = {}

-- Size: Server Packet Header
nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_header.size =
  nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_type.size

-- Display: Server Packet Header
nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Server Packet Type: 1 Byte Ascii String Enum with 5 values
  index, server_packet_type = nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.server_packet_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Frame: One SoupTcp packet sent by the server, closed by a line feed

nasdaq_nsmequities_rash_asciirash_v1_0.server_frame = {}

-- Display: Server Frame
nasdaq_nsmequities_rash_asciirash_v1_0.server_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Frame
nasdaq_nsmequities_rash_asciirash_v1_0.server_frame.fields = function(buffer, offset, packet, parent, size_of_server_frame)
  local index = offset

  -- Server Packet Header: Struct of 1 fields
  index, server_packet_header = nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 4 branches
  index = nasdaq_nsmequities_rash_asciirash_v1_0.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  -- Soup Lf: 1 Byte Unsigned Fixed Width Integer Static
  index, soup_lf = nasdaq_nsmequities_rash_asciirash_v1_0.soup_lf.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Frame
nasdaq_nsmequities_rash_asciirash_v1_0.server_frame.dissect = function(buffer, offset, packet, parent, size_of_server_frame)
  local index = offset + size_of_server_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.server_frame, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_nsmequities_rash_asciirash_v1_0.server_frame.fields, bounded, offset, packet, parent, size_of_server_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.undecoded, "Server Frame does not decode within its "..size_of_server_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Frame reads "..(failure - offset).." of its "..size_of_server_frame.." bytes")
    end
    tree.set_len(parent, size_of_server_frame)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.server_frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_nsmequities_rash_asciirash_v1_0.server_frame.fields, bounded, offset, packet, parent, size_of_server_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.undecoded, "Server Frame does not decode within its "..size_of_server_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Frame reads "..(failure - offset).." of its "..size_of_server_frame.." bytes")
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

nasdaq_nsmequities_rash_asciirash_v1_0.server_packet = {}

-- Verify required size of Tcp packet
nasdaq_nsmequities_rash_asciirash_v1_0.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nsmequities_rash_asciirash_v1_0.server_packet_header.size
end

-- Dissect Server Packet
nasdaq_nsmequities_rash_asciirash_v1_0.server_packet.dissect = function(buffer, packet, parent)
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
      index = nasdaq_nsmequities_rash_asciirash_v1_0.server_frame.dissect(frame, index, packet, parent, size_of_server_frame)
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
-- Cancel Order Message: Requests that an order be canceled. A Shares field of zero cancels the
-- entire balance of the order; otherwise Shares is the new intended order size.

nasdaq_nsmequities_rash_asciirash_v1_0.cancel_order_message = {}

-- Size: Cancel Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.cancel_order_message.size =
  nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.shares.size

-- Display: Cancel Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.cancel_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.cancel_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token Client Order Id: Alphanumeric
  index, order_token_client_order_id = nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.dissect(buffer, index, packet, parent)

  -- Shares: Numeric
  index, shares = nasdaq_nsmequities_rash_asciirash_v1_0.shares.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.cancel_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.cancel_order_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.cancel_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.cancel_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.cancel_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Enter Order Message With Cross Functionality: Enters orders in much the same way as the Enter
-- Order Message, with a few additional fields. Notably, the Cross Type Flag allows you to specify
-- that an order begins participation in a cross.

nasdaq_nsmequities_rash_asciirash_v1_0.enter_order_message_with_cross_functionality = {}

-- Size: Enter Order Message With Cross Functionality
nasdaq_nsmequities_rash_asciirash_v1_0.enter_order_message_with_cross_functionality.size =
  nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.side.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.shares_order_qty.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.stock_symbol.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.price.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.time_in_force.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.firm_client_id.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.display.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.min_qty.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.max_floor.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.peg_type.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference_sign.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.discretion_price.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_type.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference_sign.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.capacity_rule_80_a_indicator.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.random_reserve.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.route_dest_exec_broker.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.cust_terminal_id_sender_sub_id.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.inter_market_sweep_eligibility.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.cross_type.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.customer_type.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.reactive_trade_now.size

-- Display: Enter Order Message With Cross Functionality
nasdaq_nsmequities_rash_asciirash_v1_0.enter_order_message_with_cross_functionality.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enter Order Message With Cross Functionality
nasdaq_nsmequities_rash_asciirash_v1_0.enter_order_message_with_cross_functionality.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token Client Order Id: Alphanumeric
  index, order_token_client_order_id = nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_nsmequities_rash_asciirash_v1_0.side.dissect(buffer, index, packet, parent)

  -- Shares Order Qty: Numeric
  index, shares_order_qty = nasdaq_nsmequities_rash_asciirash_v1_0.shares_order_qty.dissect(buffer, index, packet, parent)

  -- Stock Symbol: Alpha
  index, stock_symbol = nasdaq_nsmequities_rash_asciirash_v1_0.stock_symbol.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nsmequities_rash_asciirash_v1_0.price.dissect(buffer, index, packet, parent)

  -- Time In Force: Numeric
  index, time_in_force = nasdaq_nsmequities_rash_asciirash_v1_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Firm Client Id: Alpha
  index, firm_client_id = nasdaq_nsmequities_rash_asciirash_v1_0.firm_client_id.dissect(buffer, index, packet, parent)

  -- Display: Alpha
  index, display = nasdaq_nsmequities_rash_asciirash_v1_0.display.dissect(buffer, index, packet, parent)

  -- Min Qty: Numeric
  index, min_qty = nasdaq_nsmequities_rash_asciirash_v1_0.min_qty.dissect(buffer, index, packet, parent)

  -- Max Floor: Numeric
  index, max_floor = nasdaq_nsmequities_rash_asciirash_v1_0.max_floor.dissect(buffer, index, packet, parent)

  -- Peg Type: Alpha
  index, peg_type = nasdaq_nsmequities_rash_asciirash_v1_0.peg_type.dissect(buffer, index, packet, parent)

  -- Peg Difference Sign: Alpha
  index, peg_difference_sign = nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference_sign.dissect(buffer, index, packet, parent)

  -- Peg Difference: Price
  index, peg_difference = nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference.dissect(buffer, index, packet, parent)

  -- Discretion Price: Price
  index, discretion_price = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_price.dissect(buffer, index, packet, parent)

  -- Discretion Peg Type: Alpha
  index, discretion_peg_type = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_type.dissect(buffer, index, packet, parent)

  -- Discretion Peg Difference Sign: Alpha
  index, discretion_peg_difference_sign = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference_sign.dissect(buffer, index, packet, parent)

  -- Discretion Peg Difference: Price
  index, discretion_peg_difference = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference.dissect(buffer, index, packet, parent)

  -- Capacity Rule 80 A Indicator: Alpha
  index, capacity_rule_80_a_indicator = nasdaq_nsmequities_rash_asciirash_v1_0.capacity_rule_80_a_indicator.dissect(buffer, index, packet, parent)

  -- Random Reserve: Numeric
  index, random_reserve = nasdaq_nsmequities_rash_asciirash_v1_0.random_reserve.dissect(buffer, index, packet, parent)

  -- Route Dest Exec Broker: Alpha
  index, route_dest_exec_broker = nasdaq_nsmequities_rash_asciirash_v1_0.route_dest_exec_broker.dissect(buffer, index, packet, parent)

  -- Cust Terminal Id Sender Sub Id: Alphanumeric
  index, cust_terminal_id_sender_sub_id = nasdaq_nsmequities_rash_asciirash_v1_0.cust_terminal_id_sender_sub_id.dissect(buffer, index, packet, parent)

  -- Inter Market Sweep Eligibility: Alpha
  index, inter_market_sweep_eligibility = nasdaq_nsmequities_rash_asciirash_v1_0.inter_market_sweep_eligibility.dissect(buffer, index, packet, parent)

  -- Cross Type: Alpha
  index, cross_type = nasdaq_nsmequities_rash_asciirash_v1_0.cross_type.dissect(buffer, index, packet, parent)

  -- Customer Type: Alpha
  index, customer_type = nasdaq_nsmequities_rash_asciirash_v1_0.customer_type.dissect(buffer, index, packet, parent)

  -- Reactive Trade Now: Alpha
  index, reactive_trade_now = nasdaq_nsmequities_rash_asciirash_v1_0.reactive_trade_now.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Enter Order Message With Cross Functionality
nasdaq_nsmequities_rash_asciirash_v1_0.enter_order_message_with_cross_functionality.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.enter_order_message_with_cross_functionality, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.enter_order_message_with_cross_functionality.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.enter_order_message_with_cross_functionality.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.enter_order_message_with_cross_functionality.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Enter Order Message: The Enter Order Message lets you enter a new order. Each new order must have
-- a Token that is unique to the day and that logical RASH Port account. If you send a valid order,
-- you should receive an Accepted Order Message.

nasdaq_nsmequities_rash_asciirash_v1_0.enter_order_message = {}

-- Size: Enter Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.enter_order_message.size =
  nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.side.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.shares_order_qty.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.stock_symbol.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.price.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.time_in_force.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.firm_client_id.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.display.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.min_qty.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.max_floor.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.peg_type.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference_sign.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.discretion_price.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_type.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference_sign.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.capacity_rule_80_a_indicator.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.random_reserve.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.route_dest_exec_broker.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.cust_terminal_id_sender_sub_id.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.customer_type.size

-- Display: Enter Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.enter_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enter Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.enter_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token Client Order Id: Alphanumeric
  index, order_token_client_order_id = nasdaq_nsmequities_rash_asciirash_v1_0.order_token_client_order_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_nsmequities_rash_asciirash_v1_0.side.dissect(buffer, index, packet, parent)

  -- Shares Order Qty: Numeric
  index, shares_order_qty = nasdaq_nsmequities_rash_asciirash_v1_0.shares_order_qty.dissect(buffer, index, packet, parent)

  -- Stock Symbol: Alpha
  index, stock_symbol = nasdaq_nsmequities_rash_asciirash_v1_0.stock_symbol.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nsmequities_rash_asciirash_v1_0.price.dissect(buffer, index, packet, parent)

  -- Time In Force: Numeric
  index, time_in_force = nasdaq_nsmequities_rash_asciirash_v1_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Firm Client Id: Alpha
  index, firm_client_id = nasdaq_nsmequities_rash_asciirash_v1_0.firm_client_id.dissect(buffer, index, packet, parent)

  -- Display: Alpha
  index, display = nasdaq_nsmequities_rash_asciirash_v1_0.display.dissect(buffer, index, packet, parent)

  -- Min Qty: Numeric
  index, min_qty = nasdaq_nsmequities_rash_asciirash_v1_0.min_qty.dissect(buffer, index, packet, parent)

  -- Max Floor: Numeric
  index, max_floor = nasdaq_nsmequities_rash_asciirash_v1_0.max_floor.dissect(buffer, index, packet, parent)

  -- Peg Type: Alpha
  index, peg_type = nasdaq_nsmequities_rash_asciirash_v1_0.peg_type.dissect(buffer, index, packet, parent)

  -- Peg Difference Sign: Alpha
  index, peg_difference_sign = nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference_sign.dissect(buffer, index, packet, parent)

  -- Peg Difference: Price
  index, peg_difference = nasdaq_nsmequities_rash_asciirash_v1_0.peg_difference.dissect(buffer, index, packet, parent)

  -- Discretion Price: Price
  index, discretion_price = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_price.dissect(buffer, index, packet, parent)

  -- Discretion Peg Type: Alpha
  index, discretion_peg_type = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_type.dissect(buffer, index, packet, parent)

  -- Discretion Peg Difference Sign: Alpha
  index, discretion_peg_difference_sign = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference_sign.dissect(buffer, index, packet, parent)

  -- Discretion Peg Difference: Price
  index, discretion_peg_difference = nasdaq_nsmequities_rash_asciirash_v1_0.discretion_peg_difference.dissect(buffer, index, packet, parent)

  -- Capacity Rule 80 A Indicator: Alpha
  index, capacity_rule_80_a_indicator = nasdaq_nsmequities_rash_asciirash_v1_0.capacity_rule_80_a_indicator.dissect(buffer, index, packet, parent)

  -- Random Reserve: Numeric
  index, random_reserve = nasdaq_nsmequities_rash_asciirash_v1_0.random_reserve.dissect(buffer, index, packet, parent)

  -- Route Dest Exec Broker: Alpha
  index, route_dest_exec_broker = nasdaq_nsmequities_rash_asciirash_v1_0.route_dest_exec_broker.dissect(buffer, index, packet, parent)

  -- Cust Terminal Id Sender Sub Id: Alphanumeric
  index, cust_terminal_id_sender_sub_id = nasdaq_nsmequities_rash_asciirash_v1_0.cust_terminal_id_sender_sub_id.dissect(buffer, index, packet, parent)

  -- Customer Type: Alpha
  index, customer_type = nasdaq_nsmequities_rash_asciirash_v1_0.customer_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Enter Order Message
nasdaq_nsmequities_rash_asciirash_v1_0.enter_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.enter_order_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.enter_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.enter_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.enter_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unsequenced Message: Branch

nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_message = {}

-- Dispatch: Unsequenced Message
nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_message.dispatch = {
  ["O"] = nasdaq_nsmequities_rash_asciirash_v1_0.enter_order_message.dissect,
  ["Q"] = nasdaq_nsmequities_rash_asciirash_v1_0.enter_order_message_with_cross_functionality.dissect,
  ["X"] = nasdaq_nsmequities_rash_asciirash_v1_0.cancel_order_message.dissect,
}

-- Dissect: Unsequenced Message
nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_message.dissect = function(buffer, offset, packet, parent, unsequenced_message_type)
  local dissect = nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_message.dispatch[unsequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server. These messages are not sequenced and
-- may be lost in the event of a socket failure.

nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_data_packet = {}

-- Calculate size of: Unsequenced Data Packet
nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_data_packet.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_message_type.size

  -- Calculate runtime size of Unsequenced Message field
  local unsequenced_message_offset = offset + index
  local unsequenced_message_type = buffer(unsequenced_message_offset - 1, 1):string()
  index = index + nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_message.size(buffer, unsequenced_message_offset, unsequenced_message_type)

  return index
end

-- Display: Unsequenced Data Packet
nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_data_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String Enum with 3 values
  index, unsequenced_message_type = nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Unsequenced Message: Runtime Type with 3 branches
  index = nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_message.dissect(buffer, index, packet, parent, unsequenced_message_type)

  return index
end

-- Dissect: Unsequenced Data Packet
nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.unsequenced_data_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_data_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_data_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_data_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupTcp client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server.

nasdaq_nsmequities_rash_asciirash_v1_0.login_request_packet = {}

-- Size: Login Request Packet
nasdaq_nsmequities_rash_asciirash_v1_0.login_request_packet.size =
  nasdaq_nsmequities_rash_asciirash_v1_0.username.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.password.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.requested_session.size + 
  nasdaq_nsmequities_rash_asciirash_v1_0.requested_sequence_number.size

-- Display: Login Request Packet
nasdaq_nsmequities_rash_asciirash_v1_0.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
nasdaq_nsmequities_rash_asciirash_v1_0.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = nasdaq_nsmequities_rash_asciirash_v1_0.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = nasdaq_nsmequities_rash_asciirash_v1_0.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = nasdaq_nsmequities_rash_asciirash_v1_0.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = nasdaq_nsmequities_rash_asciirash_v1_0.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
nasdaq_nsmequities_rash_asciirash_v1_0.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.login_request_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

nasdaq_nsmequities_rash_asciirash_v1_0.client_payload = {}

-- Dispatch: Client Payload
nasdaq_nsmequities_rash_asciirash_v1_0.client_payload.dispatch = {
  ["+"] = nasdaq_nsmequities_rash_asciirash_v1_0.debug_packet.dissect,
  ["L"] = nasdaq_nsmequities_rash_asciirash_v1_0.login_request_packet.dissect,
  ["U"] = nasdaq_nsmequities_rash_asciirash_v1_0.unsequenced_data_packet.dissect,
}

-- Dissect: Client Payload
nasdaq_nsmequities_rash_asciirash_v1_0.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = nasdaq_nsmequities_rash_asciirash_v1_0.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: SoupTcp Packet Header sent by the client

nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_header = {}

-- Size: Client Packet Header
nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_header.size =
  nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_type.size

-- Display: Client Packet Header
nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.client_packet_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Frame: One SoupTcp packet sent by the client, closed by a line feed

nasdaq_nsmequities_rash_asciirash_v1_0.client_frame = {}

-- Display: Client Frame
nasdaq_nsmequities_rash_asciirash_v1_0.client_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Frame
nasdaq_nsmequities_rash_asciirash_v1_0.client_frame.fields = function(buffer, offset, packet, parent, size_of_client_frame)
  local index = offset

  -- Client Packet Header: Struct of 1 fields
  index, client_packet_header = nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 3 branches
  index = nasdaq_nsmequities_rash_asciirash_v1_0.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  -- Soup Lf: 1 Byte Unsigned Fixed Width Integer Static
  index, soup_lf = nasdaq_nsmequities_rash_asciirash_v1_0.soup_lf.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Frame
nasdaq_nsmequities_rash_asciirash_v1_0.client_frame.dissect = function(buffer, offset, packet, parent, size_of_client_frame)
  local index = offset + size_of_client_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.fields.client_frame, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_nsmequities_rash_asciirash_v1_0.client_frame.fields, bounded, offset, packet, parent, size_of_client_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.undecoded, "Client Frame does not decode within its "..size_of_client_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Frame reads "..(failure - offset).." of its "..size_of_client_frame.." bytes")
    end
    tree.set_len(parent, size_of_client_frame)
    local display = nasdaq_nsmequities_rash_asciirash_v1_0.client_frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_nsmequities_rash_asciirash_v1_0.client_frame.fields, bounded, offset, packet, parent, size_of_client_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.undecoded, "Client Frame does not decode within its "..size_of_client_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_rash_asciirash_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Frame reads "..(failure - offset).." of its "..size_of_client_frame.." bytes")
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

nasdaq_nsmequities_rash_asciirash_v1_0.client_packet = {}

-- Verify required size of Tcp packet
nasdaq_nsmequities_rash_asciirash_v1_0.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nsmequities_rash_asciirash_v1_0.client_packet_header.size
end

-- Dissect Client Packet
nasdaq_nsmequities_rash_asciirash_v1_0.client_packet.dissect = function(buffer, packet, parent)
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
      index = nasdaq_nsmequities_rash_asciirash_v1_0.client_frame.dissect(frame, index, packet, parent, size_of_client_frame)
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
function omi_nasdaq_nsmequities_rash_asciirash_v1_0.init()
end

-- Connection roles for Nasdaq NsmEquities Rash AsciiRash 1.0: Client is the initiator, Server is the acceptor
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
nasdaq_nsmequities_rash_asciirash_v1_0.role = function(packet, buffer)
  if omi_nasdaq_nsmequities_rash_asciirash_v1_0.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nasdaq_nsmequities_rash_asciirash_v1_0.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nasdaq_nsmequities_rash_asciirash_v1_0.prefs.acceptor_port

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
    if buffer ~= nil and not nasdaq_nsmequities_rash_asciirash_v1_0.client_packet.fingerprint(buffer) and nasdaq_nsmequities_rash_asciirash_v1_0.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_nasdaq_nsmequities_rash_asciirash_v1_0.prefs.swap_sides then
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
nasdaq_nsmequities_rash_asciirash_v1_0.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nasdaq NsmEquities Rash AsciiRash 1.0
function omi_nasdaq_nsmequities_rash_asciirash_v1_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_nsmequities_rash_asciirash_v1_0.name

  local role = nasdaq_nsmequities_rash_asciirash_v1_0.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0, buffer(), omi_nasdaq_nsmequities_rash_asciirash_v1_0.description, "("..buffer:len().." Bytes)")
    return nasdaq_nsmequities_rash_asciirash_v1_0.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_nsmequities_rash_asciirash_v1_0, buffer(), omi_nasdaq_nsmequities_rash_asciirash_v1_0.description, "("..buffer:len().." Bytes)")
  return nasdaq_nsmequities_rash_asciirash_v1_0.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nasdaq_nsmequities_rash_asciirash_v1_0.client_packet.fingerprint = function(buffer)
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

  -- Unsequenced Data Packet: carries the application messages, which tell this protocol from others sharing the session framing
  if client_packet_type == "U" then
    if buffer:len() < 2 then
      return false
    end

    local unsequenced_message_type = buffer(1, 1):string()

    -- Enter Order Message
    if unsequenced_message_type == "O" then
      return true
    end

    -- Enter Order Message With Cross Functionality
    if unsequenced_message_type == "Q" then
      return true
    end

    -- Cancel Order Message
    if unsequenced_message_type == "X" then
      return true
    end

    return false
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
nasdaq_nsmequities_rash_asciirash_v1_0.server_packet.fingerprint = function(buffer)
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
    if buffer:len() < 10 then
      return false
    end

    local sequenced_message_type = buffer(9, 1):string()

    -- System Event Message
    if sequenced_message_type == "S" then
      return true
    end

    -- Accepted Order Message
    if sequenced_message_type == "A" then
      return true
    end

    -- Accepted Order Message With Cross Functionality
    if sequenced_message_type == "R" then
      return true
    end

    -- Canceled Order Message
    if sequenced_message_type == "C" then
      return true
    end

    -- Rejected Order Message
    if sequenced_message_type == "J" then
      return true
    end

    -- Executed Order Message
    if sequenced_message_type == "E" then
      return true
    end

    -- Broken Trade Message
    if sequenced_message_type == "B" then
      return true
    end

    -- Executed With Reference Price Message
    if sequenced_message_type == "G" then
      return true
    end

    -- Trade Correction Message
    if sequenced_message_type == "F" then
      return true
    end

    return false
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NsmEquities Rash AsciiRash 1.0 (Tcp)
local function omi_nasdaq_nsmequities_rash_asciirash_v1_0_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nsmequities_rash_asciirash_v1_0.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nasdaq_nsmequities_rash_asciirash_v1_0.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nsmequities_rash_asciirash_v1_0
  omi_nasdaq_nsmequities_rash_asciirash_v1_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NsmEquities Rash AsciiRash 1.0 (Tcp)
local function omi_nasdaq_nsmequities_rash_asciirash_v1_0_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nsmequities_rash_asciirash_v1_0.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nasdaq_nsmequities_rash_asciirash_v1_0.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nsmequities_rash_asciirash_v1_0
  omi_nasdaq_nsmequities_rash_asciirash_v1_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NsmEquities Rash AsciiRash 1.0 (Tcp): apply the heuristic of the sender's connection role
local function omi_nasdaq_nsmequities_rash_asciirash_v1_0_tcp_heuristic(buffer, packet, parent)
  local role = nasdaq_nsmequities_rash_asciirash_v1_0.role(packet)
  local initiator = omi_nasdaq_nsmequities_rash_asciirash_v1_0_tcp_initiator_heuristic
  local acceptor = omi_nasdaq_nsmequities_rash_asciirash_v1_0_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nasdaq_nsmequities_rash_asciirash_v1_0.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nasdaq_nsmequities_rash_asciirash_v1_0.swap(packet)

  return false
end

-- Register Heuristics for Nasdaq NsmEquities Rash AsciiRash 1.0
omi_nasdaq_nsmequities_rash_asciirash_v1_0:register_heuristic("tcp", omi_nasdaq_nsmequities_rash_asciirash_v1_0_tcp_heuristic)

-- Register Nasdaq NsmEquities Rash AsciiRash 1.0 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_nsmequities_rash_asciirash_v1_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 1.0
--   Date: Wednesday, March 11, 2020
--   Specification: rash.pdf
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
