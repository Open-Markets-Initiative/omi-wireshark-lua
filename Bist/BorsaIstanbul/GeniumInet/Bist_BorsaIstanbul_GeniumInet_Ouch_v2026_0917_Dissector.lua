-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Bist BorsaIstanbul GeniumInet Ouch 2026.0917 Protocol
local omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917 = Proto("Omi.Bist.BorsaIstanbul.GeniumInet.Ouch.v2026.0917", "Bist BorsaIstanbul GeniumInet Ouch 2026.0917")

-- Protocol table
local bist_borsaistanbul_geniuminet_ouch_v2026_0917 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Bist BorsaIstanbul GeniumInet Ouch 2026.0917 Fields
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.accepted_session = ProtoField.new("Accepted Session", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.bid_price = ProtoField.new("Bid Price", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.bidprice", ftypes.INT32, nil, nil, nil, "Bid price. Number of decimals and allowed tick steps are given by the Order book Directory message in ITCH")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.bid_size = ProtoField.new("Bid Size", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.bidsize", ftypes.UINT64, nil, nil, nil, "Bid quantity")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.client_account = ProtoField.new("Client Account", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.clientaccount", ftypes.STRING, nil, nil, nil, "Pass-thru field. Mandatory for Fund orders (Agency/Fund Code). Account Info should use this field for the derivatives market")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.client_category = ProtoField.new("Client Category", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.clientcategory", ftypes.UINT8, nil, nil, nil, "Type of client. Not used by the derivatives market")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.client_packet_type = ProtoField.new("Packet Type", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.customer_info = ProtoField.new("Customer Info", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.customerinfo", ftypes.STRING, nil, nil, nil, "Pass-thru client reference field. Non-printable ASCII characters should not exist in this field")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.debug_text = ProtoField.new("Debug Text", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.display_quantity = ProtoField.new("Display Quantity", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.displayquantity", ftypes.UINT64, nil, nil, nil, "Display quantity if reserved order, otherwise set to zero (0)")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.exchange_info_alpha_16 = ProtoField.new("Exchange Info Alpha 16", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.exchangeinfoalpha16", ftypes.STRING, nil, nil, nil, "Client account number")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.exchange_info_alpha_32 = ProtoField.new("Exchange Info Alpha 32", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.exchangeinfoalpha32", ftypes.STRING, nil, nil, nil, "Client account number. Only the first 16 bytes are used. Account Info should use this field for the equity market")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.existing_order_token = ProtoField.new("Existing Order Token", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.existingordertoken", ftypes.STRING, nil, nil, nil, "Should be the Order Token from the original Enter Order, not from any intermediate replaces")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.match_id = ProtoField.new("Match Id", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.matchid", ftypes.BYTES, nil, nil, nil, "Backend-generated identifier, unique per trade message")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.nanoseconds_utc = ProtoField.new("Nanoseconds", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.nanoseconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "UNIX time (number of nanoseconds since 1970-01-01 00:00:00 UTC)")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.nanoseconds = ProtoField.new("Nanoseconds", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.nanoseconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "UNIX time (number of nanoseconds since 1970-01-01 00:00:00 UTC)")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.no_quote_entries = ProtoField.new("No Quote Entries", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.noquoteentries", ftypes.UINT16, nil, nil, nil, "Number of double-sided quotes in the following QuoteSet repeating group. Currently restricted to a maximum of 5")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.off_hours = ProtoField.new("Off Hours", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.offhours", ftypes.UINT8, nil, nil, nil, "Off-hours indicator. Used by the derivatives market")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.offer_price = ProtoField.new("Offer Price", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.offerprice", ftypes.INT32, nil, nil, nil, "Offer price. Number of decimals and allowed tick steps are given by the Order book Directory message in ITCH")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.offer_size = ProtoField.new("Offer Size", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.offersize", ftypes.UINT64, nil, nil, nil, "Offer quantity")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.open_close = ProtoField.new("Open Close", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.openclose", ftypes.UINT8, nil, nil, nil, "Position update for the account")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.order_book_id = ProtoField.new("Order Book Id", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.orderbookid", ftypes.UINT32, nil, nil, nil, "Order book identifier")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.order_id = ProtoField.new("Order Id", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.orderid", ftypes.UINT64, nil, nil, nil, "The identifier assigned to the order by the system")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.order_state = ProtoField.new("Order State", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.orderstate", ftypes.UINT8)
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.order_token = ProtoField.new("Order Token", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.ordertoken", ftypes.STRING, nil, nil, nil, "Client-generated order identifier")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.packet_length = ProtoField.new("Packet Length", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.password = ProtoField.new("Password", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.pre_trade_quantity = ProtoField.new("Pre Trade Quantity", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.pretradequantity", ftypes.UINT64, nil, nil, nil, "Pre-trade quantity")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.previous_order_token = ProtoField.new("Previous Order Token", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.previousordertoken", ftypes.STRING, nil, nil, nil, "Order token of the order that was replaced")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.price = ProtoField.new("Price", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.price", ftypes.INT32, nil, nil, nil, "Signed integer price. Number of decimals and allowed tick steps are given by the Order book Directory message in ITCH")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.quantity = ProtoField.new("Quantity", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.quantity", ftypes.UINT64, nil, nil, nil, "Order quantity. Must be a multiple of the Round Lot Size for the order book")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.quote_set = ProtoField.new("Quote Set", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.quoteset", ftypes.STRING, nil, nil, nil, "One double-sided quote entry in a repeating Mass Quote QuoteSet group. Repeats No Quote Entries times, up to a maximum of 5, within the containing Mass Quote message.")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.quote_side = ProtoField.new("Quote Side", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.quoteside", ftypes.STRING, nil, nil, nil, "Side of the acknowledged quote")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.quote_status = ProtoField.new("Quote Status", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.quotestatus", ftypes.UINT32, nil, nil, nil, "Identifies the status of the mass quote acknowledgement")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.reason = ProtoField.new("Reason", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.reason", ftypes.UINT8, nil, nil, nil, "System change reason code for the cancellation")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.reject_code = ProtoField.new("Reject Code", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.rejectcode", ftypes.INT32, nil, nil, nil, "Backend error code. See System Error Messages Reference for more information")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.replace_open_close = ProtoField.new("Replace Open Close", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.replaceopenclose", ftypes.UINT8, nil, nil, nil, "Position update for the account")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.replacement_order_token = ProtoField.new("Replacement Order Token", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.replacementordertoken", ftypes.STRING, nil, nil, nil, "Client-generated replacement order identifier. Must not be a token previously used in Enter Order or Replace Order transactions")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.requested_session = ProtoField.new("Requested Session", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.reserved_numeric_unsigned_16 = ProtoField.new("Reserved Numeric Unsigned 16", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.reservednumericunsigned16", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.reserved_numeric_unsigned_2 = ProtoField.new("Reserved Numeric Unsigned 2", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.reservednumericunsigned2", ftypes.UINT16, nil, nil, nil, "Reserved for future use")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.reserved_numeric_unsigned_8 = ProtoField.new("Reserved Numeric Unsigned 8", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.reservednumericunsigned8", ftypes.UINT64, nil, nil, nil, "Reserved for future use")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.server_packet_type = ProtoField.new("Packet Type", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.side = ProtoField.new("Side", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.side", ftypes.STRING, nil, nil, nil, "Order side")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.smp_id = ProtoField.new("Smp Id", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.smpid", ftypes.STRING, nil, nil, nil, "Defines that the order is eligible for self-match prevention. For SMP Level 1, assigned by member; for SMP Level 2, assigned by the exchange")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.smp_level = ProtoField.new("Smp Level", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.smplevel", ftypes.UINT8, nil, nil, nil, "Indicates the scope of self-match prevention")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.smp_method = ProtoField.new("Smp Method", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.smpmethod", ftypes.UINT8, nil, nil, nil, "Indicates the action that should be undertaken by the trading system in case of a potential self-match")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.time_in_force = ProtoField.new("Time In Force", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.timeinforce", ftypes.UINT8)
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.trade_price = ProtoField.new("Trade Price", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.tradeprice", ftypes.INT32, nil, nil, nil, "Signed integer trade price. Number of decimals is given by the Order book Directory message in ITCH")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.traded_quantity = ProtoField.new("Traded Quantity", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.tradedquantity", ftypes.UINT64, nil, nil, nil, "Quantity executed in this trade")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.username = ProtoField.new("Username", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.username", ftypes.STRING, nil, nil, nil, "Session username")

-- Bist BorsaIstanbul GeniumInet Ouch 2026.0917 Framing
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.client_packet = ProtoField.new("Packet", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.client_packet_header = ProtoField.new("Packet Header", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.server_packet = ProtoField.new("Packet", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.server_packet_header = ProtoField.new("Packet Header", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Bist BorsaIstanbul GeniumInet 2026.0917 Application Messages
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.cancel_by_order_id = ProtoField.new("Cancel By Order Id", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.cancelbyorderid", ftypes.STRING, nil, nil, nil, "Cancels any order in the book, regardless of which session it was inserted over, using the system-generated Order ID. The response to a successful Cancel by Order Id is an Order Canceled message. Failed requests are rejected with the Order Rejected message.")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.cancel_order = ProtoField.new("Cancel Order", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.cancelorder", ftypes.STRING, nil, nil, nil, "Cancels an existing order entered via OUCH. Partial cancels are not supported; use Replace Order to modify an existing order. The response to a successful Cancel Order is an Order Canceled message. Failed Cancel Order messages are rejected with the Order Rejected message.")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.enter_order = ProtoField.new("Enter Order", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.enterorder", ftypes.STRING, nil, nil, nil, "Enters a new order into the system. The response to a successful Enter Order is an Order Accepted message. If the order is rejected, the Order Rejected message will be returned.")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.mass_quote = ProtoField.new("Mass Quote", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.massquote", ftypes.STRING, nil, nil, nil, "Used by market makers to send two-sided quotes into a market. Allows submission of multiple quotes (currently restricted to 5) in a single message. Quotes for different securities must belong to the same partition. One quote (two-sided) per participant per instrument is allowed. Quotes can be replaced or cancelled by sending a new Mass Quote for the same instrument(s).")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.mass_quote_acknowledgement = ProtoField.new("Mass Quote Acknowledgement", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.massquoteacknowledgement", ftypes.STRING, nil, nil, nil, "A positive response to a Mass Quote message. Every quote in a mass quote message must be responded to with an individual message (Mass Quote Acknowledgement or Mass Quote Rejection). If the individual quote in mass quote is accepted, the system sends two Mass Quote Acknowledgement messages, for bid and offer side.")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.mass_quote_rejection = ProtoField.new("Mass Quote Rejection", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.massquoterejection", ftypes.STRING, nil, nil, nil, "A negative response to a Mass Quote message. If an individual quote in the mass quote is rejected, a single Mass Quote Rejection is sent for that quote with the Order Book Id populated. If all quotes in the mass quote message are rejected, only one Mass Quote Rejection is sent for the whole request, without an Order Book Id.")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.order_accepted = ProtoField.new("Order Accepted", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.orderaccepted", ftypes.STRING, nil, nil, nil, "Acknowledges the receipt and acceptance of a valid Enter Order message. The data fields from the Enter Order message are echoed back, though accepted values may differ from entered values for some fields. Accepted messages are guaranteed to come before any Executed or Canceled messages for an order.")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.order_canceled = ProtoField.new("Order Canceled", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.ordercanceled", ftypes.STRING, nil, nil, nil, "Informs that an order has been canceled. This could be acknowledging a Cancel Order message, or the result of system cancellation. Order Canceled messages are sent when orders are suspended due to connection loss; more than one Order Canceled message may be received for the same order.")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.order_executed = ProtoField.new("Order Executed", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.orderexecuted", ftypes.STRING, nil, nil, nil, "Returned when a partial or full fill occurs. In case of a combination order fill, one Order Executed message will be received per leg.")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.order_rejected = ProtoField.new("Order Rejected", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.orderrejected", ftypes.STRING, nil, nil, nil, "Used to reject Enter Order messages, Cancel Order messages, and Replace Order messages.")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.order_replaced = ProtoField.new("Order Replaced", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.orderreplaced", ftypes.STRING, nil, nil, nil, "Acknowledges the receipt and acceptance of a valid Replace Order message. The data fields from the Replace Order message are echoed back, though accepted values may differ from entered values for some fields. Uses the Order State field to denote that a replace was accepted and then automatically canceled when the Order State is Not on book.")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.replace_order = ProtoField.new("Replace Order", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.replaceorder", ftypes.STRING, nil, nil, nil, "Modifies an existing order entered via OUCH. The response is an Order Replaced message if the modification was successful, or an Order Rejected message if the replace failed.")

-- Bist BorsaIstanbul GeniumInet 2026.0917 Session Messages
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.clientheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.debug_packet = ProtoField.new("Debug Packet", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.end_of_session = ProtoField.new("End Of Session", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.endofsession", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.login_request_packet = ProtoField.new("Login Request Packet", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.logout_request = ProtoField.new("Logout Request", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.logoutrequest", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.serverheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Bist BorsaIstanbul GeniumInet Ouch 2026.0917 Generated Fields
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.quote_set_index = ProtoField.new("Quote Set Index", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.quotesetindex", ftypes.UINT16)
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "bist.borsaistanbul.geniuminet.ouch.v2026.0917.sequenceddatapacketsequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.experts.not_a_number = ProtoExpert.new("bist.borsaistanbul.geniuminet.ouch.v2026.0917.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.experts.undecoded = ProtoExpert.new("bist.borsaistanbul.geniuminet.ouch.v2026.0917.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.experts.trailing_bytes = ProtoExpert.new("bist.borsaistanbul.geniuminet.ouch.v2026.0917.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.experts.packet_length_too_small = ProtoExpert.new("bist.borsaistanbul.geniuminet.ouch.v2026.0917.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Bist BorsaIstanbul GeniumInet Ouch 2026.0917 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
bist_borsaistanbul_geniuminet_ouch_v2026_0917.timestamp_format = 3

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

-- Bist BorsaIstanbul GeniumInet Ouch 2026.0917 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.repeating_groups = true
show.indexes = true
show.sequences = true

-- Register Bist BorsaIstanbul GeniumInet Ouch 2026.0917 Show Options
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_application_messages then
    show.application_messages = omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_application_messages
  end
  if show.headers ~= omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_headers then
    show.headers = omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_headers
  end
  if show.repeating_groups ~= omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_repeating_groups then
    show.repeating_groups = omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_repeating_groups
  end
  if show.session_messages ~= omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_session_messages then
    show.session_messages = omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_session_messages
  end
  if show.structs ~= omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_structs then
    show.structs = omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_structs
  end
  if show.indexes ~= omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_indexes then
    show.indexes = omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_indexes
  end
  if show.sequences ~= omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_sequences then
    show.sequences = omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.show_sequences
  end
  if bist_borsaistanbul_geniuminet_ouch_v2026_0917.timestamp_format ~= omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.timestamp_format then
    bist_borsaistanbul_geniuminet_ouch_v2026_0917.timestamp_format = omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.timestamp_format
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
bist_borsaistanbul_geniuminet_ouch_v2026_0917.conversation = {}
bist_borsaistanbul_geniuminet_ouch_v2026_0917.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
bist_borsaistanbul_geniuminet_ouch_v2026_0917.stream_frame = nil
bist_borsaistanbul_geniuminet_ouch_v2026_0917.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
bist_borsaistanbul_geniuminet_ouch_v2026_0917.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
bist_borsaistanbul_geniuminet_ouch_v2026_0917.conversation.data = function(packet)
  local key = bist_borsaistanbul_geniuminet_ouch_v2026_0917.conversation.key(packet)
  local data = bist_borsaistanbul_geniuminet_ouch_v2026_0917.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    bist_borsaistanbul_geniuminet_ouch_v2026_0917.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
bist_borsaistanbul_geniuminet_ouch_v2026_0917.conversation.current = nil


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
-- Bist BorsaIstanbul GeniumInet Ouch 2026.0917 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

bist_borsaistanbul_geniuminet_ouch_v2026_0917.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
bist_borsaistanbul_geniuminet_ouch_v2026_0917.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
bist_borsaistanbul_geniuminet_ouch_v2026_0917.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
bist_borsaistanbul_geniuminet_ouch_v2026_0917.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

bist_borsaistanbul_geniuminet_ouch_v2026_0917.accepted_session = {}

-- Size: Accepted Session
bist_borsaistanbul_geniuminet_ouch_v2026_0917.accepted_session.size = 10

-- Display: Accepted Session
bist_borsaistanbul_geniuminet_ouch_v2026_0917.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
bist_borsaistanbul_geniuminet_ouch_v2026_0917.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price: Bid price. Number of decimals and allowed tick steps are given by the Order book
-- Directory message in ITCH

bist_borsaistanbul_geniuminet_ouch_v2026_0917.bid_price = {}

-- Size: Bid Price
bist_borsaistanbul_geniuminet_ouch_v2026_0917.bid_price.size = 4

-- Parse: Bid Price
bist_borsaistanbul_geniuminet_ouch_v2026_0917.bid_price.parse = TvbRange.int

-- Display: Bid Price
bist_borsaistanbul_geniuminet_ouch_v2026_0917.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Dissect: Bid Price
bist_borsaistanbul_geniuminet_ouch_v2026_0917.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.bid_price.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.bid_price.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size: Bid quantity

bist_borsaistanbul_geniuminet_ouch_v2026_0917.bid_size = {}

-- Size: Bid Size
bist_borsaistanbul_geniuminet_ouch_v2026_0917.bid_size.size = 8

-- Parse: Bid Size
bist_borsaistanbul_geniuminet_ouch_v2026_0917.bid_size.parse = TvbRange.uint64

-- Display: Bid Size
bist_borsaistanbul_geniuminet_ouch_v2026_0917.bid_size.display = function(value)
  return "Bid Size: "..value
end

-- Dissect: Bid Size
bist_borsaistanbul_geniuminet_ouch_v2026_0917.bid_size.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.bid_size.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.bid_size.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Account: Pass-thru field. Mandatory for Fund orders (Agency/Fund Code). Account Info
-- should use this field for the derivatives market

bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_account = {}

-- Size: Client Account
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_account.size = 16

-- Display: Client Account
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_account.display = function(value)
  return "Client Account: "..value
end

-- Dissect: Client Account
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_account.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_account.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_9))
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.client_account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Category: Type of client. Not used by the derivatives market

bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category = {}

-- Size: Client Category
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.size = 1

-- Parse: Client Category
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.parse = TvbRange.uint

-- Display: Client Category
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.labels = {
  [1] = "Client Category: Client (1)",
  [2] = "Client Category: House (2)",
  [7] = "Client Category: Fund (7)",
  [9] = "Client Category: Investment Trust (9)",
  [10] = "Client Category: Primary Dealer Govt (10)",
  [11] = "Client Category: Primary Dealer Corp (11)",
  [12] = "Client Category: Portfolio Mgmt Company (12)",
}

bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.display = function(value)
  return bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.labels[value] or "Client Category: Unknown("..value..")"
end

-- Dissect: Client Category
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.client_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type sent by the client

bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_type = {}

-- Size: Client Packet Type
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_type.size = 1

-- Parse: Client Packet Type
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_type.display = function(value)
  return bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_type.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_type.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Info: Pass-thru client reference field. Non-printable ASCII characters should not exist
-- in this field

bist_borsaistanbul_geniuminet_ouch_v2026_0917.customer_info = {}

-- Size: Customer Info
bist_borsaistanbul_geniuminet_ouch_v2026_0917.customer_info.size = 15

-- Display: Customer Info
bist_borsaistanbul_geniuminet_ouch_v2026_0917.customer_info.display = function(value)
  return "Customer Info: "..value
end

-- Dissect: Customer Info
bist_borsaistanbul_geniuminet_ouch_v2026_0917.customer_info.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.customer_info.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_9))
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.customer_info.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.customer_info, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debug Text: Free form human readable text

bist_borsaistanbul_geniuminet_ouch_v2026_0917.debug_text = {}

-- Display: Debug Text
bist_borsaistanbul_geniuminet_ouch_v2026_0917.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
bist_borsaistanbul_geniuminet_ouch_v2026_0917.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.debug_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Display Quantity: Display quantity if reserved order, otherwise set to zero (0)

bist_borsaistanbul_geniuminet_ouch_v2026_0917.display_quantity = {}

-- Size: Display Quantity
bist_borsaistanbul_geniuminet_ouch_v2026_0917.display_quantity.size = 8

-- Parse: Display Quantity
bist_borsaistanbul_geniuminet_ouch_v2026_0917.display_quantity.parse = TvbRange.uint64

-- Display: Display Quantity
bist_borsaistanbul_geniuminet_ouch_v2026_0917.display_quantity.display = function(value)
  return "Display Quantity: "..value
end

-- Dissect: Display Quantity
bist_borsaistanbul_geniuminet_ouch_v2026_0917.display_quantity.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.display_quantity.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.display_quantity.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.display_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.display_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exchange Info Alpha 16: Client account number

bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_16 = {}

-- Size: Exchange Info Alpha 16
bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_16.size = 16

-- Display: Exchange Info Alpha 16
bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_16.display = function(value)
  return "Exchange Info Alpha 16: "..value
end

-- Dissect: Exchange Info Alpha 16
bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_16.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_16.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_9))
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.exchange_info_alpha_16, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exchange Info Alpha 32: Client account number. Only the first 16 bytes are used. Account Info
-- should use this field for the equity market

bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_32 = {}

-- Size: Exchange Info Alpha 32
bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_32.size = 32

-- Display: Exchange Info Alpha 32
bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_32.display = function(value)
  return "Exchange Info Alpha 32: "..value
end

-- Dissect: Exchange Info Alpha 32
bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_32.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_32.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_9))
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_32.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.exchange_info_alpha_32, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Existing Order Token: Should be the Order Token from the original Enter Order, not from any
-- intermediate replaces

bist_borsaistanbul_geniuminet_ouch_v2026_0917.existing_order_token = {}

-- Size: Existing Order Token
bist_borsaistanbul_geniuminet_ouch_v2026_0917.existing_order_token.size = 14

-- Display: Existing Order Token
bist_borsaistanbul_geniuminet_ouch_v2026_0917.existing_order_token.display = function(value)
  return "Existing Order Token: "..value
end

-- Dissect: Existing Order Token
bist_borsaistanbul_geniuminet_ouch_v2026_0917.existing_order_token.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.existing_order_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_9))
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.existing_order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.existing_order_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Id: Backend-generated identifier, unique per trade message

bist_borsaistanbul_geniuminet_ouch_v2026_0917.match_id = {}

-- Size: Match Id
bist_borsaistanbul_geniuminet_ouch_v2026_0917.match_id.size = 12

-- Parse: Match Id
bist_borsaistanbul_geniuminet_ouch_v2026_0917.match_id.parse = TvbRange.bytes

-- Display: Match Id
bist_borsaistanbul_geniuminet_ouch_v2026_0917.match_id.display = function(value)
  return "Match Id: "..value
end

-- Dissect: Match Id
bist_borsaistanbul_geniuminet_ouch_v2026_0917.match_id.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.match_id.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.match_id.parse(range):tohex(false, " ")
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.match_id, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: UNIX time (number of nanoseconds since 1970-01-01 00:00:00 UTC)

bist_borsaistanbul_geniuminet_ouch_v2026_0917.nanoseconds = {}

-- Size: Nanoseconds
bist_borsaistanbul_geniuminet_ouch_v2026_0917.nanoseconds.size = 8

-- Parse: Nanoseconds
bist_borsaistanbul_geniuminet_ouch_v2026_0917.nanoseconds.parse = TvbRange.uint64

-- Dissect: Nanoseconds
bist_borsaistanbul_geniuminet_ouch_v2026_0917.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.nanoseconds.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.nanoseconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.nanoseconds
  if bist_borsaistanbul_geniuminet_ouch_v2026_0917.timestamp_format == 3 then field = omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.nanoseconds_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- No Quote Entries: Number of double-sided quotes in the following QuoteSet repeating group.
-- Currently restricted to a maximum of 5

bist_borsaistanbul_geniuminet_ouch_v2026_0917.no_quote_entries = {}

-- Size: No Quote Entries
bist_borsaistanbul_geniuminet_ouch_v2026_0917.no_quote_entries.size = 2

-- Parse: No Quote Entries
bist_borsaistanbul_geniuminet_ouch_v2026_0917.no_quote_entries.parse = TvbRange.uint

-- Display: No Quote Entries
bist_borsaistanbul_geniuminet_ouch_v2026_0917.no_quote_entries.display = function(value)
  return "No Quote Entries: "..value
end

-- Dissect: No Quote Entries
bist_borsaistanbul_geniuminet_ouch_v2026_0917.no_quote_entries.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.no_quote_entries.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.no_quote_entries.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.no_quote_entries.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.no_quote_entries, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Off Hours: Off-hours indicator. Used by the derivatives market

bist_borsaistanbul_geniuminet_ouch_v2026_0917.off_hours = {}

-- Size: Off Hours
bist_borsaistanbul_geniuminet_ouch_v2026_0917.off_hours.size = 1

-- Parse: Off Hours
bist_borsaistanbul_geniuminet_ouch_v2026_0917.off_hours.parse = TvbRange.uint

-- Display: Off Hours
bist_borsaistanbul_geniuminet_ouch_v2026_0917.off_hours.labels = {
  [0] = "Off Hours: Normal Hours (0)",
  [1] = "Off Hours: Off Hour Orders (1)",
}

bist_borsaistanbul_geniuminet_ouch_v2026_0917.off_hours.display = function(value)
  return bist_borsaistanbul_geniuminet_ouch_v2026_0917.off_hours.labels[value] or "Off Hours: Unknown("..value..")"
end

-- Dissect: Off Hours
bist_borsaistanbul_geniuminet_ouch_v2026_0917.off_hours.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.off_hours.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.off_hours.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.off_hours.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.off_hours, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price: Offer price. Number of decimals and allowed tick steps are given by the Order book
-- Directory message in ITCH

bist_borsaistanbul_geniuminet_ouch_v2026_0917.offer_price = {}

-- Size: Offer Price
bist_borsaistanbul_geniuminet_ouch_v2026_0917.offer_price.size = 4

-- Parse: Offer Price
bist_borsaistanbul_geniuminet_ouch_v2026_0917.offer_price.parse = TvbRange.int

-- Display: Offer Price
bist_borsaistanbul_geniuminet_ouch_v2026_0917.offer_price.display = function(value)
  return "Offer Price: "..value
end

-- Dissect: Offer Price
bist_borsaistanbul_geniuminet_ouch_v2026_0917.offer_price.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.offer_price.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.offer_price.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size: Offer quantity

bist_borsaistanbul_geniuminet_ouch_v2026_0917.offer_size = {}

-- Size: Offer Size
bist_borsaistanbul_geniuminet_ouch_v2026_0917.offer_size.size = 8

-- Parse: Offer Size
bist_borsaistanbul_geniuminet_ouch_v2026_0917.offer_size.parse = TvbRange.uint64

-- Display: Offer Size
bist_borsaistanbul_geniuminet_ouch_v2026_0917.offer_size.display = function(value)
  return "Offer Size: "..value
end

-- Dissect: Offer Size
bist_borsaistanbul_geniuminet_ouch_v2026_0917.offer_size.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.offer_size.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.offer_size.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Close: Position update for the account

bist_borsaistanbul_geniuminet_ouch_v2026_0917.open_close = {}

-- Size: Open Close
bist_borsaistanbul_geniuminet_ouch_v2026_0917.open_close.size = 1

-- Parse: Open Close
bist_borsaistanbul_geniuminet_ouch_v2026_0917.open_close.parse = TvbRange.uint

-- Display: Open Close
bist_borsaistanbul_geniuminet_ouch_v2026_0917.open_close.labels = {
  [0] = "Open Close: Default (0)",
  [1] = "Open Close: Open (1)",
  [2] = "Open Close: Close Net (2)",
}

bist_borsaistanbul_geniuminet_ouch_v2026_0917.open_close.display = function(value)
  return bist_borsaistanbul_geniuminet_ouch_v2026_0917.open_close.labels[value] or "Open Close: Unknown("..value..")"
end

-- Dissect: Open Close
bist_borsaistanbul_geniuminet_ouch_v2026_0917.open_close.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.open_close.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.open_close.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.open_close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.open_close, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Book Id: Order book identifier

bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id = {}

-- Size: Order Book Id
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.size = 4

-- Parse: Order Book Id
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.parse = TvbRange.uint

-- Display: Order Book Id
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.display = function(value)
  return "Order Book Id: "..value
end

-- Dissect: Order Book Id
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.order_book_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: The identifier assigned to the order by the system

bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_id = {}

-- Size: Order Id
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_id.size = 8

-- Parse: Order Id
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_id.parse = TvbRange.uint64

-- Display: Order Id
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_id.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_id.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_id.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order State

bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_state = {}

-- Size: Order State
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_state.size = 1

-- Parse: Order State
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_state.parse = TvbRange.uint

-- Display: Order State
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_state.labels = {
  [1] = "Order State: On Book (1)",
  [2] = "Order State: Not On Book (2)",
  [98] = "Order State: Paused (98)",
  [99] = "Order State: Ouch Order Ownership Lost (99)",
}

bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_state.display = function(value)
  return bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_state.labels[value] or "Order State: Unknown("..value..")"
end

-- Dissect: Order State
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_state.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_state.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_state.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.order_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Token: Client-generated order identifier

bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token = {}

-- Size: Order Token
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.size = 14

-- Display: Order Token
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.display = function(value)
  return "Order Token: "..value
end

-- Dissect: Order Token
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_9))
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.order_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of data message not including this field

bist_borsaistanbul_geniuminet_ouch_v2026_0917.packet_length = {}

-- Size: Packet Length
bist_borsaistanbul_geniuminet_ouch_v2026_0917.packet_length.size = 2

-- Parse: Packet Length
bist_borsaistanbul_geniuminet_ouch_v2026_0917.packet_length.parse = TvbRange.uint

-- Display: Packet Length
bist_borsaistanbul_geniuminet_ouch_v2026_0917.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
bist_borsaistanbul_geniuminet_ouch_v2026_0917.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.packet_length.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.packet_length.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

bist_borsaistanbul_geniuminet_ouch_v2026_0917.password = {}

-- Size: Password
bist_borsaistanbul_geniuminet_ouch_v2026_0917.password.size = 10

-- Display: Password
bist_borsaistanbul_geniuminet_ouch_v2026_0917.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
bist_borsaistanbul_geniuminet_ouch_v2026_0917.password.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pre Trade Quantity: Pre-trade quantity

bist_borsaistanbul_geniuminet_ouch_v2026_0917.pre_trade_quantity = {}

-- Size: Pre Trade Quantity
bist_borsaistanbul_geniuminet_ouch_v2026_0917.pre_trade_quantity.size = 8

-- Parse: Pre Trade Quantity
bist_borsaistanbul_geniuminet_ouch_v2026_0917.pre_trade_quantity.parse = TvbRange.uint64

-- Display: Pre Trade Quantity
bist_borsaistanbul_geniuminet_ouch_v2026_0917.pre_trade_quantity.display = function(value)
  return "Pre Trade Quantity: "..value
end

-- Dissect: Pre Trade Quantity
bist_borsaistanbul_geniuminet_ouch_v2026_0917.pre_trade_quantity.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.pre_trade_quantity.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.pre_trade_quantity.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.pre_trade_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.pre_trade_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Order Token: Order token of the order that was replaced

bist_borsaistanbul_geniuminet_ouch_v2026_0917.previous_order_token = {}

-- Size: Previous Order Token
bist_borsaistanbul_geniuminet_ouch_v2026_0917.previous_order_token.size = 14

-- Display: Previous Order Token
bist_borsaistanbul_geniuminet_ouch_v2026_0917.previous_order_token.display = function(value)
  return "Previous Order Token: "..value
end

-- Dissect: Previous Order Token
bist_borsaistanbul_geniuminet_ouch_v2026_0917.previous_order_token.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.previous_order_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_9))
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.previous_order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.previous_order_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Signed integer price. Number of decimals and allowed tick steps are given by the Order
-- book Directory message in ITCH

bist_borsaistanbul_geniuminet_ouch_v2026_0917.price = {}

-- Size: Price
bist_borsaistanbul_geniuminet_ouch_v2026_0917.price.size = 4

-- Parse: Price
bist_borsaistanbul_geniuminet_ouch_v2026_0917.price.parse = TvbRange.int

-- Display: Price
bist_borsaistanbul_geniuminet_ouch_v2026_0917.price.display = function(value)
  return "Price: "..value
end

-- Dissect: Price
bist_borsaistanbul_geniuminet_ouch_v2026_0917.price.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.price.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.price.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Order quantity. Must be a multiple of the Round Lot Size for the order book

bist_borsaistanbul_geniuminet_ouch_v2026_0917.quantity = {}

-- Size: Quantity
bist_borsaistanbul_geniuminet_ouch_v2026_0917.quantity.size = 8

-- Parse: Quantity
bist_borsaistanbul_geniuminet_ouch_v2026_0917.quantity.parse = TvbRange.uint64

-- Display: Quantity
bist_borsaistanbul_geniuminet_ouch_v2026_0917.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
bist_borsaistanbul_geniuminet_ouch_v2026_0917.quantity.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.quantity.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.quantity.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Side: Side of the acknowledged quote

bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_side = {}

-- Size: Quote Side
bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_side.size = 1

-- Parse: Quote Side
bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_side.parse = TvbRange.string

-- Display: Quote Side
bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_side.labels = {
  ["B"] = "Quote Side: Bid (B)",
  ["S"] = "Quote Side: Offer (S)",
}

bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_side.display = function(value)
  return bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_side.labels[value] or "Quote Side: Unknown("..value..")"
end

-- Dissect: Quote Side
bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_side.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_side.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_side.parse(range, ENC_ISO_8859_9)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.quote_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Status: Identifies the status of the mass quote acknowledgement

bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_status = {}

-- Size: Quote Status
bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_status.size = 4

-- Parse: Quote Status
bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_status.parse = TvbRange.uint

-- Display: Quote Status
bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_status.labels = {
  [0] = "Quote Status: Accept (0)",
  [1] = "Quote Status: Updated (1)",
  [2] = "Quote Status: Canceled (2)",
  [3] = "Quote Status: Unsolicited Update (3)",
  [4] = "Quote Status: Unsolicited Cancel (4)",
  [5] = "Quote Status: Traded (5)",
}

bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_status.display = function(value)
  return bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_status.labels[value] or "Quote Status: Unknown("..value..")"
end

-- Dissect: Quote Status
bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_status.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_status.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_status.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.quote_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: System change reason code for the cancellation

bist_borsaistanbul_geniuminet_ouch_v2026_0917.reason = {}

-- Size: Reason
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reason.size = 1

-- Parse: Reason
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reason.parse = TvbRange.uint

-- Display: Reason
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reason.labels = {
  [1] = "Reason: Canceled By User Or Other User (1)",
  [3] = "Reason: Trade (3)",
  [4] = "Reason: Inactivate (4)",
  [5] = "Reason: Replaced By User (5)",
  [6] = "Reason: New (6)",
  [8] = "Reason: Converted By System (8)",
  [9] = "Reason: Canceled By System (9)",
  [10] = "Reason: Canceled By Proxy (10)",
  [11] = "Reason: Bait Recalculated (11)",
  [12] = "Reason: Triggered By System (12)",
  [13] = "Reason: Refreshed By System (13)",
  [15] = "Reason: Canceled By System Limit Change (15)",
  [17] = "Reason: Linked Leg Canceled (17)",
  [18] = "Reason: Linked Leg Modified (18)",
  [19] = "Reason: Expired (19)",
  [20] = "Reason: Canceled Due To Iss (20)",
  [21] = "Reason: Inactivated Due To Iss (21)",
  [23] = "Reason: Inactivated Due To Purge (23)",
  [24] = "Reason: Inactivated Day Order (24)",
  [25] = "Reason: Inactivated Due To Delist (25)",
  [26] = "Reason: Inactivated Due To Expiry (26)",
  [27] = "Reason: Inactivated Due To Outside Limits (27)",
  [28] = "Reason: Transfer Of Ownership (28)",
  [29] = "Reason: New Inactive (29)",
  [30] = "Reason: Reloaded (30)",
  [31] = "Reason: Reloaded Intraday (31)",
  [34] = "Reason: Canceled After Auction (34)",
  [35] = "Reason: Inactivated Due To Outside Price Limits (35)",
  [36] = "Reason: Activated Due To Outside Limits (36)",
  [37] = "Reason: Trigger On Session Order Triggered (37)",
  [39] = "Reason: Undisclosed Quantity Order Converted (39)",
  [40] = "Reason: Inactivated Due To Order Value (40)",
  [41] = "Reason: Canceled By System Delta Protection (41)",
  [42] = "Reason: Canceled By System Quantity Protection (42)",
  [43] = "Reason: Internal Crossing Delete (43)",
  [44] = "Reason: Canceled Due To Participant Block On Market (44)",
  [45] = "Reason: Inactivated Due To Participant Block On Market (45)",
  [46] = "Reason: Order Deleted Due To Smp (46)",
  [47] = "Reason: Cancelled Due To Connection Termination (47)",
  [52] = "Reason: Paused (52)",
  [53] = "Reason: Activated Paused Order (53)",
  [56] = "Reason: Linked Leg Activated (56)",
  [115] = "Reason: Deleted Ptrm Misc (115)",
  [116] = "Reason: Deleted Ptrm User Limits Auto (116)",
  [117] = "Reason: Deleted Ptrm User Limits Manual (117)",
  [118] = "Reason: Deleted Ptrm Market Limits (118)",
  [119] = "Reason: Deleted Ptrm Investor Limits (119)",
  [120] = "Reason: Deleted Ptrm Margin Breach (120)",
  [121] = "Reason: Deleted Ptrm Participant Suspension (121)",
  [122] = "Reason: Deleted Ptrm Mra Suspension (122)",
  [123] = "Reason: Deleted Ptrm Mca Suspension (123)",
  [124] = "Reason: Deleted Ptrm Ta Suspension (124)",
  [125] = "Reason: Canceled By Ptrm Suspension Product Due To Investor Position Value Limit (125)",
}

bist_borsaistanbul_geniuminet_ouch_v2026_0917.reason.display = function(value)
  return bist_borsaistanbul_geniuminet_ouch_v2026_0917.reason.labels[value] or "Reason: Unknown("..value..")"
end

-- Dissect: Reason
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reason.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reason.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reason.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Code: Backend error code. See System Error Messages Reference for more information

bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_code = {}

-- Size: Reject Code
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_code.size = 4

-- Parse: Reject Code
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_code.parse = TvbRange.int

-- Display: Reject Code
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_code.display = function(value)
  return "Reject Code: "..value
end

-- Dissect: Reject Code
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_code.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_code.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_code.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.reject_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_reason_code = {}

-- Size: Reject Reason Code
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_reason_code.size = 1

-- Parse: Reject Reason Code
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_reason_code.display = function(value)
  return bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_reason_code.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_reason_code.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Replace Open Close: Position update for the account

bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_open_close = {}

-- Size: Replace Open Close
bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_open_close.size = 1

-- Parse: Replace Open Close
bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_open_close.parse = TvbRange.uint

-- Display: Replace Open Close
bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_open_close.labels = {
  [0] = "Replace Open Close: No Change (0)",
  [1] = "Replace Open Close: Open (1)",
  [2] = "Replace Open Close: Close Net (2)",
  [4] = "Replace Open Close: Default (4)",
}

bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_open_close.display = function(value)
  return bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_open_close.labels[value] or "Replace Open Close: Unknown("..value..")"
end

-- Dissect: Replace Open Close
bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_open_close.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_open_close.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_open_close.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_open_close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.replace_open_close, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Replacement Order Token: Client-generated replacement order identifier. Must not be a token
-- previously used in Enter Order or Replace Order transactions

bist_borsaistanbul_geniuminet_ouch_v2026_0917.replacement_order_token = {}

-- Size: Replacement Order Token
bist_borsaistanbul_geniuminet_ouch_v2026_0917.replacement_order_token.size = 14

-- Display: Replacement Order Token
bist_borsaistanbul_geniuminet_ouch_v2026_0917.replacement_order_token.display = function(value)
  return "Replacement Order Token: "..value
end

-- Dissect: Replacement Order Token
bist_borsaistanbul_geniuminet_ouch_v2026_0917.replacement_order_token.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.replacement_order_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_9))
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.replacement_order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.replacement_order_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

bist_borsaistanbul_geniuminet_ouch_v2026_0917.requested_sequence_number = {}

-- Size: Requested Sequence Number
bist_borsaistanbul_geniuminet_ouch_v2026_0917.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
bist_borsaistanbul_geniuminet_ouch_v2026_0917.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
bist_borsaistanbul_geniuminet_ouch_v2026_0917.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

bist_borsaistanbul_geniuminet_ouch_v2026_0917.requested_session = {}

-- Size: Requested Session
bist_borsaistanbul_geniuminet_ouch_v2026_0917.requested_session.size = 10

-- Display: Requested Session
bist_borsaistanbul_geniuminet_ouch_v2026_0917.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
bist_borsaistanbul_geniuminet_ouch_v2026_0917.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved Numeric Unsigned 16: Reserved for future use

bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_16 = {}

-- Size: Reserved Numeric Unsigned 16
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_16.size = 16

-- Parse: Reserved Numeric Unsigned 16
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_16.parse = TvbRange.bytes

-- Display: Reserved Numeric Unsigned 16
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_16.display = function(value)
  return "Reserved Numeric Unsigned 16: "..value
end

-- Dissect: Reserved Numeric Unsigned 16
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_16.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_16.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_16.parse(range):tohex(false, " ")
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.reserved_numeric_unsigned_16, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved Numeric Unsigned 2: Reserved for future use

bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_2 = {}

-- Size: Reserved Numeric Unsigned 2
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_2.size = 2

-- Parse: Reserved Numeric Unsigned 2
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_2.parse = TvbRange.uint

-- Display: Reserved Numeric Unsigned 2
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_2.display = function(value)
  return "Reserved Numeric Unsigned 2: "..value
end

-- Dissect: Reserved Numeric Unsigned 2
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_2.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_2.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_2.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.reserved_numeric_unsigned_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved Numeric Unsigned 8: Reserved for future use

bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_8 = {}

-- Size: Reserved Numeric Unsigned 8
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_8.size = 8

-- Parse: Reserved Numeric Unsigned 8
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_8.parse = TvbRange.uint64

-- Display: Reserved Numeric Unsigned 8
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_8.display = function(value)
  return "Reserved Numeric Unsigned 8: "..value
end

-- Dissect: Reserved Numeric Unsigned 8
bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_8.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_8.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_8.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.reserved_numeric_unsigned_8, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Value identifying sequenced message type

bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_message_type = {}

-- Size: Sequenced Message Type
bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_message_type.labels = {
  ["A"] = "Sequenced Message Type: Order Accepted (A)",
  ["J"] = "Sequenced Message Type: Order Rejected (J)",
  ["U"] = "Sequenced Message Type: Order Replaced (U)",
  ["C"] = "Sequenced Message Type: Order Canceled (C)",
  ["E"] = "Sequenced Message Type: Order Executed (E)",
  ["K"] = "Sequenced Message Type: Mass Quote Acknowledgement (K)",
  ["R"] = "Sequenced Message Type: Mass Quote Rejection (R)",
}

bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_message_type.display = function(value)
  return bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_message_type.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type sent by the server

bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_type = {}

-- Size: Server Packet Type
bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_type.size = 1

-- Parse: Server Packet Type
bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_type.display = function(value)
  return bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_type.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_type.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Order side

bist_borsaistanbul_geniuminet_ouch_v2026_0917.side = {}

-- Size: Side
bist_borsaistanbul_geniuminet_ouch_v2026_0917.side.size = 1

-- Parse: Side
bist_borsaistanbul_geniuminet_ouch_v2026_0917.side.parse = TvbRange.string

-- Display: Side
bist_borsaistanbul_geniuminet_ouch_v2026_0917.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
  ["T"] = "Side: Short Sell (T)",
}

bist_borsaistanbul_geniuminet_ouch_v2026_0917.side.display = function(value)
  return bist_borsaistanbul_geniuminet_ouch_v2026_0917.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
bist_borsaistanbul_geniuminet_ouch_v2026_0917.side.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.side.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.side.parse(range, ENC_ISO_8859_9)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Smp Id: Defines that the order is eligible for self-match prevention. For SMP Level 1, assigned
-- by member; for SMP Level 2, assigned by the exchange

bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_id = {}

-- Size: Smp Id
bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_id.size = 3

-- Display: Smp Id
bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_id.display = function(value)
  return "Smp Id: "..value
end

-- Dissect: Smp Id
bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_id.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_9))
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.smp_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Smp Level: Indicates the scope of self-match prevention

bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_level = {}

-- Size: Smp Level
bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_level.size = 1

-- Parse: Smp Level
bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_level.parse = TvbRange.uint

-- Display: Smp Level
bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_level.labels = {
  [0] = "Smp Level: Empty (0)",
  [1] = "Smp Level: Within A Member (1)",
  [2] = "Smp Level: Across Members (2)",
}

bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_level.display = function(value)
  return bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_level.labels[value] or "Smp Level: Unknown("..value..")"
end

-- Dissect: Smp Level
bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_level.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_level.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_level.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.smp_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Smp Method: Indicates the action that should be undertaken by the trading system in case of a
-- potential self-match

bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_method = {}

-- Size: Smp Method
bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_method.size = 1

-- Parse: Smp Method
bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_method.parse = TvbRange.uint

-- Display: Smp Method
bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_method.labels = {
  [0] = "Smp Method: Empty (0)",
  [1] = "Smp Method: Cancel Aggressive (1)",
  [2] = "Smp Method: Cancel Passive (2)",
  [3] = "Smp Method: Cancel Both (3)",
}

bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_method.display = function(value)
  return bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_method.labels[value] or "Smp Method: Unknown("..value..")"
end

-- Dissect: Smp Method
bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_method.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_method.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_method.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.smp_method, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time In Force

bist_borsaistanbul_geniuminet_ouch_v2026_0917.time_in_force = {}

-- Size: Time In Force
bist_borsaistanbul_geniuminet_ouch_v2026_0917.time_in_force.size = 1

-- Parse: Time In Force
bist_borsaistanbul_geniuminet_ouch_v2026_0917.time_in_force.parse = TvbRange.uint

-- Display: Time In Force
bist_borsaistanbul_geniuminet_ouch_v2026_0917.time_in_force.labels = {
  [0] = "Time In Force: Day (0)",
  [3] = "Time In Force: Immediate Or Cancel (3)",
  [4] = "Time In Force: Fill Or Kill (4)",
}

bist_borsaistanbul_geniuminet_ouch_v2026_0917.time_in_force.display = function(value)
  return bist_borsaistanbul_geniuminet_ouch_v2026_0917.time_in_force.labels[value] or "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
bist_borsaistanbul_geniuminet_ouch_v2026_0917.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.time_in_force.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.time_in_force.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.time_in_force, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: Signed integer trade price. Number of decimals is given by the Order book Directory
-- message in ITCH

bist_borsaistanbul_geniuminet_ouch_v2026_0917.trade_price = {}

-- Size: Trade Price
bist_borsaistanbul_geniuminet_ouch_v2026_0917.trade_price.size = 4

-- Parse: Trade Price
bist_borsaistanbul_geniuminet_ouch_v2026_0917.trade_price.parse = TvbRange.int

-- Display: Trade Price
bist_borsaistanbul_geniuminet_ouch_v2026_0917.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Dissect: Trade Price
bist_borsaistanbul_geniuminet_ouch_v2026_0917.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.trade_price.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.trade_price.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Traded Quantity: Quantity executed in this trade

bist_borsaistanbul_geniuminet_ouch_v2026_0917.traded_quantity = {}

-- Size: Traded Quantity
bist_borsaistanbul_geniuminet_ouch_v2026_0917.traded_quantity.size = 8

-- Parse: Traded Quantity
bist_borsaistanbul_geniuminet_ouch_v2026_0917.traded_quantity.parse = TvbRange.uint64

-- Display: Traded Quantity
bist_borsaistanbul_geniuminet_ouch_v2026_0917.traded_quantity.display = function(value)
  return "Traded Quantity: "..value
end

-- Dissect: Traded Quantity
bist_borsaistanbul_geniuminet_ouch_v2026_0917.traded_quantity.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.traded_quantity.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.traded_quantity.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.traded_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.traded_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Value identifying unsequenced message type

bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_message_type.labels = {
  ["O"] = "Unsequenced Message Type: Enter Order (O)",
  ["U"] = "Unsequenced Message Type: Replace Order (U)",
  ["X"] = "Unsequenced Message Type: Cancel Order (X)",
  ["Y"] = "Unsequenced Message Type: Cancel By Order Id (Y)",
  ["Q"] = "Unsequenced Message Type: Mass Quote (Q)",
}

bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_message_type.display = function(value)
  return bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_message_type.labels[value] or "Unsequenced Message Type: Unknown("..value..")"
end

-- Dissect: Unsequenced Message Type
bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_message_type.parse(range)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

bist_borsaistanbul_geniuminet_ouch_v2026_0917.username = {}

-- Size: Username
bist_borsaistanbul_geniuminet_ouch_v2026_0917.username.size = 6

-- Display: Username
bist_borsaistanbul_geniuminet_ouch_v2026_0917.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
bist_borsaistanbul_geniuminet_ouch_v2026_0917.username.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Bist BorsaIstanbul GeniumInet Ouch 2026.0917
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session: SoupBinTCP server signals end of session; client may now disconnect. Carries no
-- payload

bist_borsaistanbul_geniuminet_ouch_v2026_0917.end_of_session = {}

-- Display: End Of Session
bist_borsaistanbul_geniuminet_ouch_v2026_0917.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
bist_borsaistanbul_geniuminet_ouch_v2026_0917.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_heartbeat = {}

-- Display: Server Heartbeat
bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Mass Quote Rejection: A negative response to a Mass Quote message. If an individual quote in the
-- mass quote is rejected, a single Mass Quote Rejection is sent for that quote with the Order Book
-- Id populated. If all quotes in the mass quote message are rejected, only one Mass Quote Rejection
-- is sent for the whole request, without an Order Book Id.

bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote_rejection = {}

-- Size: Mass Quote Rejection
bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote_rejection.size =
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.nanoseconds.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_code.size

-- Display: Mass Quote Rejection
bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote_rejection.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Rejection
bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote_rejection.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Timestamp
  index, nanoseconds = bist_borsaistanbul_geniuminet_ouch_v2026_0917.nanoseconds.dissect(buffer, index, packet, parent)

  -- Order Token: Alpha
  index, order_token = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric unsigned
  index, order_book_id = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.dissect(buffer, index, packet, parent)

  -- Reject Code: Numeric signed
  index, reject_code = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Rejection
bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote_rejection.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.mass_quote_rejection, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote_rejection.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote_rejection.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote_rejection.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Quote Acknowledgement: A positive response to a Mass Quote message. Every quote in a mass
-- quote message must be responded to with an individual message (Mass Quote Acknowledgement or Mass
-- Quote Rejection). If the individual quote in mass quote is accepted, the system sends two Mass
-- Quote Acknowledgement messages, for bid and offer side.

bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote_acknowledgement = {}

-- Size: Mass Quote Acknowledgement
bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote_acknowledgement.size =
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.nanoseconds.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.quantity.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.traded_quantity.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.price.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_side.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_status.size

-- Display: Mass Quote Acknowledgement
bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote_acknowledgement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Acknowledgement
bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote_acknowledgement.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Timestamp
  index, nanoseconds = bist_borsaistanbul_geniuminet_ouch_v2026_0917.nanoseconds.dissect(buffer, index, packet, parent)

  -- Order Token: Alpha
  index, order_token = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric unsigned
  index, order_book_id = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric unsigned
  index, quantity = bist_borsaistanbul_geniuminet_ouch_v2026_0917.quantity.dissect(buffer, index, packet, parent)

  -- Traded Quantity: Numeric unsigned
  index, traded_quantity = bist_borsaistanbul_geniuminet_ouch_v2026_0917.traded_quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = bist_borsaistanbul_geniuminet_ouch_v2026_0917.price.dissect(buffer, index, packet, parent)

  -- Quote Side: Alpha
  index, quote_side = bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_side.dissect(buffer, index, packet, parent)

  -- Quote Status: Numeric unsigned
  index, quote_status = bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Acknowledgement
bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote_acknowledgement.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.mass_quote_acknowledgement, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote_acknowledgement.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote_acknowledgement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote_acknowledgement.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed: Returned when a partial or full fill occurs. In case of a combination order fill,
-- one Order Executed message will be received per leg.

bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_executed = {}

-- Size: Order Executed
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_executed.size =
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.nanoseconds.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.traded_quantity.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.trade_price.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.match_id.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_16.size

-- Display: Order Executed
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_executed.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_executed.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Timestamp
  index, nanoseconds = bist_borsaistanbul_geniuminet_ouch_v2026_0917.nanoseconds.dissect(buffer, index, packet, parent)

  -- Order Token: Alpha
  index, order_token = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric unsigned
  index, order_book_id = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.dissect(buffer, index, packet, parent)

  -- Traded Quantity: Numeric unsigned
  index, traded_quantity = bist_borsaistanbul_geniuminet_ouch_v2026_0917.traded_quantity.dissect(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = bist_borsaistanbul_geniuminet_ouch_v2026_0917.trade_price.dissect(buffer, index, packet, parent)

  -- Match Id: Numeric unsigned
  index, match_id = bist_borsaistanbul_geniuminet_ouch_v2026_0917.match_id.dissect(buffer, index, packet, parent)

  -- Client Category: Numeric unsigned
  index, client_category = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.dissect(buffer, index, packet, parent)

  -- Reserved Numeric Unsigned 16: Numeric unsigned
  index, reserved_numeric_unsigned_16 = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_16.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_executed.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.order_executed, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_executed.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_executed.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_executed.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Canceled: Informs that an order has been canceled. This could be acknowledging a Cancel
-- Order message, or the result of system cancellation. Order Canceled messages are sent when orders
-- are suspended due to connection loss; more than one Order Canceled message may be received for
-- the same order.

bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_canceled = {}

-- Size: Order Canceled
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_canceled.size =
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.nanoseconds.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.side.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_id.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.reason.size

-- Display: Order Canceled
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_canceled.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Canceled
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_canceled.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Timestamp
  index, nanoseconds = bist_borsaistanbul_geniuminet_ouch_v2026_0917.nanoseconds.dissect(buffer, index, packet, parent)

  -- Order Token: Alpha
  index, order_token = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric unsigned
  index, order_book_id = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = bist_borsaistanbul_geniuminet_ouch_v2026_0917.side.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric unsigned
  index, order_id = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_id.dissect(buffer, index, packet, parent)

  -- Reason: Numeric unsigned
  index, reason = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Canceled
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_canceled.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.order_canceled, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_canceled.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_canceled.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_canceled.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Replaced: Acknowledges the receipt and acceptance of a valid Replace Order message. The
-- data fields from the Replace Order message are echoed back, though accepted values may differ
-- from entered values for some fields. Uses the Order State field to denote that a replace was
-- accepted and then automatically canceled when the Order State is Not on book.

bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_replaced = {}

-- Size: Order Replaced
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_replaced.size =
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.nanoseconds.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.replacement_order_token.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.previous_order_token.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.side.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_id.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.quantity.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.price.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.time_in_force.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_open_close.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_account.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_state.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.customer_info.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_32.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.pre_trade_quantity.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.display_quantity.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.size

-- Display: Order Replaced
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_replaced.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replaced
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_replaced.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Timestamp
  index, nanoseconds = bist_borsaistanbul_geniuminet_ouch_v2026_0917.nanoseconds.dissect(buffer, index, packet, parent)

  -- Replacement Order Token: Alpha
  index, replacement_order_token = bist_borsaistanbul_geniuminet_ouch_v2026_0917.replacement_order_token.dissect(buffer, index, packet, parent)

  -- Previous Order Token: Alpha
  index, previous_order_token = bist_borsaistanbul_geniuminet_ouch_v2026_0917.previous_order_token.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric unsigned
  index, order_book_id = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = bist_borsaistanbul_geniuminet_ouch_v2026_0917.side.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric unsigned
  index, order_id = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_id.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric unsigned
  index, quantity = bist_borsaistanbul_geniuminet_ouch_v2026_0917.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = bist_borsaistanbul_geniuminet_ouch_v2026_0917.price.dissect(buffer, index, packet, parent)

  -- Time In Force: Numeric unsigned
  index, time_in_force = bist_borsaistanbul_geniuminet_ouch_v2026_0917.time_in_force.dissect(buffer, index, packet, parent)

  -- Replace Open Close: Numeric unsigned
  index, replace_open_close = bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_open_close.dissect(buffer, index, packet, parent)

  -- Client Account: Alpha
  index, client_account = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_account.dissect(buffer, index, packet, parent)

  -- Order State: Numeric unsigned
  index, order_state = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_state.dissect(buffer, index, packet, parent)

  -- Customer Info: Alpha
  index, customer_info = bist_borsaistanbul_geniuminet_ouch_v2026_0917.customer_info.dissect(buffer, index, packet, parent)

  -- Exchange Info Alpha 32: Alpha
  index, exchange_info_alpha_32 = bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_32.dissect(buffer, index, packet, parent)

  -- Pre Trade Quantity: Numeric unsigned
  index, pre_trade_quantity = bist_borsaistanbul_geniuminet_ouch_v2026_0917.pre_trade_quantity.dissect(buffer, index, packet, parent)

  -- Display Quantity: Numeric unsigned
  index, display_quantity = bist_borsaistanbul_geniuminet_ouch_v2026_0917.display_quantity.dissect(buffer, index, packet, parent)

  -- Client Category: Numeric unsigned
  index, client_category = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replaced
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_replaced.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.order_replaced, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_replaced.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_replaced.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_replaced.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Rejected: Used to reject Enter Order messages, Cancel Order messages, and Replace Order
-- messages.

bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_rejected = {}

-- Size: Order Rejected
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_rejected.size =
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.nanoseconds.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_code.size

-- Display: Order Rejected
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_rejected.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Rejected
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_rejected.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Timestamp
  index, nanoseconds = bist_borsaistanbul_geniuminet_ouch_v2026_0917.nanoseconds.dissect(buffer, index, packet, parent)

  -- Order Token: Alpha
  index, order_token = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.dissect(buffer, index, packet, parent)

  -- Reject Code: Numeric signed
  index, reject_code = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Rejected
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_rejected.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.order_rejected, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_rejected.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_rejected.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_rejected.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Accepted: Acknowledges the receipt and acceptance of a valid Enter Order message. The data
-- fields from the Enter Order message are echoed back, though accepted values may differ from
-- entered values for some fields. Accepted messages are guaranteed to come before any Executed or
-- Canceled messages for an order.

bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_accepted = {}

-- Size: Order Accepted
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_accepted.size =
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.nanoseconds.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.side.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_id.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.quantity.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.price.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.time_in_force.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.open_close.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_account.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_state.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.customer_info.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_32.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.pre_trade_quantity.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.display_quantity.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.off_hours.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_level.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_method.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_id.size

-- Display: Order Accepted
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_accepted.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Accepted
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_accepted.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Timestamp
  index, nanoseconds = bist_borsaistanbul_geniuminet_ouch_v2026_0917.nanoseconds.dissect(buffer, index, packet, parent)

  -- Order Token: Alpha
  index, order_token = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric unsigned
  index, order_book_id = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = bist_borsaistanbul_geniuminet_ouch_v2026_0917.side.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric unsigned
  index, order_id = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_id.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric unsigned
  index, quantity = bist_borsaistanbul_geniuminet_ouch_v2026_0917.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = bist_borsaistanbul_geniuminet_ouch_v2026_0917.price.dissect(buffer, index, packet, parent)

  -- Time In Force: Numeric unsigned
  index, time_in_force = bist_borsaistanbul_geniuminet_ouch_v2026_0917.time_in_force.dissect(buffer, index, packet, parent)

  -- Open Close: Numeric unsigned
  index, open_close = bist_borsaistanbul_geniuminet_ouch_v2026_0917.open_close.dissect(buffer, index, packet, parent)

  -- Client Account: Alpha
  index, client_account = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_account.dissect(buffer, index, packet, parent)

  -- Order State: Numeric unsigned
  index, order_state = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_state.dissect(buffer, index, packet, parent)

  -- Customer Info: Alpha
  index, customer_info = bist_borsaistanbul_geniuminet_ouch_v2026_0917.customer_info.dissect(buffer, index, packet, parent)

  -- Exchange Info Alpha 32: Alpha
  index, exchange_info_alpha_32 = bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_32.dissect(buffer, index, packet, parent)

  -- Pre Trade Quantity: Numeric unsigned
  index, pre_trade_quantity = bist_borsaistanbul_geniuminet_ouch_v2026_0917.pre_trade_quantity.dissect(buffer, index, packet, parent)

  -- Display Quantity: Numeric unsigned
  index, display_quantity = bist_borsaistanbul_geniuminet_ouch_v2026_0917.display_quantity.dissect(buffer, index, packet, parent)

  -- Client Category: Numeric unsigned
  index, client_category = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.dissect(buffer, index, packet, parent)

  -- Off Hours: Numeric unsigned
  index, off_hours = bist_borsaistanbul_geniuminet_ouch_v2026_0917.off_hours.dissect(buffer, index, packet, parent)

  -- Smp Level: Numeric unsigned
  index, smp_level = bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_level.dissect(buffer, index, packet, parent)

  -- Smp Method: Numeric unsigned
  index, smp_method = bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_method.dissect(buffer, index, packet, parent)

  -- Smp Id: Alpha
  index, smp_id = bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Accepted
bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_accepted.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.order_accepted, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_accepted.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_accepted.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_accepted.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_message = {}

-- Dispatch: Sequenced Message
bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_message.dispatch = {
  ["A"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_accepted.dissect,
  ["J"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_rejected.dissect,
  ["U"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_replaced.dissect,
  ["C"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_canceled.dissect,
  ["E"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_executed.dissect,
  ["K"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote_acknowledgement.dissect,
  ["R"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote_rejection.dissect,
}

-- Dissect: Sequenced Message
bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = bist_borsaistanbul_geniuminet_ouch_v2026_0917.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(bist_borsaistanbul_geniuminet_ouch_v2026_0917.accepted_sequence_number.current)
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
          local sequence = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if bist_borsaistanbul_geniuminet_ouch_v2026_0917.stream_frame ~= packet.number or bist_borsaistanbul_geniuminet_ouch_v2026_0917.stream_occurrence >= #memo then
          bist_borsaistanbul_geniuminet_ouch_v2026_0917.stream_frame = packet.number
          bist_borsaistanbul_geniuminet_ouch_v2026_0917.stream_occurrence = 0
        end
        bist_borsaistanbul_geniuminet_ouch_v2026_0917.stream_occurrence = bist_borsaistanbul_geniuminet_ouch_v2026_0917.stream_occurrence + 1
        local value = memo[bist_borsaistanbul_geniuminet_ouch_v2026_0917.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 7 values
  index, sequenced_message_type = bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 7 branches
  index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.sequenced_data_packet, buffer(offset, 0))
    local current = bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_rejected_packet = {}

-- Size: Login Rejected Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_rejected_packet.size =
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_reason_code.size

-- Display: Login Rejected Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.login_rejected_packet, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_accepted_packet = {}

-- Size: Login Accepted Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_accepted_packet.size =
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.accepted_session.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.accepted_sequence_number.size

-- Display: Login Accepted Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = bist_borsaistanbul_geniuminet_ouch_v2026_0917.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = bist_borsaistanbul_geniuminet_ouch_v2026_0917.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    bist_borsaistanbul_geniuminet_ouch_v2026_0917.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.login_accepted_packet, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

bist_borsaistanbul_geniuminet_ouch_v2026_0917.debug_packet = {}

-- Calculate size of: Debug Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = bist_borsaistanbul_geniuminet_ouch_v2026_0917.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.debug_packet, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_ouch_v2026_0917.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_payload = {}

-- Dispatch: Server Payload
bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_payload.dispatch = {
  ["+"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.debug_packet.dissect,
  ["A"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_accepted_packet.dissect,
  ["J"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_rejected_packet.dissect,
  ["S"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.sequenced_data_packet.dissect,
  ["H"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_heartbeat.dissect,
  ["Z"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.end_of_session.dissect,
}

-- Dissect: Server Payload
bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: Packet header of a packet sent by the server

bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_header = {}

-- Size: Server Packet Header
bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_header.size =
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.packet_length.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_type.size

-- Display: Server Packet Header
bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.server_packet_header, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_header.size then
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

bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet = {}

-- Verify required size of Tcp packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet.requiredsize = function(buffer)
  return buffer:len() >= bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet_header.size
end

-- Dissect Server Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = bist_borsaistanbul_geniuminet_ouch_v2026_0917.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
  end
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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

bist_borsaistanbul_geniuminet_ouch_v2026_0917.logout_request = {}

-- Display: Logout Request
bist_borsaistanbul_geniuminet_ouch_v2026_0917.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
bist_borsaistanbul_geniuminet_ouch_v2026_0917.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_heartbeat = {}

-- Display: Client Heartbeat
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Quote Set: One double-sided quote entry in a repeating Mass Quote QuoteSet group. Repeats No
-- Quote Entries times, up to a maximum of 5, within the containing Mass Quote message.

bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_set = {}

-- Size: Quote Set
bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_set.size =
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.bid_price.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.offer_price.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.bid_size.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.offer_size.size

-- Display: Quote Set
bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_set.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Set
bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_set.fields = function(buffer, offset, packet, parent, quote_set_index)
  local index = offset

  -- Implicit Quote Set Index
  if quote_set_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.quote_set_index, quote_set_index)
    tree.set_generated(iteration)
  end

  -- Order Book Id: Numeric unsigned
  index, order_book_id = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.dissect(buffer, index, packet, parent)

  -- Bid Price: Price
  index, bid_price = bist_borsaistanbul_geniuminet_ouch_v2026_0917.bid_price.dissect(buffer, index, packet, parent)

  -- Offer Price: Price
  index, offer_price = bist_borsaistanbul_geniuminet_ouch_v2026_0917.offer_price.dissect(buffer, index, packet, parent)

  -- Bid Size: Numeric unsigned
  index, bid_size = bist_borsaistanbul_geniuminet_ouch_v2026_0917.bid_size.dissect(buffer, index, packet, parent)

  -- Offer Size: Numeric unsigned
  index, offer_size = bist_borsaistanbul_geniuminet_ouch_v2026_0917.offer_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Set
bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_set.dissect = function(buffer, offset, packet, parent, quote_set_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.quote_set, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_set.fields(buffer, offset, packet, parent, quote_set_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_set.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_set.fields(buffer, offset, packet, parent, quote_set_index)
  end
end

-- ***********************************************************************
-- Mass Quote: Used by market makers to send two-sided quotes into a market. Allows submission of
-- multiple quotes (currently restricted to 5) in a single message. Quotes for different securities
-- must belong to the same partition. One quote (two-sided) per participant per instrument is
-- allowed. Quotes can be replaced or cancelled by sending a new Mass Quote for the same
-- instrument(s).

bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote = {}

-- Calculate size of: Mass Quote
bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote.size = function(buffer, offset)
  local index = 0

  index = index + bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.size

  index = index + bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.size

  index = index + bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_account.size

  index = index + bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_16.size

  index = index + bist_borsaistanbul_geniuminet_ouch_v2026_0917.no_quote_entries.size

  -- Calculate field size from count
  local quote_set_count = buffer(offset + index - 2, 2):uint()
  index = index + quote_set_count * 28

  return index
end

-- Display: Mass Quote
bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote
bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token: Alpha
  index, order_token = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.dissect(buffer, index, packet, parent)

  -- Client Category: Numeric unsigned
  index, client_category = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.dissect(buffer, index, packet, parent)

  -- Client Account: Alpha
  index, client_account = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_account.dissect(buffer, index, packet, parent)

  -- Exchange Info Alpha 16: Alpha
  index, exchange_info_alpha_16 = bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_16.dissect(buffer, index, packet, parent)

  -- No Quote Entries: Numeric unsigned
  index, no_quote_entries = bist_borsaistanbul_geniuminet_ouch_v2026_0917.no_quote_entries.dissect(buffer, index, packet, parent)

  -- Repeating: Quote Set
  for quote_set_index = 1, no_quote_entries do
    index, quote_set = bist_borsaistanbul_geniuminet_ouch_v2026_0917.quote_set.dissect(buffer, index, packet, parent, quote_set_index)
  end

  return index
end

-- Dissect: Mass Quote
bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.mass_quote, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cancel By Order Id: Cancels any order in the book, regardless of which session it was inserted
-- over, using the system-generated Order ID. The response to a successful Cancel by Order Id is an
-- Order Canceled message. Failed requests are rejected with the Order Rejected message.

bist_borsaistanbul_geniuminet_ouch_v2026_0917.cancel_by_order_id = {}

-- Size: Cancel By Order Id
bist_borsaistanbul_geniuminet_ouch_v2026_0917.cancel_by_order_id.size =
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.side.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_id.size

-- Display: Cancel By Order Id
bist_borsaistanbul_geniuminet_ouch_v2026_0917.cancel_by_order_id.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel By Order Id
bist_borsaistanbul_geniuminet_ouch_v2026_0917.cancel_by_order_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Book Id: Numeric unsigned
  index, order_book_id = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = bist_borsaistanbul_geniuminet_ouch_v2026_0917.side.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric unsigned
  index, order_id = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel By Order Id
bist_borsaistanbul_geniuminet_ouch_v2026_0917.cancel_by_order_id.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.cancel_by_order_id, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.cancel_by_order_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.cancel_by_order_id.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_ouch_v2026_0917.cancel_by_order_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cancel Order: Cancels an existing order entered via OUCH. Partial cancels are not supported; use
-- Replace Order to modify an existing order. The response to a successful Cancel Order is an Order
-- Canceled message. Failed Cancel Order messages are rejected with the Order Rejected message.

bist_borsaistanbul_geniuminet_ouch_v2026_0917.cancel_order = {}

-- Size: Cancel Order
bist_borsaistanbul_geniuminet_ouch_v2026_0917.cancel_order.size =
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.size

-- Display: Cancel Order
bist_borsaistanbul_geniuminet_ouch_v2026_0917.cancel_order.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order
bist_borsaistanbul_geniuminet_ouch_v2026_0917.cancel_order.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token: Alpha
  index, order_token = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Order
bist_borsaistanbul_geniuminet_ouch_v2026_0917.cancel_order.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.cancel_order, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.cancel_order.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.cancel_order.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_ouch_v2026_0917.cancel_order.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Replace Order: Modifies an existing order entered via OUCH. The response is an Order Replaced
-- message if the modification was successful, or an Order Rejected message if the replace failed.

bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_order = {}

-- Size: Replace Order
bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_order.size =
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.existing_order_token.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.replacement_order_token.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.quantity.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.price.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_open_close.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_account.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.customer_info.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_32.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.display_quantity.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_8.size

-- Display: Replace Order
bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_order.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replace Order
bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_order.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Existing Order Token: Alpha
  index, existing_order_token = bist_borsaistanbul_geniuminet_ouch_v2026_0917.existing_order_token.dissect(buffer, index, packet, parent)

  -- Replacement Order Token: Alpha
  index, replacement_order_token = bist_borsaistanbul_geniuminet_ouch_v2026_0917.replacement_order_token.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric unsigned
  index, quantity = bist_borsaistanbul_geniuminet_ouch_v2026_0917.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = bist_borsaistanbul_geniuminet_ouch_v2026_0917.price.dissect(buffer, index, packet, parent)

  -- Replace Open Close: Numeric unsigned
  index, replace_open_close = bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_open_close.dissect(buffer, index, packet, parent)

  -- Client Account: Alpha
  index, client_account = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_account.dissect(buffer, index, packet, parent)

  -- Customer Info: Alpha
  index, customer_info = bist_borsaistanbul_geniuminet_ouch_v2026_0917.customer_info.dissect(buffer, index, packet, parent)

  -- Exchange Info Alpha 32: Alpha
  index, exchange_info_alpha_32 = bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_32.dissect(buffer, index, packet, parent)

  -- Display Quantity: Numeric unsigned
  index, display_quantity = bist_borsaistanbul_geniuminet_ouch_v2026_0917.display_quantity.dissect(buffer, index, packet, parent)

  -- Client Category: Numeric unsigned
  index, client_category = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.dissect(buffer, index, packet, parent)

  -- Reserved Numeric Unsigned 8: Numeric unsigned
  index, reserved_numeric_unsigned_8 = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_8.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replace Order
bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_order.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.replace_order, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_order.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_order.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_order.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Enter Order: Enters a new order into the system. The response to a successful Enter Order is an
-- Order Accepted message. If the order is rejected, the Order Rejected message will be returned.

bist_borsaistanbul_geniuminet_ouch_v2026_0917.enter_order = {}

-- Size: Enter Order
bist_borsaistanbul_geniuminet_ouch_v2026_0917.enter_order.size =
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.side.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.quantity.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.price.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.time_in_force.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.open_close.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_account.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.customer_info.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_32.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.display_quantity.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.off_hours.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_level.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_method.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_id.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_2.size

-- Display: Enter Order
bist_borsaistanbul_geniuminet_ouch_v2026_0917.enter_order.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enter Order
bist_borsaistanbul_geniuminet_ouch_v2026_0917.enter_order.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token: Alpha
  index, order_token = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_token.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric unsigned
  index, order_book_id = bist_borsaistanbul_geniuminet_ouch_v2026_0917.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = bist_borsaistanbul_geniuminet_ouch_v2026_0917.side.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric unsigned
  index, quantity = bist_borsaistanbul_geniuminet_ouch_v2026_0917.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = bist_borsaistanbul_geniuminet_ouch_v2026_0917.price.dissect(buffer, index, packet, parent)

  -- Time In Force: Numeric unsigned
  index, time_in_force = bist_borsaistanbul_geniuminet_ouch_v2026_0917.time_in_force.dissect(buffer, index, packet, parent)

  -- Open Close: Numeric unsigned
  index, open_close = bist_borsaistanbul_geniuminet_ouch_v2026_0917.open_close.dissect(buffer, index, packet, parent)

  -- Client Account: Alpha
  index, client_account = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_account.dissect(buffer, index, packet, parent)

  -- Customer Info: Alpha
  index, customer_info = bist_borsaistanbul_geniuminet_ouch_v2026_0917.customer_info.dissect(buffer, index, packet, parent)

  -- Exchange Info Alpha 32: Alpha
  index, exchange_info_alpha_32 = bist_borsaistanbul_geniuminet_ouch_v2026_0917.exchange_info_alpha_32.dissect(buffer, index, packet, parent)

  -- Display Quantity: Numeric unsigned
  index, display_quantity = bist_borsaistanbul_geniuminet_ouch_v2026_0917.display_quantity.dissect(buffer, index, packet, parent)

  -- Client Category: Numeric unsigned
  index, client_category = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_category.dissect(buffer, index, packet, parent)

  -- Off Hours: Numeric unsigned
  index, off_hours = bist_borsaistanbul_geniuminet_ouch_v2026_0917.off_hours.dissect(buffer, index, packet, parent)

  -- Smp Level: Numeric unsigned
  index, smp_level = bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_level.dissect(buffer, index, packet, parent)

  -- Smp Method: Numeric unsigned
  index, smp_method = bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_method.dissect(buffer, index, packet, parent)

  -- Smp Id: Alpha
  index, smp_id = bist_borsaistanbul_geniuminet_ouch_v2026_0917.smp_id.dissect(buffer, index, packet, parent)

  -- Reserved Numeric Unsigned 2: Numeric unsigned
  index, reserved_numeric_unsigned_2 = bist_borsaistanbul_geniuminet_ouch_v2026_0917.reserved_numeric_unsigned_2.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Enter Order
bist_borsaistanbul_geniuminet_ouch_v2026_0917.enter_order.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.enter_order, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.enter_order.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.enter_order.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_ouch_v2026_0917.enter_order.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_message = {}

-- Dispatch: Unsequenced Message
bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_message.dispatch = {
  ["O"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.enter_order.dissect,
  ["U"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.replace_order.dissect,
  ["X"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.cancel_order.dissect,
  ["Y"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.cancel_by_order_id.dissect,
  ["Q"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.mass_quote.dissect,
}

-- Dissect: Unsequenced Message
bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_message.dissect = function(buffer, offset, packet, parent, unsequenced_message_type)
  local dissect = bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_message.dispatch[unsequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String Enum with 5 values
  index, unsequenced_message_type = bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Unsequenced Message: Runtime Type with 5 branches
  index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_message.dissect(buffer, index, packet, parent, unsequenced_message_type)

  return index
end

-- Dissect: Unsequenced Data Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_request_packet = {}

-- Size: Login Request Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_request_packet.size =
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.username.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.password.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.requested_session.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.requested_sequence_number.size

-- Display: Login Request Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = bist_borsaistanbul_geniuminet_ouch_v2026_0917.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = bist_borsaistanbul_geniuminet_ouch_v2026_0917.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = bist_borsaistanbul_geniuminet_ouch_v2026_0917.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = bist_borsaistanbul_geniuminet_ouch_v2026_0917.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.login_request_packet, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_payload = {}

-- Dispatch: Client Payload
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_payload.dispatch = {
  ["+"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.debug_packet.dissect,
  ["L"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.login_request_packet.dissect,
  ["U"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.unsequenced_data_packet.dissect,
  ["R"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_heartbeat.dissect,
  ["O"] = bist_borsaistanbul_geniuminet_ouch_v2026_0917.logout_request.dissect,
}

-- Dissect: Client Payload
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: Packet header of a packet sent by the client

bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_header = {}

-- Size: Client Packet Header
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_header.size =
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.packet_length.size + 
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_type.size

-- Display: Client Packet Header
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = bist_borsaistanbul_geniuminet_ouch_v2026_0917.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.client_packet_header, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_header.size then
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

bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet = {}

-- Verify required size of Tcp packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet.requiredsize = function(buffer)
  return buffer:len() >= bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet_header.size
end

-- Dissect Client Packet
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.init()
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.accepted_sequence_number.current = nil
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.conversation.current = nil
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.conversation.flows = {}
end

-- Connection roles for Bist BorsaIstanbul GeniumInet Ouch 2026.0917: Client is the initiator, Server is the acceptor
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
bist_borsaistanbul_geniuminet_ouch_v2026_0917.role = function(packet, buffer)
  if omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.acceptor_port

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
    if buffer ~= nil and not bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet.fingerprint(buffer) and bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.prefs.swap_sides then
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
bist_borsaistanbul_geniuminet_ouch_v2026_0917.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Bist BorsaIstanbul GeniumInet Ouch 2026.0917
function omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.name

  local role = bist_borsaistanbul_geniuminet_ouch_v2026_0917.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917, buffer(), omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.description, "("..buffer:len().." Bytes)")
    return bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917, buffer(), omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.description, "("..buffer:len().." Bytes)")
  return bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet.fingerprint = function(buffer)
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
bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for Bist BorsaIstanbul GeniumInet Ouch 2026.0917 (Tcp)
local function omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not bist_borsaistanbul_geniuminet_ouch_v2026_0917.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917
  omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Bist BorsaIstanbul GeniumInet Ouch 2026.0917 (Tcp)
local function omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not bist_borsaistanbul_geniuminet_ouch_v2026_0917.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917
  omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Bist BorsaIstanbul GeniumInet Ouch 2026.0917 (Tcp): apply the heuristic of the sender's connection role
local function omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917_tcp_heuristic(buffer, packet, parent)
  local role = bist_borsaistanbul_geniuminet_ouch_v2026_0917.role(packet)
  local initiator = omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917_tcp_initiator_heuristic
  local acceptor = omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  bist_borsaistanbul_geniuminet_ouch_v2026_0917.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  bist_borsaistanbul_geniuminet_ouch_v2026_0917.swap(packet)

  return false
end

-- Register Heuristics for Bist BorsaIstanbul GeniumInet Ouch 2026.0917
omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917:register_heuristic("tcp", omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917_tcp_heuristic)

-- Register Bist BorsaIstanbul GeniumInet Ouch 2026.0917 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_bist_borsaistanbul_geniuminet_ouch_v2026_0917)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Borsa İstanbul A.Ş.
--   Version: 2026.0917
--   Date: Thursday, September 17, 2026
--   Specification: bistech-ouch-protocol-specification.pdf
--   Specification: soupbintcp-protocol-specification.pdf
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
