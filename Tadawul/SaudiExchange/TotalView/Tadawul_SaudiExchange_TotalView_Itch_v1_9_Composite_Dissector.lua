-----------------------------------------------------------------------
-- Tadawul SaudiExchange TotalView Itch v1.9.Composite Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Saudi Exchange
--   Version: 1.9.Composite
--   Publication: Thursday, April 3, 2025
--   Model: Tadawul.SaudiExchange.TotalView.Itch.v1.9.Composite
--   Specification: Tadawul Specification - X-stream ITCH Specification v1-9_released.pdf
--
-- Script:
--   Compiler: 2.0
--   License: GPL-2.0-or-later
--   Authors: Omi Developers
--
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify.
--
-- This dissector code is contributed to The Open Markets Initiative under
-- the license noted above.
--   https://openmarketsinitiative.com
--
-- Copyright (c) 2026 Scaled Sources LLC.
--   https://www.scaledsources.com
--
-----------------------------------------------------------------------

-- Tadawul SaudiExchange TotalView Itch 1.9.Composite Protocol
local omi_tadawul_saudiexchange_totalview_itch_v1_9_composite = Proto("Omi.Tadawul.SaudiExchange.TotalView.Itch.v1.9.Composite", "Tadawul SaudiExchange TotalView Itch 1.9.Composite")

-- Protocol table
local tadawul_saudiexchange_totalview_itch_v1_9_composite = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Tadawul SaudiExchange TotalView Itch 1.9.Composite Fields
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "tadawul.saudiexchange.totalview.itch.v1.9.composite.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.accepted_session = ProtoField.new("Accepted Session", "tadawul.saudiexchange.totalview.itch.v1.9.composite.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.best_bid = ProtoField.new("Best Bid", "tadawul.saudiexchange.totalview.itch.v1.9.composite.bestbid", ftypes.DOUBLE, nil, nil, nil, "The current best buy price.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.best_bid_size = ProtoField.new("Best Bid Size", "tadawul.saudiexchange.totalview.itch.v1.9.composite.bestbidsize", ftypes.UINT64, nil, nil, nil, "Total quantity at the best buy price.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.best_offer = ProtoField.new("Best Offer", "tadawul.saudiexchange.totalview.itch.v1.9.composite.bestoffer", ftypes.DOUBLE, nil, nil, nil, "The current best sell price.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.best_offer_size = ProtoField.new("Best Offer Size", "tadawul.saudiexchange.totalview.itch.v1.9.composite.bestoffersize", ftypes.UINT64, nil, nil, nil, "Total quantity at the best sell price.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.client_packet_type = ProtoField.new("Packet Type", "tadawul.saudiexchange.totalview.itch.v1.9.composite.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.cross_type = ProtoField.new("Cross Type", "tadawul.saudiexchange.totalview.itch.v1.9.composite.crosstype", ftypes.STRING, nil, nil, nil, "Cross Types")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.currency = ProtoField.new("Currency", "tadawul.saudiexchange.totalview.itch.v1.9.composite.currency", ftypes.STRING, nil, nil, nil, "Trading currency.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.debug_text = ProtoField.new("Debug Text", "tadawul.saudiexchange.totalview.itch.v1.9.composite.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.delisting_or_maturity_date = ProtoField.new("Delisting Or Maturity Date", "tadawul.saudiexchange.totalview.itch.v1.9.composite.delistingormaturitydate", ftypes.UINT32, nil, nil, nil, "YYYYMMDD.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.event_code = ProtoField.new("Event Code", "tadawul.saudiexchange.totalview.itch.v1.9.composite.eventcode", ftypes.STRING, nil, nil, nil, "System Event Codes")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.executed_quantity = ProtoField.new("Executed Quantity", "tadawul.saudiexchange.totalview.itch.v1.9.composite.executedquantity", ftypes.DOUBLE, nil, nil, nil, "The number of shares executed.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.execution_price = ProtoField.new("Execution Price", "tadawul.saudiexchange.totalview.itch.v1.9.composite.executionprice", ftypes.DOUBLE, nil, nil, nil, "The price at which the execution occurred.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.execution_yield = ProtoField.new("Execution Yield", "tadawul.saudiexchange.totalview.itch.v1.9.composite.executionyield", ftypes.DOUBLE, nil, nil, nil, "The yield at which the execution occurred.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.group = ProtoField.new("Group", "tadawul.saudiexchange.totalview.itch.v1.9.composite.group", ftypes.STRING, nil, nil, nil, "ID for symbol grouping (i.e. Board). Will be blank (i.e. padded with spaces) if the event applies at system level (i.e. it does not apply to a Group).")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.index_orderbook = ProtoField.new("Index Orderbook", "tadawul.saudiexchange.totalview.itch.v1.9.composite.indexorderbook", ftypes.UINT32, nil, nil, nil, "Unique orderbook identifier for index.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.instrument = ProtoField.new("Instrument", "tadawul.saudiexchange.totalview.itch.v1.9.composite.instrument", ftypes.STRING, nil, nil, nil, "The instrument type code.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.isin = ProtoField.new("Isin", "tadawul.saudiexchange.totalview.itch.v1.9.composite.isin", ftypes.STRING, nil, nil, nil, "ISIN code.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.language_code = ProtoField.new("Language Code", "tadawul.saudiexchange.totalview.itch.v1.9.composite.languagecode", ftypes.STRING, nil, nil, nil, "Indicates the language in which the news is sent. 'AR' = Arabic. 'EN' = English.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.match_number = ProtoField.new("Match Number", "tadawul.saudiexchange.totalview.itch.v1.9.composite.matchnumber", ftypes.UINT64, nil, nil, nil, "The unique match identifier.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.member_orderbook = ProtoField.new("Member Orderbook", "tadawul.saudiexchange.totalview.itch.v1.9.composite.memberorderbook", ftypes.UINT32, nil, nil, nil, "Unique orderbook identifier for member.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.minimum_quantity = ProtoField.new("Minimum Quantity", "tadawul.saudiexchange.totalview.itch.v1.9.composite.minimumquantity", ftypes.UINT64, nil, nil, nil, "Minimum Quantity.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.nanoseconds = ProtoField.new("Nanoseconds", "tadawul.saudiexchange.totalview.itch.v1.9.composite.nanoseconds", ftypes.UINT32, nil, nil, nil, "Nanoseconds since last Time Stamp seconds message (see section 5.1).")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.new_order_number = ProtoField.new("New Order Number", "tadawul.saudiexchange.totalview.itch.v1.9.composite.newordernumber", ftypes.UINT64, nil, nil, nil, "The new reference number for the order at the time of replacement.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.news_id = ProtoField.new("News Id", "tadawul.saudiexchange.totalview.itch.v1.9.composite.newsid", ftypes.UINT32, nil, nil, nil, "Unique news item identifier.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.news_text = ProtoField.new("News Text", "tadawul.saudiexchange.totalview.itch.v1.9.composite.newstext", ftypes.STRING, nil, nil, nil, "News data. Maximum 810 characters plus null terminator.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.open_interest = ProtoField.new("Open Interest", "tadawul.saudiexchange.totalview.itch.v1.9.composite.openinterest", ftypes.UINT32, nil, nil, nil, "The level of Open Interest for the security.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.order_number = ProtoField.new("Order Number", "tadawul.saudiexchange.totalview.itch.v1.9.composite.ordernumber", ftypes.UINT64, nil, nil, nil, "The unique reference number assigned to the new order.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.orderbook = ProtoField.new("Orderbook", "tadawul.saudiexchange.totalview.itch.v1.9.composite.orderbook", ftypes.UINT32, nil, nil, nil, "Unique orderbook identifier.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.orderbook_optional = ProtoField.new("Orderbook Optional", "tadawul.saudiexchange.totalview.itch.v1.9.composite.orderbookoptional", ftypes.UINT32, nil, nil, nil, "Used to identify if the event applies to a single orderbook within the Group. Set to 0 if the event does not apply at Orderbook level.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.orderbook_price_reason = ProtoField.new("Orderbook Price Reason", "tadawul.saudiexchange.totalview.itch.v1.9.composite.orderbookpricereason", ftypes.STRING, nil, nil, nil, "Orderbook Price Reasons")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.original_order_number = ProtoField.new("Original Order Number", "tadawul.saudiexchange.totalview.itch.v1.9.composite.originalordernumber", ftypes.UINT64, nil, nil, nil, "The original order number of the order being replaced.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.packet_length = ProtoField.new("Packet Length", "tadawul.saudiexchange.totalview.itch.v1.9.composite.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.password = ProtoField.new("Password", "tadawul.saudiexchange.totalview.itch.v1.9.composite.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price = ProtoField.new("Price", "tadawul.saudiexchange.totalview.itch.v1.9.composite.price", ftypes.DOUBLE, nil, nil, nil, "The price of the new order.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price_decimals = ProtoField.new("Price Decimals", "tadawul.saudiexchange.totalview.itch.v1.9.composite.pricedecimals", ftypes.UINT32, nil, nil, nil, "The number of decimals for Price values in subsequent messages for this Orderbook.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price_start = ProtoField.new("Price Start", "tadawul.saudiexchange.totalview.itch.v1.9.composite.pricestart", ftypes.UINT32, nil, nil, nil, "Start of Price for this Tick Size (i.e. Tick Size applies at and above this Price). Uses Price Decimals.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price_tick_size = ProtoField.new("Price Tick Size", "tadawul.saudiexchange.totalview.itch.v1.9.composite.priceticksize", ftypes.UINT32, nil, nil, nil, "Size of the Price Tick. Uses Price Decimals.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price_tick_size_table_id = ProtoField.new("Price Tick Size Table Id", "tadawul.saudiexchange.totalview.itch.v1.9.composite.priceticksizetableid", ftypes.UINT32, nil, nil, nil, "Indicates the Tick Size Table id. Referenced by Orderbook Directory [R] messages.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price_type = ProtoField.new("Price Type", "tadawul.saudiexchange.totalview.itch.v1.9.composite.pricetype", ftypes.STRING, nil, nil, nil, "Orderbook Price Types")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.printable = ProtoField.new("Printable", "tadawul.saudiexchange.totalview.itch.v1.9.composite.printable", ftypes.STRING, nil, nil, nil, "Indicates if the execution should be reflected in volume calculations. 'N' = Non Printable. 'Y' = Printable.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.put_call = ProtoField.new("Put Call", "tadawul.saudiexchange.totalview.itch.v1.9.composite.putcall", ftypes.STRING, nil, nil, nil, "'P' for put, 'C' for call options. '<space>' for no put or call.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.quantity = ProtoField.new("Quantity", "tadawul.saudiexchange.totalview.itch.v1.9.composite.quantity", ftypes.DOUBLE, nil, nil, nil, "The total quantity of the order being added to the book.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.quantity_start = ProtoField.new("Quantity Start", "tadawul.saudiexchange.totalview.itch.v1.9.composite.quantitystart", ftypes.UINT64, nil, nil, nil, "Start of Quantity for this Tick Size (i.e. Tick Size applies at and above this Quantity).")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.quantity_tick_size = ProtoField.new("Quantity Tick Size", "tadawul.saudiexchange.totalview.itch.v1.9.composite.quantityticksize", ftypes.UINT64, nil, nil, nil, "Size of the Quantity Tick.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.quantity_tick_size_table_id = ProtoField.new("Quantity Tick Size Table Id", "tadawul.saudiexchange.totalview.itch.v1.9.composite.quantityticksizetableid", ftypes.UINT32, nil, nil, nil, "Indicates the Tick Size Table id. Referenced by Orderbook Directory [R] messages.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.quotation_basis = ProtoField.new("Quotation Basis", "tadawul.saudiexchange.totalview.itch.v1.9.composite.quotationbasis", ftypes.STRING, nil, nil, nil, "Quotation Basis indicator. Blank if not set.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.reference = ProtoField.new("Reference", "tadawul.saudiexchange.totalview.itch.v1.9.composite.reference", ftypes.STRING, nil, nil, nil, "Reference for news item associated object (e.g. a URL, file pathname). Maximum 200 characters plus null terminator.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "tadawul.saudiexchange.totalview.itch.v1.9.composite.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "tadawul.saudiexchange.totalview.itch.v1.9.composite.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.requested_session = ProtoField.new("Requested Session", "tadawul.saudiexchange.totalview.itch.v1.9.composite.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.sec_code = ProtoField.new("Sec Code", "tadawul.saudiexchange.totalview.itch.v1.9.composite.seccode", ftypes.STRING, nil, nil, nil, "Security code.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.second = ProtoField.new("Second", "tadawul.saudiexchange.totalview.itch.v1.9.composite.second", ftypes.UINT32, nil, nil, nil, "Number of seconds since midnight of the start of the trading day (see section 5.1).")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "tadawul.saudiexchange.totalview.itch.v1.9.composite.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.server_packet_type = ProtoField.new("Packet Type", "tadawul.saudiexchange.totalview.itch.v1.9.composite.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.side = ProtoField.new("Side", "tadawul.saudiexchange.totalview.itch.v1.9.composite.side", ftypes.STRING, nil, nil, nil, "Buy Sell Indicator")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.strike_interval = ProtoField.new("Strike Interval", "tadawul.saudiexchange.totalview.itch.v1.9.composite.strikeinterval", ftypes.UINT32, nil, nil, nil, "The strike price interval for the Option. A strike price interval describes the minimum price step for strike price. A value of 0.05 means a strike price of 1.05 or 1.10 is valid, not 1.01. This field uses the StrikePriceDecimal field for decoding (Refer to section 2.1).")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.strike_price = ProtoField.new("Strike Price", "tadawul.saudiexchange.totalview.itch.v1.9.composite.strikeprice", ftypes.UINT32, nil, nil, nil, "The strike price for the Option. This field uses the StrikePriceDecimal field for decoding (Refer to section 2.1).")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.strike_price_decimal = ProtoField.new("Strike Price Decimal", "tadawul.saudiexchange.totalview.itch.v1.9.composite.strikepricedecimal", ftypes.UINT32, nil, nil, nil, "The number of decimals for the StrikePrice and StrikeInterval fields in this message.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.theoretical_opening_price = ProtoField.new("Theoretical Opening Price", "tadawul.saudiexchange.totalview.itch.v1.9.composite.theoreticalopeningprice", ftypes.DOUBLE, nil, nil, nil, "The current opening price for this orderbook.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.theoretical_opening_quantity = ProtoField.new("Theoretical Opening Quantity", "tadawul.saudiexchange.totalview.itch.v1.9.composite.theoreticalopeningquantity", ftypes.DOUBLE, nil, nil, nil, "The total quantity eligible to be matched at the current Theoretical Opening Price.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.title = ProtoField.new("Title", "tadawul.saudiexchange.totalview.itch.v1.9.composite.title", ftypes.STRING, nil, nil, nil, "News Title. Maximum 80 characters plus null terminator.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.trade_indicator = ProtoField.new("Trade Indicator", "tadawul.saudiexchange.totalview.itch.v1.9.composite.tradeindicator", ftypes.STRING, nil, nil, nil, "Trade Indicators")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.trading_action_reason = ProtoField.new("Trading Action Reason", "tadawul.saudiexchange.totalview.itch.v1.9.composite.tradingactionreason", ftypes.STRING, nil, nil, nil, "Trading Action Reasons")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.trading_state = ProtoField.new("Trading State", "tadawul.saudiexchange.totalview.itch.v1.9.composite.tradingstate", ftypes.STRING, nil, nil, nil, "Current trading state for orderbook.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.underlying_orderbook = ProtoField.new("Underlying Orderbook", "tadawul.saudiexchange.totalview.itch.v1.9.composite.underlyingorderbook", ftypes.UINT32, nil, nil, nil, "Unique orderbook for underlying market identifier.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "tadawul.saudiexchange.totalview.itch.v1.9.composite.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "The unsequenced (client to server) message carried by the packet, opaque bytes unless an application source dispatches it")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "tadawul.saudiexchange.totalview.itch.v1.9.composite.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.username = ProtoField.new("Username", "tadawul.saudiexchange.totalview.itch.v1.9.composite.username", ftypes.STRING, nil, nil, nil, "Session username")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.value = ProtoField.new("Value", "tadawul.saudiexchange.totalview.itch.v1.9.composite.value", ftypes.UINT64, nil, nil, nil, "Index Value (see section 2.2).")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.weight = ProtoField.new("Weight", "tadawul.saudiexchange.totalview.itch.v1.9.composite.weight", ftypes.UINT32, nil, nil, nil, "Index member's relative weight based on the number of shares issued.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.yield = ProtoField.new("Yield", "tadawul.saudiexchange.totalview.itch.v1.9.composite.yield", ftypes.DOUBLE, nil, nil, nil, "The yield of the new order.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.yield_decimals = ProtoField.new("Yield Decimals", "tadawul.saudiexchange.totalview.itch.v1.9.composite.yielddecimals", ftypes.UINT32, nil, nil, nil, "The number of decimals for Yield values in subsequent messages for this Orderbook.")

-- Tadawul SaudiExchange TotalView Itch 1.9.Composite Framing
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.client_packet = ProtoField.new("Packet", "tadawul.saudiexchange.totalview.itch.v1.9.composite.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.client_packet_header = ProtoField.new("Packet Header", "tadawul.saudiexchange.totalview.itch.v1.9.composite.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "tadawul.saudiexchange.totalview.itch.v1.9.composite.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.server_packet = ProtoField.new("Packet", "tadawul.saudiexchange.totalview.itch.v1.9.composite.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.server_packet_header = ProtoField.new("Packet Header", "tadawul.saudiexchange.totalview.itch.v1.9.composite.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "tadawul.saudiexchange.totalview.itch.v1.9.composite.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Tadawul SaudiExchange TotalView 1.9.Composite Application Messages
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.add_order_message = ProtoField.new("Add Order Message", "tadawul.saudiexchange.totalview.itch.v1.9.composite.addordermessage", ftypes.STRING, nil, nil, nil, "An order has been added to the book.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.best_bid_offer_message = ProtoField.new("Best Bid Offer Message", "tadawul.saudiexchange.totalview.itch.v1.9.composite.bestbidoffermessage", ftypes.STRING, nil, nil, nil, "The top-of-book has changed for an Orderbook.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.index_member_directory_message = ProtoField.new("Index Member Directory Message", "tadawul.saudiexchange.totalview.itch.v1.9.composite.indexmemberdirectorymessage", ftypes.STRING, nil, nil, nil, "Provides a member of an Index.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.index_value_message = ProtoField.new("Index Value Message", "tadawul.saudiexchange.totalview.itch.v1.9.composite.indexvaluemessage", ftypes.STRING, nil, nil, nil, "The value of an Index has been updated.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.indicative_price_quantity_message = ProtoField.new("Indicative Price Quantity Message", "tadawul.saudiexchange.totalview.itch.v1.9.composite.indicativepricequantitymessage", ftypes.STRING, nil, nil, nil, "Theoretical Opening Price has changed for a book.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.news_message = ProtoField.new("News Message", "tadawul.saudiexchange.totalview.itch.v1.9.composite.newsmessage", ftypes.STRING, nil, nil, nil, "A News item has been published by the exchange.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.order_delete_message = ProtoField.new("Order Delete Message", "tadawul.saudiexchange.totalview.itch.v1.9.composite.orderdeletemessage", ftypes.STRING, nil, nil, nil, "An order in the book has been removed.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.order_executed_message = ProtoField.new("Order Executed Message", "tadawul.saudiexchange.totalview.itch.v1.9.composite.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "An order in the book has been traded at its resting Price.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.order_executed_with_price_message = ProtoField.new("Order Executed With Price Message", "tadawul.saudiexchange.totalview.itch.v1.9.composite.orderexecutedwithpricemessage", ftypes.STRING, nil, nil, nil, "An order in the book has been traded at the specified Price.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.order_replace_message = ProtoField.new("Order Replace Message", "tadawul.saudiexchange.totalview.itch.v1.9.composite.orderreplacemessage", ftypes.STRING, nil, nil, nil, "An order in the book has been updated.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.orderbook_directory_message = ProtoField.new("Orderbook Directory Message", "tadawul.saudiexchange.totalview.itch.v1.9.composite.orderbookdirectorymessage", ftypes.STRING, nil, nil, nil, "Reference data for an Orderbook.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.orderbook_price_message = ProtoField.new("Orderbook Price Message", "tadawul.saudiexchange.totalview.itch.v1.9.composite.orderbookpricemessage", ftypes.STRING, nil, nil, nil, "A reference/close/settlement price has changed for a book.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.orderbook_trading_action_message = ProtoField.new("Orderbook Trading Action Message", "tadawul.saudiexchange.totalview.itch.v1.9.composite.orderbooktradingactionmessage", ftypes.STRING, nil, nil, nil, "Suspension/unsuspension of an Orderbook.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price_tick_size_message = ProtoField.new("Price Tick Size Message", "tadawul.saudiexchange.totalview.itch.v1.9.composite.priceticksizemessage", ftypes.STRING, nil, nil, nil, "Price tick table for one or more Orderbooks.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.quantity_tick_size_message = ProtoField.new("Quantity Tick Size Message", "tadawul.saudiexchange.totalview.itch.v1.9.composite.quantityticksizemessage", ftypes.STRING, nil, nil, nil, "Quantity tick table for one or more Orderbooks.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.system_event_message = ProtoField.new("System Event Message", "tadawul.saudiexchange.totalview.itch.v1.9.composite.systemeventmessage", ftypes.STRING, nil, nil, nil, "Trading system event has been triggered.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.timestamp_seconds_message = ProtoField.new("Timestamp Seconds Message", "tadawul.saudiexchange.totalview.itch.v1.9.composite.timestampsecondsmessage", ftypes.STRING, nil, nil, nil, "Number of seconds since midnight of the start of the trading day.")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.trade_message = ProtoField.new("Trade Message", "tadawul.saudiexchange.totalview.itch.v1.9.composite.trademessage", ftypes.STRING, nil, nil, nil, "A quantity not published in the book has been traded.")

-- Tadawul SaudiExchange TotalView 1.9.Composite Session Messages
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "tadawul.saudiexchange.totalview.itch.v1.9.composite.clientheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.debug_packet = ProtoField.new("Debug Packet", "tadawul.saudiexchange.totalview.itch.v1.9.composite.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.end_of_session = ProtoField.new("End Of Session", "tadawul.saudiexchange.totalview.itch.v1.9.composite.endofsession", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "tadawul.saudiexchange.totalview.itch.v1.9.composite.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "tadawul.saudiexchange.totalview.itch.v1.9.composite.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.login_request_packet = ProtoField.new("Login Request Packet", "tadawul.saudiexchange.totalview.itch.v1.9.composite.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.logout_request = ProtoField.new("Logout Request", "tadawul.saudiexchange.totalview.itch.v1.9.composite.logoutrequest", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "tadawul.saudiexchange.totalview.itch.v1.9.composite.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "tadawul.saudiexchange.totalview.itch.v1.9.composite.serverheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "tadawul.saudiexchange.totalview.itch.v1.9.composite.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Tadawul SaudiExchange TotalView Itch 1.9.Composite Generated Fields
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "tadawul.saudiexchange.totalview.itch.v1.9.composite.sequenceddatapacketsequencenumber", ftypes.UINT64)
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.timestamp = ProtoField.new("Timestamp", "tadawul.saudiexchange.totalview.itch.v1.9.composite.timestamp", ftypes.UINT64)
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.scaled_best_bid = ProtoField.new("Scaled Best Bid", "tadawul.saudiexchange.totalview.itch.v1.9.composite.scaledbestbid", ftypes.DOUBLE)
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.scaled_best_offer = ProtoField.new("Scaled Best Offer", "tadawul.saudiexchange.totalview.itch.v1.9.composite.scaledbestoffer", ftypes.DOUBLE)
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.scaled_execution_price = ProtoField.new("Scaled Execution Price", "tadawul.saudiexchange.totalview.itch.v1.9.composite.scaledexecutionprice", ftypes.DOUBLE)
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.scaled_execution_yield = ProtoField.new("Scaled Execution Yield", "tadawul.saudiexchange.totalview.itch.v1.9.composite.scaledexecutionyield", ftypes.DOUBLE)
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.scaled_price = ProtoField.new("Scaled Price", "tadawul.saudiexchange.totalview.itch.v1.9.composite.scaledprice", ftypes.DOUBLE)
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.scaled_theoretical_opening_price = ProtoField.new("Scaled Theoretical Opening Price", "tadawul.saudiexchange.totalview.itch.v1.9.composite.scaledtheoreticalopeningprice", ftypes.DOUBLE)
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.scaled_yield = ProtoField.new("Scaled Yield", "tadawul.saudiexchange.totalview.itch.v1.9.composite.scaledyield", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.experts.not_a_number = ProtoExpert.new("tadawul.saudiexchange.totalview.itch.v1.9.composite.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.experts.undecoded = ProtoExpert.new("tadawul.saudiexchange.totalview.itch.v1.9.composite.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.experts.trailing_bytes = ProtoExpert.new("tadawul.saudiexchange.totalview.itch.v1.9.composite.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.experts.packet_length_too_small = ProtoExpert.new("tadawul.saudiexchange.totalview.itch.v1.9.composite.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Tadawul SaudiExchange TotalView Itch 1.9.Composite Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp_format = 3

-- Scaled Price format (true = decimal-scaled, false = raw mantissa)
tadawul_saudiexchange_totalview_itch_v1_9_composite.format_decimals = true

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

-- Tadawul SaudiExchange TotalView Itch 1.9.Composite Element Dissection Options
show.records = true
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.sequences = true

-- Register Tadawul SaudiExchange TotalView Itch 1.9.Composite Show Options
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.resolve_records = Pref.bool("Store Records", show.records, "Cache records and resolve cross-packet lookups")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs_changed()

  -- Check if preferences have changed
  if show.records ~= omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.resolve_records then
    show.records = omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.resolve_records
  end
  if show.application_messages ~= omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.show_application_messages then
    show.application_messages = omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.show_application_messages
  end
  if show.headers ~= omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.show_headers then
    show.headers = omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.show_headers
  end
  if show.session_messages ~= omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.show_session_messages then
    show.session_messages = omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.show_session_messages
  end
  if show.structs ~= omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.show_structs then
    show.structs = omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.show_structs
  end
  if show.sequences ~= omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.show_sequences then
    show.sequences = omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.show_sequences
  end
  if tadawul_saudiexchange_totalview_itch_v1_9_composite.format_decimals ~= omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.format_decimals then
    tadawul_saudiexchange_totalview_itch_v1_9_composite.format_decimals = omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.format_decimals
  end
  if tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp_format ~= omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.timestamp_format then
    tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp_format = omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.timestamp_format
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
tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation = {}
tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
tadawul_saudiexchange_totalview_itch_v1_9_composite.stream_frame = nil
tadawul_saudiexchange_totalview_itch_v1_9_composite.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.data = function(packet)
  local key = tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.key(packet)
  local data = tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, second = { last = nil, frames = {} }, orderbook_directory_message = {}, add_order_message = {}, sequence = { next = nil, frames = {} } }
    tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.current = nil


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
-- Tadawul SaudiExchange TotalView Itch 1.9.Composite Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

tadawul_saudiexchange_totalview_itch_v1_9_composite.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

tadawul_saudiexchange_totalview_itch_v1_9_composite.accepted_session = {}

-- Size: Accepted Session
tadawul_saudiexchange_totalview_itch_v1_9_composite.accepted_session.size = 10

-- Display: Accepted Session
tadawul_saudiexchange_totalview_itch_v1_9_composite.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
tadawul_saudiexchange_totalview_itch_v1_9_composite.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.accepted_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Bid: The current best buy price.

tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid = {}

-- Size: Best Bid
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid.size = 4

-- Parse: Best Bid
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid.parse = TvbRange.uint

-- Display: Best Bid
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid.display = function(raw, value)
  -- Check null sentinel value
  if raw == 2147483647 then
    return "Best Bid: No Value"
  end

  return "Best Bid: "..value
end

-- Translate: Best Bid
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid.translate = function(raw)
  -- Check null sentinel value
  if raw == 2147483647 then
    return 0/0
  end

  return raw/100
end

-- Dissect: Best Bid
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid.size
  local range = buffer(offset, length)
  local raw = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid.parse(range)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid.translate(raw)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.best_bid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Bid Size: Total quantity at the best buy price.

tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid_size = {}

-- Size: Best Bid Size
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid_size.size = 8

-- Parse: Best Bid Size
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid_size.parse = TvbRange.uint64

-- Display: Best Bid Size
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid_size.display = function(value)
  return "Best Bid Size: "..value
end

-- Dissect: Best Bid Size
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid_size.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid_size.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.best_bid_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Offer: The current best sell price.

tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer = {}

-- Size: Best Offer
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer.size = 4

-- Parse: Best Offer
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer.parse = TvbRange.uint

-- Display: Best Offer
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer.display = function(raw, value)
  -- Check null sentinel value
  if raw == 2147483647 then
    return "Best Offer: No Value"
  end

  return "Best Offer: "..value
end

-- Translate: Best Offer
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer.translate = function(raw)
  -- Check null sentinel value
  if raw == 2147483647 then
    return 0/0
  end

  return raw/100
end

-- Dissect: Best Offer
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer.size
  local range = buffer(offset, length)
  local raw = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer.parse(range)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer.translate(raw)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.best_offer, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Offer Size: Total quantity at the best sell price.

tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer_size = {}

-- Size: Best Offer Size
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer_size.size = 8

-- Parse: Best Offer Size
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer_size.parse = TvbRange.uint64

-- Display: Best Offer Size
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer_size.display = function(value)
  return "Best Offer Size: "..value
end

-- Dissect: Best Offer Size
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer_size.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer_size.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer_size.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.best_offer_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Packet Type: Code identifying this packet type sent by the client

tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_type = {}

-- Size: Client Packet Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_type.size = 1

-- Parse: Client Packet Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_type.display = function(value)
  return tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_type.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_type.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cross Type: Cross Types

tadawul_saudiexchange_totalview_itch_v1_9_composite.cross_type = {}

-- Size: Cross Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.cross_type.size = 1

-- Parse: Cross Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.cross_type.parse = TvbRange.string

-- Display: Cross Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.cross_type.display = function(value)
  if value == "O" then
    return "Cross Type: Opening Auction Pre Open (O)"
  end
  if value == "I" then
    return "Cross Type: Intraday Auction (I)"
  end
  if value == "C" then
    return "Cross Type: Closing Auction Pre Close (C)"
  end
  if value == " " then
    return "Cross Type: No Auction (<whitespace>)"
  end

  return "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.cross_type.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.cross_type.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.cross_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Currency: Trading currency.

tadawul_saudiexchange_totalview_itch_v1_9_composite.currency = {}

-- Size: Currency
tadawul_saudiexchange_totalview_itch_v1_9_composite.currency.size = 3

-- Display: Currency
tadawul_saudiexchange_totalview_itch_v1_9_composite.currency.display = function(value)
  return "Currency: "..value
end

-- Dissect: Currency
tadawul_saudiexchange_totalview_itch_v1_9_composite.currency.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Debug Text: Free form human readable text

tadawul_saudiexchange_totalview_itch_v1_9_composite.debug_text = {}

-- Display: Debug Text
tadawul_saudiexchange_totalview_itch_v1_9_composite.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
tadawul_saudiexchange_totalview_itch_v1_9_composite.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.debug_text, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Delisting Or Maturity Date: YYYYMMDD.

tadawul_saudiexchange_totalview_itch_v1_9_composite.delisting_or_maturity_date = {}

-- Size: Delisting Or Maturity Date
tadawul_saudiexchange_totalview_itch_v1_9_composite.delisting_or_maturity_date.size = 4

-- Parse: Delisting Or Maturity Date
tadawul_saudiexchange_totalview_itch_v1_9_composite.delisting_or_maturity_date.parse = TvbRange.uint

-- Display: Delisting Or Maturity Date
tadawul_saudiexchange_totalview_itch_v1_9_composite.delisting_or_maturity_date.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Delisting Or Maturity Date: No Value"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Delisting Or Maturity Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Delisting Or Maturity Date
tadawul_saudiexchange_totalview_itch_v1_9_composite.delisting_or_maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.delisting_or_maturity_date.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.delisting_or_maturity_date.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.delisting_or_maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.delisting_or_maturity_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Code: System Event Codes

tadawul_saudiexchange_totalview_itch_v1_9_composite.event_code = {}

-- Size: Event Code
tadawul_saudiexchange_totalview_itch_v1_9_composite.event_code.size = 1

-- Parse: Event Code
tadawul_saudiexchange_totalview_itch_v1_9_composite.event_code.parse = TvbRange.string

-- Display: Event Code
tadawul_saudiexchange_totalview_itch_v1_9_composite.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Market Hours (Q)",
  ["M"] = "Event Code: End Of Market Hours (M)",
  ["V"] = "Event Code: Scheduled Auction Starts (V)",
  ["U"] = "Event Code: Scheduled Auction Ends (U)",
  ["T"] = "Event Code: Trade At Last Session Starts (T)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
  ["B"] = "Event Code: Start Of Buy In Session (B)",
  ["c"] = "Event Code: Buy In Cutoff (c)",
  ["b"] = "Event Code: End Of Buy In Session (b)",
  ["N"] = "Event Code: Start Of Negdeal Only Session (N)",
  ["n"] = "Event Code: Start Of Nd No Tplus 0 Session (n)",
  ["I"] = "Event Code: Rejoin (I)",
}

tadawul_saudiexchange_totalview_itch_v1_9_composite.event_code.display = function(value)
  return tadawul_saudiexchange_totalview_itch_v1_9_composite.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
tadawul_saudiexchange_totalview_itch_v1_9_composite.event_code.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.event_code.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.event_code.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.event_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Executed Quantity: The number of shares executed.

tadawul_saudiexchange_totalview_itch_v1_9_composite.executed_quantity = {}

-- Size: Executed Quantity
tadawul_saudiexchange_totalview_itch_v1_9_composite.executed_quantity.size = 8

-- Parse: Executed Quantity
tadawul_saudiexchange_totalview_itch_v1_9_composite.executed_quantity.parse = TvbRange.uint64

-- Display: Executed Quantity
tadawul_saudiexchange_totalview_itch_v1_9_composite.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Translate: Executed Quantity
tadawul_saudiexchange_totalview_itch_v1_9_composite.executed_quantity.translate = function(raw)
  return raw:tonumber()
end

-- Dissect: Executed Quantity
tadawul_saudiexchange_totalview_itch_v1_9_composite.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.executed_quantity.size
  local range = buffer(offset, length)
  local raw = tadawul_saudiexchange_totalview_itch_v1_9_composite.executed_quantity.parse(range)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.executed_quantity.translate(raw)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Execution Price: The price at which the execution occurred.

tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_price = {}

-- Size: Execution Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_price.size = 4

-- Parse: Execution Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_price.parse = TvbRange.uint

-- Display: Execution Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_price.display = function(value)
  return "Execution Price: "..value
end

-- Translate: Execution Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_price.translate = function(raw)
  return raw/100
end

-- Dissect: Execution Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_price.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_price.size
  local range = buffer(offset, length)
  local raw = tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_price.parse(range)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_price.translate(raw)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.execution_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Execution Yield: The yield at which the execution occurred.

tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_yield = {}

-- Size: Execution Yield
tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_yield.size = 4

-- Parse: Execution Yield
tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_yield.parse = TvbRange.uint

-- Display: Execution Yield
tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_yield.display = function(raw, value)
  -- Check null sentinel value
  if raw == 2147483647 then
    return "Execution Yield: No Value"
  end

  return "Execution Yield: "..value
end

-- Translate: Execution Yield
tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_yield.translate = function(raw)
  -- Check null sentinel value
  if raw == 2147483647 then
    return 0/0
  end

  return raw
end

-- Dissect: Execution Yield
tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_yield.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_yield.size
  local range = buffer(offset, length)
  local raw = tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_yield.parse(range)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_yield.translate(raw)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_yield.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.execution_yield, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Group: ID for symbol grouping (i.e. Board). Will be blank (i.e. padded with spaces) if the event
-- applies at system level (i.e. it does not apply to a Group).

tadawul_saudiexchange_totalview_itch_v1_9_composite.group = {}

-- Size: Group
tadawul_saudiexchange_totalview_itch_v1_9_composite.group.size = 20

-- Display: Group
tadawul_saudiexchange_totalview_itch_v1_9_composite.group.display = function(value)
  return "Group: "..value
end

-- Dissect: Group
tadawul_saudiexchange_totalview_itch_v1_9_composite.group.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.group.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Orderbook: Unique orderbook identifier for index.

tadawul_saudiexchange_totalview_itch_v1_9_composite.index_orderbook = {}

-- Size: Index Orderbook
tadawul_saudiexchange_totalview_itch_v1_9_composite.index_orderbook.size = 4

-- Parse: Index Orderbook
tadawul_saudiexchange_totalview_itch_v1_9_composite.index_orderbook.parse = TvbRange.uint

-- Lookup: Index Orderbook
tadawul_saudiexchange_totalview_itch_v1_9_composite.index_orderbook.lookup = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.index_orderbook.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.index_orderbook.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.index_orderbook.display(value, buffer, offset, packet, parent)

  if not show.records then
    tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.current = nil
    tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.index_orderbook, range, value, display)

    return offset + length, value
  end

  -- Lookup Orderbook Directory Message record
  local record = tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.current.orderbook_directory_message[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.current = record
  if record ~= nil and record.instrument ~= nil then
    display = "Index Orderbook: " .. tostring(record.instrument) .. " (" .. tostring(value) .. ")"
  end

  local field_tree = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.index_orderbook, range, value, display)

  if record ~= nil then
    if record.isin ~= nil then
      local entry_isin = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.isin, record.isin)
      tree.set_generated(entry_isin)
    end
    if record.sec_code ~= nil then
      local entry_sec_code = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.sec_code, record.sec_code)
      tree.set_generated(entry_sec_code)
    end
    if record.currency ~= nil then
      local entry_currency = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.currency, record.currency)
      tree.set_generated(entry_currency)
    end
    if record.group ~= nil then
      local entry_group = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.group, record.group)
      tree.set_generated(entry_group)
    end
    if record.minimum_quantity ~= nil then
      local entry_minimum_quantity = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.minimum_quantity, record.minimum_quantity)
      tree.set_generated(entry_minimum_quantity)
    end
    if record.quantity_tick_size_table_id ~= nil then
      local entry_quantity_tick_size_table_id = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.quantity_tick_size_table_id, record.quantity_tick_size_table_id)
      tree.set_generated(entry_quantity_tick_size_table_id)
    end
    if record.price_tick_size_table_id ~= nil then
      local entry_price_tick_size_table_id = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price_tick_size_table_id, record.price_tick_size_table_id)
      tree.set_generated(entry_price_tick_size_table_id)
    end
    if record.price_decimals ~= nil then
      local entry_price_decimals = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price_decimals, record.price_decimals)
      tree.set_generated(entry_price_decimals)
    end
    if record.delisting_or_maturity_date ~= nil then
      local entry_delisting_or_maturity_date = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.delisting_or_maturity_date, record.delisting_or_maturity_date)
      tree.set_generated(entry_delisting_or_maturity_date)
    end
    if record.quotation_basis ~= nil then
      local entry_quotation_basis = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.quotation_basis, record.quotation_basis)
      tree.set_generated(entry_quotation_basis)
    end
    if record.instrument ~= nil then
      local entry_instrument = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.instrument, record.instrument)
      tree.set_generated(entry_instrument)
    end
    if record.underlying_orderbook ~= nil then
      local entry_underlying_orderbook = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.underlying_orderbook, record.underlying_orderbook)
      tree.set_generated(entry_underlying_orderbook)
    end
    if record.strike_price ~= nil then
      local entry_strike_price = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.strike_price, record.strike_price)
      tree.set_generated(entry_strike_price)
    end
    if record.strike_interval ~= nil then
      local entry_strike_interval = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.strike_interval, record.strike_interval)
      tree.set_generated(entry_strike_interval)
    end
    if record.strike_price_decimal ~= nil then
      local entry_strike_price_decimal = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.strike_price_decimal, record.strike_price_decimal)
      tree.set_generated(entry_strike_price_decimal)
    end
    if record.put_call ~= nil then
      local entry_put_call = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.put_call, record.put_call)
      tree.set_generated(entry_put_call)
    end
    if record.yield_decimals ~= nil then
      local entry_yield_decimals = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.yield_decimals, record.yield_decimals)
      tree.set_generated(entry_yield_decimals)
    end
    if record.open_interest ~= nil then
      local entry_open_interest = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.open_interest, record.open_interest)
      tree.set_generated(entry_open_interest)
    end
  end

  return offset + length, value, record
end

-- Display: Index Orderbook
tadawul_saudiexchange_totalview_itch_v1_9_composite.index_orderbook.display = function(value)
  return "Index Orderbook: "..value
end

-- Dissect: Index Orderbook
tadawul_saudiexchange_totalview_itch_v1_9_composite.index_orderbook.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.index_orderbook.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.index_orderbook.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.index_orderbook.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.index_orderbook, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument: The instrument type code.

tadawul_saudiexchange_totalview_itch_v1_9_composite.instrument = {}

-- Size: Instrument
tadawul_saudiexchange_totalview_itch_v1_9_composite.instrument.size = 12

-- Display: Instrument
tadawul_saudiexchange_totalview_itch_v1_9_composite.instrument.display = function(value)
  return "Instrument: "..value
end

-- Dissect: Instrument
tadawul_saudiexchange_totalview_itch_v1_9_composite.instrument.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.instrument.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.instrument.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.instrument, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Isin: ISIN code.

tadawul_saudiexchange_totalview_itch_v1_9_composite.isin = {}

-- Size: Isin
tadawul_saudiexchange_totalview_itch_v1_9_composite.isin.size = 12

-- Display: Isin
tadawul_saudiexchange_totalview_itch_v1_9_composite.isin.display = function(value)
  return "Isin: "..value
end

-- Dissect: Isin
tadawul_saudiexchange_totalview_itch_v1_9_composite.isin.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.isin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.isin, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Language Code: Indicates the language in which the news is sent. 'AR' = Arabic. 'EN' = English.

tadawul_saudiexchange_totalview_itch_v1_9_composite.language_code = {}

-- Size: Language Code
tadawul_saudiexchange_totalview_itch_v1_9_composite.language_code.size = 2

-- Display: Language Code
tadawul_saudiexchange_totalview_itch_v1_9_composite.language_code.labels = {
  ["AR"] = "Language Code: Arabic (AR)",
  ["EN"] = "Language Code: English (EN)",
}

tadawul_saudiexchange_totalview_itch_v1_9_composite.language_code.display = function(value)
  return tadawul_saudiexchange_totalview_itch_v1_9_composite.language_code.labels[value] or "Language Code: Unknown("..value..")"
end

-- Dissect: Language Code
tadawul_saudiexchange_totalview_itch_v1_9_composite.language_code.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.language_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.language_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.language_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Match Number: The unique match identifier.

tadawul_saudiexchange_totalview_itch_v1_9_composite.match_number = {}

-- Size: Match Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.match_number.size = 8

-- Parse: Match Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.match_number.parse = TvbRange.uint64

-- Display: Match Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.match_number.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.match_number.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.match_number.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.match_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Member Orderbook: Unique orderbook identifier for member.

tadawul_saudiexchange_totalview_itch_v1_9_composite.member_orderbook = {}

-- Size: Member Orderbook
tadawul_saudiexchange_totalview_itch_v1_9_composite.member_orderbook.size = 4

-- Parse: Member Orderbook
tadawul_saudiexchange_totalview_itch_v1_9_composite.member_orderbook.parse = TvbRange.uint

-- Lookup: Member Orderbook
tadawul_saudiexchange_totalview_itch_v1_9_composite.member_orderbook.lookup = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.member_orderbook.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.member_orderbook.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.member_orderbook.display(value, buffer, offset, packet, parent)

  if not show.records then
    tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.current = nil
    tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.member_orderbook, range, value, display)

    return offset + length, value
  end

  -- Lookup Orderbook Directory Message record
  local record = tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.current.orderbook_directory_message[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.current = record
  if record ~= nil and record.instrument ~= nil then
    display = "Member Orderbook: " .. tostring(record.instrument) .. " (" .. tostring(value) .. ")"
  end

  local field_tree = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.member_orderbook, range, value, display)

  if record ~= nil then
    if record.isin ~= nil then
      local entry_isin = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.isin, record.isin)
      tree.set_generated(entry_isin)
    end
    if record.sec_code ~= nil then
      local entry_sec_code = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.sec_code, record.sec_code)
      tree.set_generated(entry_sec_code)
    end
    if record.currency ~= nil then
      local entry_currency = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.currency, record.currency)
      tree.set_generated(entry_currency)
    end
    if record.group ~= nil then
      local entry_group = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.group, record.group)
      tree.set_generated(entry_group)
    end
    if record.minimum_quantity ~= nil then
      local entry_minimum_quantity = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.minimum_quantity, record.minimum_quantity)
      tree.set_generated(entry_minimum_quantity)
    end
    if record.quantity_tick_size_table_id ~= nil then
      local entry_quantity_tick_size_table_id = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.quantity_tick_size_table_id, record.quantity_tick_size_table_id)
      tree.set_generated(entry_quantity_tick_size_table_id)
    end
    if record.price_tick_size_table_id ~= nil then
      local entry_price_tick_size_table_id = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price_tick_size_table_id, record.price_tick_size_table_id)
      tree.set_generated(entry_price_tick_size_table_id)
    end
    if record.price_decimals ~= nil then
      local entry_price_decimals = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price_decimals, record.price_decimals)
      tree.set_generated(entry_price_decimals)
    end
    if record.delisting_or_maturity_date ~= nil then
      local entry_delisting_or_maturity_date = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.delisting_or_maturity_date, record.delisting_or_maturity_date)
      tree.set_generated(entry_delisting_or_maturity_date)
    end
    if record.quotation_basis ~= nil then
      local entry_quotation_basis = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.quotation_basis, record.quotation_basis)
      tree.set_generated(entry_quotation_basis)
    end
    if record.instrument ~= nil then
      local entry_instrument = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.instrument, record.instrument)
      tree.set_generated(entry_instrument)
    end
    if record.underlying_orderbook ~= nil then
      local entry_underlying_orderbook = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.underlying_orderbook, record.underlying_orderbook)
      tree.set_generated(entry_underlying_orderbook)
    end
    if record.strike_price ~= nil then
      local entry_strike_price = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.strike_price, record.strike_price)
      tree.set_generated(entry_strike_price)
    end
    if record.strike_interval ~= nil then
      local entry_strike_interval = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.strike_interval, record.strike_interval)
      tree.set_generated(entry_strike_interval)
    end
    if record.strike_price_decimal ~= nil then
      local entry_strike_price_decimal = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.strike_price_decimal, record.strike_price_decimal)
      tree.set_generated(entry_strike_price_decimal)
    end
    if record.put_call ~= nil then
      local entry_put_call = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.put_call, record.put_call)
      tree.set_generated(entry_put_call)
    end
    if record.yield_decimals ~= nil then
      local entry_yield_decimals = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.yield_decimals, record.yield_decimals)
      tree.set_generated(entry_yield_decimals)
    end
    if record.open_interest ~= nil then
      local entry_open_interest = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.open_interest, record.open_interest)
      tree.set_generated(entry_open_interest)
    end
  end

  return offset + length, value, record
end

-- Display: Member Orderbook
tadawul_saudiexchange_totalview_itch_v1_9_composite.member_orderbook.display = function(value)
  return "Member Orderbook: "..value
end

-- Dissect: Member Orderbook
tadawul_saudiexchange_totalview_itch_v1_9_composite.member_orderbook.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.member_orderbook.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.member_orderbook.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.member_orderbook.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.member_orderbook, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Minimum Quantity: Minimum Quantity.

tadawul_saudiexchange_totalview_itch_v1_9_composite.minimum_quantity = {}

-- Size: Minimum Quantity
tadawul_saudiexchange_totalview_itch_v1_9_composite.minimum_quantity.size = 8

-- Parse: Minimum Quantity
tadawul_saudiexchange_totalview_itch_v1_9_composite.minimum_quantity.parse = TvbRange.uint64

-- Display: Minimum Quantity
tadawul_saudiexchange_totalview_itch_v1_9_composite.minimum_quantity.display = function(value)
  return "Minimum Quantity: "..value
end

-- Dissect: Minimum Quantity
tadawul_saudiexchange_totalview_itch_v1_9_composite.minimum_quantity.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.minimum_quantity.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.minimum_quantity.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.minimum_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.minimum_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nanoseconds: Nanoseconds since last Time Stamp seconds message (see section 5.1).

tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds = {}

-- Size: Nanoseconds
tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.size = 4

-- Parse: Nanoseconds
tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Order Number: The new reference number for the order at the time of replacement.

tadawul_saudiexchange_totalview_itch_v1_9_composite.new_order_number = {}

-- Size: New Order Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.new_order_number.size = 8

-- Parse: New Order Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.new_order_number.parse = TvbRange.uint64

-- Display: New Order Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.new_order_number.display = function(value)
  return "New Order Number: "..value
end

-- Dissect: New Order Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.new_order_number.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.new_order_number.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.new_order_number.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.new_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.new_order_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- News Id: Unique news item identifier.

tadawul_saudiexchange_totalview_itch_v1_9_composite.news_id = {}

-- Size: News Id
tadawul_saudiexchange_totalview_itch_v1_9_composite.news_id.size = 4

-- Parse: News Id
tadawul_saudiexchange_totalview_itch_v1_9_composite.news_id.parse = TvbRange.uint

-- Display: News Id
tadawul_saudiexchange_totalview_itch_v1_9_composite.news_id.display = function(value)
  return "News Id: "..value
end

-- Dissect: News Id
tadawul_saudiexchange_totalview_itch_v1_9_composite.news_id.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.news_id.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.news_id.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.news_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.news_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- News Text: News data. Maximum 810 characters plus null terminator.

tadawul_saudiexchange_totalview_itch_v1_9_composite.news_text = {}

-- Size: News Text
tadawul_saudiexchange_totalview_itch_v1_9_composite.news_text.size = function(buffer, offset)
  local maximum = 810
  local terminator = 0
  local length = 0
  while length < maximum and buffer(offset + length, 1):uint() ~= terminator do
    length = length + 1
  end
  -- consume the terminator byte itself when present
  if length < maximum and buffer:len() > offset + length and buffer(offset + length, 1):uint() == terminator then
    length = length + 1
  end

  return length
end

-- Display: News Text
tadawul_saudiexchange_totalview_itch_v1_9_composite.news_text.display = function(value)
  -- Check if field has value
  if value == "" then
    return "News Text: No Value"
  end

  return "News Text: "..value
end

-- Dissect: News Text
tadawul_saudiexchange_totalview_itch_v1_9_composite.news_text.dissect = function(buffer, offset, packet, parent)
  local maximum = 810
  local terminator = 0
  local length = 0
  while length < maximum and buffer(offset + length, 1):uint() ~= terminator do
    length = length + 1
  end
  -- consume the terminator byte itself when present
  if length < maximum and buffer:len() > offset + length and buffer(offset + length, 1):uint() == terminator then
    length = length + 1
  end

  local range = buffer(offset, length)
  local value = range:string()
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.news_text.display(value, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.news_text, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open Interest: The level of Open Interest for the security.

tadawul_saudiexchange_totalview_itch_v1_9_composite.open_interest = {}

-- Size: Open Interest
tadawul_saudiexchange_totalview_itch_v1_9_composite.open_interest.size = 4

-- Parse: Open Interest
tadawul_saudiexchange_totalview_itch_v1_9_composite.open_interest.parse = TvbRange.uint

-- Display: Open Interest
tadawul_saudiexchange_totalview_itch_v1_9_composite.open_interest.display = function(value)
  return "Open Interest: "..value
end

-- Dissect: Open Interest
tadawul_saudiexchange_totalview_itch_v1_9_composite.open_interest.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.open_interest.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.open_interest.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.open_interest.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.open_interest, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Number: The unique reference number assigned to the new order.

tadawul_saudiexchange_totalview_itch_v1_9_composite.order_number = {}

-- Size: Order Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_number.size = 8

-- Parse: Order Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_number.parse = TvbRange.uint64

-- Lookup: Order Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_number.lookup = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_number.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_number.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_number.display(value, buffer, offset, packet, parent)

  if not show.records then
    tadawul_saudiexchange_totalview_itch_v1_9_composite.add_order_message.current = nil
    tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.current = nil
    tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.order_number, range, value, display)

    return offset + length, value
  end

  -- Lookup Add Order Message record
  local record = tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.current.add_order_message[tostring(value)]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  tadawul_saudiexchange_totalview_itch_v1_9_composite.add_order_message.current = record

  -- Reach Orderbook Directory Message record through the Orderbook it keeps
  local through = nil
  if record ~= nil then
    through = tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.current.orderbook_directory_message[record.orderbook]
  end
  while through ~= nil and through.record_frame > packet.number do
    through = through.record_previous
  end
  tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.current = through
  if record ~= nil and record.orderbook ~= nil then
    display = "Order Number: " .. tostring(record.orderbook) .. " (" .. tostring(value) .. ")"
  end

  local field_tree = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.order_number, range, value, display)

  if record ~= nil then
    if record.orderbook ~= nil then
      local entry_orderbook = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.orderbook, record.orderbook)
      tree.set_generated(entry_orderbook)
    end
  end

  return offset + length, value, record
end

-- Display: Order Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_number.display = function(value)
  return "Order Number: "..value
end

-- Dissect: Order Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_number.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_number.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_number.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.order_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orderbook: Unique orderbook identifier.

tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook = {}

-- Size: Orderbook
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.size = 4

-- Parse: Orderbook
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.parse = TvbRange.uint

-- Lookup: Orderbook
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.lookup = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.display(value, buffer, offset, packet, parent)

  if not show.records then
    tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.current = nil
    tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.orderbook, range, value, display)

    return offset + length, value
  end

  -- Lookup Orderbook Directory Message record
  local record = tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.current.orderbook_directory_message[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.current = record
  if record ~= nil and record.instrument ~= nil then
    display = "Orderbook: " .. tostring(record.instrument) .. " (" .. tostring(value) .. ")"
  end

  local field_tree = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.orderbook, range, value, display)

  if record ~= nil then
    if record.isin ~= nil then
      local entry_isin = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.isin, record.isin)
      tree.set_generated(entry_isin)
    end
    if record.sec_code ~= nil then
      local entry_sec_code = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.sec_code, record.sec_code)
      tree.set_generated(entry_sec_code)
    end
    if record.currency ~= nil then
      local entry_currency = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.currency, record.currency)
      tree.set_generated(entry_currency)
    end
    if record.group ~= nil then
      local entry_group = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.group, record.group)
      tree.set_generated(entry_group)
    end
    if record.minimum_quantity ~= nil then
      local entry_minimum_quantity = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.minimum_quantity, record.minimum_quantity)
      tree.set_generated(entry_minimum_quantity)
    end
    if record.quantity_tick_size_table_id ~= nil then
      local entry_quantity_tick_size_table_id = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.quantity_tick_size_table_id, record.quantity_tick_size_table_id)
      tree.set_generated(entry_quantity_tick_size_table_id)
    end
    if record.price_tick_size_table_id ~= nil then
      local entry_price_tick_size_table_id = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price_tick_size_table_id, record.price_tick_size_table_id)
      tree.set_generated(entry_price_tick_size_table_id)
    end
    if record.price_decimals ~= nil then
      local entry_price_decimals = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price_decimals, record.price_decimals)
      tree.set_generated(entry_price_decimals)
    end
    if record.delisting_or_maturity_date ~= nil then
      local entry_delisting_or_maturity_date = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.delisting_or_maturity_date, record.delisting_or_maturity_date)
      tree.set_generated(entry_delisting_or_maturity_date)
    end
    if record.quotation_basis ~= nil then
      local entry_quotation_basis = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.quotation_basis, record.quotation_basis)
      tree.set_generated(entry_quotation_basis)
    end
    if record.instrument ~= nil then
      local entry_instrument = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.instrument, record.instrument)
      tree.set_generated(entry_instrument)
    end
    if record.underlying_orderbook ~= nil then
      local entry_underlying_orderbook = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.underlying_orderbook, record.underlying_orderbook)
      tree.set_generated(entry_underlying_orderbook)
    end
    if record.strike_price ~= nil then
      local entry_strike_price = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.strike_price, record.strike_price)
      tree.set_generated(entry_strike_price)
    end
    if record.strike_interval ~= nil then
      local entry_strike_interval = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.strike_interval, record.strike_interval)
      tree.set_generated(entry_strike_interval)
    end
    if record.strike_price_decimal ~= nil then
      local entry_strike_price_decimal = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.strike_price_decimal, record.strike_price_decimal)
      tree.set_generated(entry_strike_price_decimal)
    end
    if record.put_call ~= nil then
      local entry_put_call = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.put_call, record.put_call)
      tree.set_generated(entry_put_call)
    end
    if record.yield_decimals ~= nil then
      local entry_yield_decimals = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.yield_decimals, record.yield_decimals)
      tree.set_generated(entry_yield_decimals)
    end
    if record.open_interest ~= nil then
      local entry_open_interest = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.open_interest, record.open_interest)
      tree.set_generated(entry_open_interest)
    end
  end

  return offset + length, value, record
end

-- Display: Orderbook
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.display = function(value)
  return "Orderbook: "..value
end

-- Dissect: Orderbook
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.orderbook, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orderbook Optional: Used to identify if the event applies to a single orderbook within the Group.
-- Set to 0 if the event does not apply at Orderbook level.

tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_optional = {}

-- Size: Orderbook Optional
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_optional.size = 4

-- Parse: Orderbook Optional
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_optional.parse = TvbRange.uint

-- Lookup: Orderbook Optional
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_optional.lookup = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_optional.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_optional.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_optional.display(value, buffer, offset, packet, parent)

  if not show.records then
    tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.current = nil
    tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.orderbook_optional, range, value, display)

    return offset + length, value
  end

  -- Lookup Orderbook Directory Message record
  local record = tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.current.orderbook_directory_message[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.current = record
  if record ~= nil and record.instrument ~= nil then
    display = "Orderbook Optional: " .. tostring(record.instrument) .. " (" .. tostring(value) .. ")"
  end

  local field_tree = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.orderbook_optional, range, value, display)

  if record ~= nil then
    if record.isin ~= nil then
      local entry_isin = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.isin, record.isin)
      tree.set_generated(entry_isin)
    end
    if record.sec_code ~= nil then
      local entry_sec_code = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.sec_code, record.sec_code)
      tree.set_generated(entry_sec_code)
    end
    if record.currency ~= nil then
      local entry_currency = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.currency, record.currency)
      tree.set_generated(entry_currency)
    end
    if record.group ~= nil then
      local entry_group = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.group, record.group)
      tree.set_generated(entry_group)
    end
    if record.minimum_quantity ~= nil then
      local entry_minimum_quantity = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.minimum_quantity, record.minimum_quantity)
      tree.set_generated(entry_minimum_quantity)
    end
    if record.quantity_tick_size_table_id ~= nil then
      local entry_quantity_tick_size_table_id = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.quantity_tick_size_table_id, record.quantity_tick_size_table_id)
      tree.set_generated(entry_quantity_tick_size_table_id)
    end
    if record.price_tick_size_table_id ~= nil then
      local entry_price_tick_size_table_id = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price_tick_size_table_id, record.price_tick_size_table_id)
      tree.set_generated(entry_price_tick_size_table_id)
    end
    if record.price_decimals ~= nil then
      local entry_price_decimals = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price_decimals, record.price_decimals)
      tree.set_generated(entry_price_decimals)
    end
    if record.delisting_or_maturity_date ~= nil then
      local entry_delisting_or_maturity_date = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.delisting_or_maturity_date, record.delisting_or_maturity_date)
      tree.set_generated(entry_delisting_or_maturity_date)
    end
    if record.quotation_basis ~= nil then
      local entry_quotation_basis = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.quotation_basis, record.quotation_basis)
      tree.set_generated(entry_quotation_basis)
    end
    if record.instrument ~= nil then
      local entry_instrument = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.instrument, record.instrument)
      tree.set_generated(entry_instrument)
    end
    if record.underlying_orderbook ~= nil then
      local entry_underlying_orderbook = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.underlying_orderbook, record.underlying_orderbook)
      tree.set_generated(entry_underlying_orderbook)
    end
    if record.strike_price ~= nil then
      local entry_strike_price = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.strike_price, record.strike_price)
      tree.set_generated(entry_strike_price)
    end
    if record.strike_interval ~= nil then
      local entry_strike_interval = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.strike_interval, record.strike_interval)
      tree.set_generated(entry_strike_interval)
    end
    if record.strike_price_decimal ~= nil then
      local entry_strike_price_decimal = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.strike_price_decimal, record.strike_price_decimal)
      tree.set_generated(entry_strike_price_decimal)
    end
    if record.put_call ~= nil then
      local entry_put_call = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.put_call, record.put_call)
      tree.set_generated(entry_put_call)
    end
    if record.yield_decimals ~= nil then
      local entry_yield_decimals = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.yield_decimals, record.yield_decimals)
      tree.set_generated(entry_yield_decimals)
    end
    if record.open_interest ~= nil then
      local entry_open_interest = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.open_interest, record.open_interest)
      tree.set_generated(entry_open_interest)
    end
  end

  return offset + length, value, record
end

-- Display: Orderbook Optional
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_optional.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Orderbook Optional: No Value"
  end

  return "Orderbook Optional: "..value
end

-- Dissect: Orderbook Optional
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_optional.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_optional.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_optional.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.orderbook_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orderbook Price Reason: Orderbook Price Reasons

tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_price_reason = {}

-- Size: Orderbook Price Reason
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_price_reason.size = 1

-- Parse: Orderbook Price Reason
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_price_reason.parse = TvbRange.string

-- Display: Orderbook Price Reason
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_price_reason.display = function(value)
  if value == " " then
    return "Orderbook Price Reason: Reserved For Future Use (<whitespace>)"
  end

  return "Orderbook Price Reason: Unknown("..value..")"
end

-- Dissect: Orderbook Price Reason
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_price_reason.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_price_reason.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_price_reason.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_price_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.orderbook_price_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Order Number: The original order number of the order being replaced.

tadawul_saudiexchange_totalview_itch_v1_9_composite.original_order_number = {}

-- Size: Original Order Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.original_order_number.size = 8

-- Parse: Original Order Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.original_order_number.parse = TvbRange.uint64

-- Lookup: Original Order Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.original_order_number.lookup = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.original_order_number.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.original_order_number.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.original_order_number.display(value, buffer, offset, packet, parent)

  if not show.records then
    tadawul_saudiexchange_totalview_itch_v1_9_composite.add_order_message.current = nil
    tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.current = nil
    tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.original_order_number, range, value, display)

    return offset + length, value
  end

  -- Lookup Add Order Message record
  local record = tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.current.add_order_message[tostring(value)]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  tadawul_saudiexchange_totalview_itch_v1_9_composite.add_order_message.current = record

  -- Reach Orderbook Directory Message record through the Orderbook it keeps
  local through = nil
  if record ~= nil then
    through = tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.current.orderbook_directory_message[record.orderbook]
  end
  while through ~= nil and through.record_frame > packet.number do
    through = through.record_previous
  end
  tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.current = through
  if record ~= nil and record.orderbook ~= nil then
    display = "Original Order Number: " .. tostring(record.orderbook) .. " (" .. tostring(value) .. ")"
  end

  local field_tree = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.original_order_number, range, value, display)

  if record ~= nil then
    if record.orderbook ~= nil then
      local entry_orderbook = tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.orderbook, record.orderbook)
      tree.set_generated(entry_orderbook)
    end
  end

  return offset + length, value, record
end

-- Display: Original Order Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.original_order_number.display = function(value)
  return "Original Order Number: "..value
end

-- Dissect: Original Order Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.original_order_number.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.original_order_number.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.original_order_number.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.original_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.original_order_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Length: Length of data message not including this field

tadawul_saudiexchange_totalview_itch_v1_9_composite.packet_length = {}

-- Size: Packet Length
tadawul_saudiexchange_totalview_itch_v1_9_composite.packet_length.size = 2

-- Parse: Packet Length
tadawul_saudiexchange_totalview_itch_v1_9_composite.packet_length.parse = TvbRange.uint

-- Display: Packet Length
tadawul_saudiexchange_totalview_itch_v1_9_composite.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
tadawul_saudiexchange_totalview_itch_v1_9_composite.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.packet_length.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.packet_length.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.packet_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Password: Login password

tadawul_saudiexchange_totalview_itch_v1_9_composite.password = {}

-- Size: Password
tadawul_saudiexchange_totalview_itch_v1_9_composite.password.size = 10

-- Display: Password
tadawul_saudiexchange_totalview_itch_v1_9_composite.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
tadawul_saudiexchange_totalview_itch_v1_9_composite.password.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.password, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: The price of the new order.

tadawul_saudiexchange_totalview_itch_v1_9_composite.price = {}

-- Size: Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.price.size = 4

-- Parse: Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.price.parse = TvbRange.uint

-- Display: Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.price.display = function(raw, value)
  -- Check null sentinel value
  if raw == 2147483647 then
    return "Price: No Value"
  end

  return "Price: "..value
end

-- Translate: Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.price.translate = function(raw)
  -- Check null sentinel value
  if raw == 2147483647 then
    return 0/0
  end

  return raw/100
end

-- Dissect: Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.price.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.price.size
  local range = buffer(offset, length)
  local raw = tadawul_saudiexchange_totalview_itch_v1_9_composite.price.parse(range)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.price.translate(raw)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Decimals: The number of decimals for Price values in subsequent messages for this
-- Orderbook.

tadawul_saudiexchange_totalview_itch_v1_9_composite.price_decimals = {}

-- Size: Price Decimals
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_decimals.size = 4

-- Parse: Price Decimals
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_decimals.parse = TvbRange.uint

-- Display: Price Decimals
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_decimals.display = function(value)
  return "Price Decimals: "..value
end

-- Dissect: Price Decimals
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_decimals.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_decimals.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_decimals.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price_decimals, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Start: Start of Price for this Tick Size (i.e. Tick Size applies at and above this Price).
-- Uses Price Decimals.

tadawul_saudiexchange_totalview_itch_v1_9_composite.price_start = {}

-- Size: Price Start
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_start.size = 4

-- Parse: Price Start
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_start.parse = TvbRange.uint

-- Display: Price Start
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_start.display = function(value)
  return "Price Start: "..value
end

-- Dissect: Price Start
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_start.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_start.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_start.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_start.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price_start, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Tick Size: Size of the Price Tick. Uses Price Decimals.

tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size = {}

-- Size: Price Tick Size
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size.size = 4

-- Parse: Price Tick Size
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size.parse = TvbRange.uint

-- Display: Price Tick Size
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size.display = function(value)
  return "Price Tick Size: "..value
end

-- Dissect: Price Tick Size
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price_tick_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Tick Size Table Id: Indicates the Tick Size Table id. Referenced by Orderbook Directory [R]
-- messages.

tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_table_id = {}

-- Size: Price Tick Size Table Id
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_table_id.size = 4

-- Parse: Price Tick Size Table Id
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_table_id.parse = TvbRange.uint

-- Display: Price Tick Size Table Id
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_table_id.display = function(value)
  return "Price Tick Size Table Id: "..value
end

-- Dissect: Price Tick Size Table Id
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_table_id.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_table_id.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_table_id.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price_tick_size_table_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Type: Orderbook Price Types

tadawul_saudiexchange_totalview_itch_v1_9_composite.price_type = {}

-- Size: Price Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_type.size = 1

-- Parse: Price Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_type.parse = TvbRange.string

-- Display: Price Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_type.labels = {
  ["C"] = "Price Type: Close Price (C)",
  ["R"] = "Price Type: Reference Price (R)",
  ["S"] = "Price Type: Static Reference Price (S)",
  ["d"] = "Price Type: Static Limit Price Down (d)",
  ["u"] = "Price Type: Static Limit Price Up (u)",
  ["L"] = "Price Type: Settlement Price (L)",
  ["T"] = "Price Type: Last Trade Price (T)",
}

tadawul_saudiexchange_totalview_itch_v1_9_composite.price_type.display = function(value)
  return tadawul_saudiexchange_totalview_itch_v1_9_composite.price_type.labels[value] or "Price Type: Unknown("..value..")"
end

-- Dissect: Price Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_type.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_type.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_type.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Printable: Indicates if the execution should be reflected in volume calculations. 'N' = Non
-- Printable. 'Y' = Printable.

tadawul_saudiexchange_totalview_itch_v1_9_composite.printable = {}

-- Size: Printable
tadawul_saudiexchange_totalview_itch_v1_9_composite.printable.size = 1

-- Parse: Printable
tadawul_saudiexchange_totalview_itch_v1_9_composite.printable.parse = TvbRange.string

-- Display: Printable
tadawul_saudiexchange_totalview_itch_v1_9_composite.printable.labels = {
  ["N"] = "Printable: Non Printable (N)",
  ["Y"] = "Printable: Printable (Y)",
}

tadawul_saudiexchange_totalview_itch_v1_9_composite.printable.display = function(value)
  return tadawul_saudiexchange_totalview_itch_v1_9_composite.printable.labels[value] or "Printable: Unknown("..value..")"
end

-- Dissect: Printable
tadawul_saudiexchange_totalview_itch_v1_9_composite.printable.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.printable.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.printable.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.printable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.printable, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Put Call: 'P' for put, 'C' for call options. '<space>' for no put or call.

tadawul_saudiexchange_totalview_itch_v1_9_composite.put_call = {}

-- Size: Put Call
tadawul_saudiexchange_totalview_itch_v1_9_composite.put_call.size = 1

-- Parse: Put Call
tadawul_saudiexchange_totalview_itch_v1_9_composite.put_call.parse = TvbRange.string

-- Display: Put Call
tadawul_saudiexchange_totalview_itch_v1_9_composite.put_call.display = function(value)
  if value == "P" then
    return "Put Call: Put (P)"
  end
  if value == "C" then
    return "Put Call: Call (C)"
  end
  if value == " " then
    return "Put Call: No Put Or Call (<whitespace>)"
  end

  return "Put Call: Unknown("..value..")"
end

-- Dissect: Put Call
tadawul_saudiexchange_totalview_itch_v1_9_composite.put_call.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.put_call.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.put_call.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.put_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.put_call, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity: The total quantity of the order being added to the book.

tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity = {}

-- Size: Quantity
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity.size = 8

-- Parse: Quantity
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity.parse = TvbRange.uint64

-- Display: Quantity
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity.display = function(value)
  return "Quantity: "..value
end

-- Translate: Quantity
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity.translate = function(raw)
  return raw:tonumber()
end

-- Dissect: Quantity
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity.size
  local range = buffer(offset, length)
  local raw = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity.parse(range)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity.translate(raw)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Start: Start of Quantity for this Tick Size (i.e. Tick Size applies at and above this
-- Quantity).

tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_start = {}

-- Size: Quantity Start
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_start.size = 8

-- Parse: Quantity Start
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_start.parse = TvbRange.uint64

-- Display: Quantity Start
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_start.display = function(value)
  return "Quantity Start: "..value
end

-- Dissect: Quantity Start
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_start.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_start.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_start.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_start.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.quantity_start, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Tick Size: Size of the Quantity Tick.

tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size = {}

-- Size: Quantity Tick Size
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size.size = 8

-- Parse: Quantity Tick Size
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size.parse = TvbRange.uint64

-- Display: Quantity Tick Size
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size.display = function(value)
  return "Quantity Tick Size: "..value
end

-- Dissect: Quantity Tick Size
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.quantity_tick_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Tick Size Table Id: Indicates the Tick Size Table id. Referenced by Orderbook Directory
-- [R] messages.

tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_table_id = {}

-- Size: Quantity Tick Size Table Id
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_table_id.size = 4

-- Parse: Quantity Tick Size Table Id
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_table_id.parse = TvbRange.uint

-- Display: Quantity Tick Size Table Id
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_table_id.display = function(value)
  return "Quantity Tick Size Table Id: "..value
end

-- Dissect: Quantity Tick Size Table Id
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_table_id.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_table_id.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_table_id.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.quantity_tick_size_table_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quotation Basis: Quotation Basis indicator. Blank if not set.

tadawul_saudiexchange_totalview_itch_v1_9_composite.quotation_basis = {}

-- Size: Quotation Basis
tadawul_saudiexchange_totalview_itch_v1_9_composite.quotation_basis.size = 10

-- Display: Quotation Basis
tadawul_saudiexchange_totalview_itch_v1_9_composite.quotation_basis.display = function(value)
  return "Quotation Basis: "..value
end

-- Dissect: Quotation Basis
tadawul_saudiexchange_totalview_itch_v1_9_composite.quotation_basis.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.quotation_basis.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.quotation_basis.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.quotation_basis, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference: Reference for news item associated object (e.g. a URL, file pathname). Maximum 200
-- characters plus null terminator.

tadawul_saudiexchange_totalview_itch_v1_9_composite.reference = {}

-- Size: Reference
tadawul_saudiexchange_totalview_itch_v1_9_composite.reference.size = function(buffer, offset)
  local maximum = 200
  local terminator = 0
  local length = 0
  while length < maximum and buffer(offset + length, 1):uint() ~= terminator do
    length = length + 1
  end
  -- consume the terminator byte itself when present
  if length < maximum and buffer:len() > offset + length and buffer(offset + length, 1):uint() == terminator then
    length = length + 1
  end

  return length
end

-- Display: Reference
tadawul_saudiexchange_totalview_itch_v1_9_composite.reference.display = function(value)
  -- Check if field has value
  if value == "" then
    return "Reference: No Value"
  end

  return "Reference: "..value
end

-- Dissect: Reference
tadawul_saudiexchange_totalview_itch_v1_9_composite.reference.dissect = function(buffer, offset, packet, parent)
  local maximum = 200
  local terminator = 0
  local length = 0
  while length < maximum and buffer(offset + length, 1):uint() ~= terminator do
    length = length + 1
  end
  -- consume the terminator byte itself when present
  if length < maximum and buffer:len() > offset + length and buffer(offset + length, 1):uint() == terminator then
    length = length + 1
  end

  local range = buffer(offset, length)
  local value = range:string()
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.reference.display(value, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.reference, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reject Reason Code: Login Reject Codes

tadawul_saudiexchange_totalview_itch_v1_9_composite.reject_reason_code = {}

-- Size: Reject Reason Code
tadawul_saudiexchange_totalview_itch_v1_9_composite.reject_reason_code.size = 1

-- Parse: Reject Reason Code
tadawul_saudiexchange_totalview_itch_v1_9_composite.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
tadawul_saudiexchange_totalview_itch_v1_9_composite.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

tadawul_saudiexchange_totalview_itch_v1_9_composite.reject_reason_code.display = function(value)
  return tadawul_saudiexchange_totalview_itch_v1_9_composite.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
tadawul_saudiexchange_totalview_itch_v1_9_composite.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.reject_reason_code.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.reject_reason_code.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

tadawul_saudiexchange_totalview_itch_v1_9_composite.requested_sequence_number = {}

-- Size: Requested Sequence Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
tadawul_saudiexchange_totalview_itch_v1_9_composite.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

tadawul_saudiexchange_totalview_itch_v1_9_composite.requested_session = {}

-- Size: Requested Session
tadawul_saudiexchange_totalview_itch_v1_9_composite.requested_session.size = 10

-- Display: Requested Session
tadawul_saudiexchange_totalview_itch_v1_9_composite.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
tadawul_saudiexchange_totalview_itch_v1_9_composite.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.requested_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sec Code: Security code.

tadawul_saudiexchange_totalview_itch_v1_9_composite.sec_code = {}

-- Size: Sec Code
tadawul_saudiexchange_totalview_itch_v1_9_composite.sec_code.size = 100

-- Display: Sec Code
tadawul_saudiexchange_totalview_itch_v1_9_composite.sec_code.display = function(value)
  return "Sec Code: "..value
end

-- Dissect: Sec Code
tadawul_saudiexchange_totalview_itch_v1_9_composite.sec_code.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.sec_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.sec_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.sec_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second: Number of seconds since midnight of the start of the trading day (see section 5.1).

tadawul_saudiexchange_totalview_itch_v1_9_composite.second = {}

-- Size: Second
tadawul_saudiexchange_totalview_itch_v1_9_composite.second.size = 4

-- Parse: Second
tadawul_saudiexchange_totalview_itch_v1_9_composite.second.parse = TvbRange.uint

-- Store: Second
tadawul_saudiexchange_totalview_itch_v1_9_composite.second.current = nil

-- Generated: Second
tadawul_saudiexchange_totalview_itch_v1_9_composite.second.generated = function(value, range, packet, parent)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.second.display(value)
  local second = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.second, range, value, display)
  tree.set_generated(second)
end

-- Display: Second
tadawul_saudiexchange_totalview_itch_v1_9_composite.second.display = function(value)
  return "Second: "..value
end

-- Dissect: Second
tadawul_saudiexchange_totalview_itch_v1_9_composite.second.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.second.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.second.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.second.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.second, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequenced Message Type: Value identifying sequenced message type

tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_message_type = {}

-- Size: Sequenced Message Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_message_type.labels = {
  ["T"] = "Sequenced Message Type: Timestamp Seconds Message (T)",
  ["S"] = "Sequenced Message Type: System Event Message (S)",
  ["L"] = "Sequenced Message Type: Price Tick Size Message (L)",
  ["M"] = "Sequenced Message Type: Quantity Tick Size Message (M)",
  ["R"] = "Sequenced Message Type: Orderbook Directory Message (R)",
  ["H"] = "Sequenced Message Type: Orderbook Trading Action Message (H)",
  ["A"] = "Sequenced Message Type: Add Order Message (A)",
  ["E"] = "Sequenced Message Type: Order Executed Message (E)",
  ["C"] = "Sequenced Message Type: Order Executed With Price Message (C)",
  ["P"] = "Sequenced Message Type: Trade Message (P)",
  ["D"] = "Sequenced Message Type: Order Delete Message (D)",
  ["U"] = "Sequenced Message Type: Order Replace Message (U)",
  ["I"] = "Sequenced Message Type: Indicative Price Quantity Message (I)",
  ["X"] = "Sequenced Message Type: Orderbook Price Message (X)",
  ["Y"] = "Sequenced Message Type: Index Member Directory Message (Y)",
  ["Z"] = "Sequenced Message Type: Index Value Message (Z)",
  ["Q"] = "Sequenced Message Type: Best Bid Offer Message (Q)",
  ["N"] = "Sequenced Message Type: News Message (N)",
}

tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_message_type.display = function(value)
  return tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_message_type.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Server Packet Type: Code identifying this packet type sent by the server

tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_type = {}

-- Size: Server Packet Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_type.size = 1

-- Parse: Server Packet Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_type.display = function(value)
  return tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_type.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_type.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: Buy Sell Indicator

tadawul_saudiexchange_totalview_itch_v1_9_composite.side = {}

-- Size: Side
tadawul_saudiexchange_totalview_itch_v1_9_composite.side.size = 1

-- Parse: Side
tadawul_saudiexchange_totalview_itch_v1_9_composite.side.parse = TvbRange.string

-- Display: Side
tadawul_saudiexchange_totalview_itch_v1_9_composite.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
}

tadawul_saudiexchange_totalview_itch_v1_9_composite.side.display = function(value)
  return tadawul_saudiexchange_totalview_itch_v1_9_composite.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
tadawul_saudiexchange_totalview_itch_v1_9_composite.side.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.side.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.side.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Interval: The strike price interval for the Option. A strike price interval describes the
-- minimum price step for strike price. A value of 0.05 means a strike price of 1.05 or 1.10 is
-- valid, not 1.01. This field uses the StrikePriceDecimal field for decoding (Refer to section
-- 2.1).

tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_interval = {}

-- Size: Strike Interval
tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_interval.size = 4

-- Parse: Strike Interval
tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_interval.parse = TvbRange.uint

-- Display: Strike Interval
tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_interval.display = function(value)
  return "Strike Interval: "..value
end

-- Dissect: Strike Interval
tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_interval.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_interval.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_interval.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_interval.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.strike_interval, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price: The strike price for the Option. This field uses the StrikePriceDecimal field for
-- decoding (Refer to section 2.1).

tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_price = {}

-- Size: Strike Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_price.size = 4

-- Parse: Strike Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_price.parse = TvbRange.uint

-- Display: Strike Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_price.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Strike Price: No Value"
  end

  return "Strike Price: "..value
end

-- Dissect: Strike Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_price.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_price.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.strike_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price Decimal: The number of decimals for the StrikePrice and StrikeInterval fields in
-- this message.

tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_price_decimal = {}

-- Size: Strike Price Decimal
tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_price_decimal.size = 4

-- Parse: Strike Price Decimal
tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_price_decimal.parse = TvbRange.uint

-- Display: Strike Price Decimal
tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_price_decimal.display = function(value)
  return "Strike Price Decimal: "..value
end

-- Dissect: Strike Price Decimal
tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_price_decimal.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_price_decimal.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_price_decimal.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_price_decimal.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.strike_price_decimal, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Theoretical Opening Price: The current opening price for this orderbook.

tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_price = {}

-- Size: Theoretical Opening Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_price.size = 4

-- Parse: Theoretical Opening Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_price.parse = TvbRange.uint

-- Display: Theoretical Opening Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == 2147483647 then
    return "Theoretical Opening Price: No Value"
  end

  return "Theoretical Opening Price: "..value
end

-- Translate: Theoretical Opening Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_price.translate = function(raw)
  -- Check null sentinel value
  if raw == 2147483647 then
    return 0/0
  end

  return raw/100
end

-- Dissect: Theoretical Opening Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_price.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_price.size
  local range = buffer(offset, length)
  local raw = tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_price.parse(range)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_price.translate(raw)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.theoretical_opening_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Theoretical Opening Quantity: The total quantity eligible to be matched at the current
-- Theoretical Opening Price.

tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_quantity = {}

-- Size: Theoretical Opening Quantity
tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_quantity.size = 8

-- Parse: Theoretical Opening Quantity
tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_quantity.parse = TvbRange.uint64

-- Display: Theoretical Opening Quantity
tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_quantity.display = function(value)
  return "Theoretical Opening Quantity: "..value
end

-- Translate: Theoretical Opening Quantity
tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_quantity.translate = function(raw)
  return raw:tonumber()
end

-- Dissect: Theoretical Opening Quantity
tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_quantity.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_quantity.size
  local range = buffer(offset, length)
  local raw = tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_quantity.parse(range)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_quantity.translate(raw)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.theoretical_opening_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Title: News Title. Maximum 80 characters plus null terminator.

tadawul_saudiexchange_totalview_itch_v1_9_composite.title = {}

-- Size: Title
tadawul_saudiexchange_totalview_itch_v1_9_composite.title.size = function(buffer, offset)
  local maximum = 80
  local terminator = 0
  local length = 0
  while length < maximum and buffer(offset + length, 1):uint() ~= terminator do
    length = length + 1
  end
  -- consume the terminator byte itself when present
  if length < maximum and buffer:len() > offset + length and buffer(offset + length, 1):uint() == terminator then
    length = length + 1
  end

  return length
end

-- Display: Title
tadawul_saudiexchange_totalview_itch_v1_9_composite.title.display = function(value)
  -- Check if field has value
  if value == "" then
    return "Title: No Value"
  end

  return "Title: "..value
end

-- Dissect: Title
tadawul_saudiexchange_totalview_itch_v1_9_composite.title.dissect = function(buffer, offset, packet, parent)
  local maximum = 80
  local terminator = 0
  local length = 0
  while length < maximum and buffer(offset + length, 1):uint() ~= terminator do
    length = length + 1
  end
  -- consume the terminator byte itself when present
  if length < maximum and buffer:len() > offset + length and buffer(offset + length, 1):uint() == terminator then
    length = length + 1
  end

  local range = buffer(offset, length)
  local value = range:string()
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.title.display(value, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.title, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Indicator: Trade Indicators

tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_indicator = {}

-- Size: Trade Indicator
tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_indicator.size = 1

-- Parse: Trade Indicator
tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_indicator.parse = TvbRange.string

-- Display: Trade Indicator
tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_indicator.labels = {
  ["A"] = "Trade Indicator: Auto Match (A)",
  ["B"] = "Trade Indicator: Auto Match Small Trade (B)",
  ["P"] = "Trade Indicator: Non Crossing Off Market Trade (P)",
  ["p"] = "Trade Indicator: Crossing Off Market Trade (p)",
  ["S"] = "Trade Indicator: Non Crossing Off Market Small Trade (S)",
  ["s"] = "Trade Indicator: Crossing Off Market Small Trade (s)",
  ["O"] = "Trade Indicator: Non Crossing On Market Negotiated Deal (O)",
  ["o"] = "Trade Indicator: Crossing On Market Negotiated Deal (o)",
}

tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_indicator.display = function(value)
  return tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_indicator.labels[value] or "Trade Indicator: Unknown("..value..")"
end

-- Dissect: Trade Indicator
tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_indicator.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_indicator.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_indicator.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.trade_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Action Reason: Trading Action Reasons

tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_action_reason = {}

-- Size: Trading Action Reason
tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_action_reason.size = 1

-- Parse: Trading Action Reason
tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_action_reason.parse = TvbRange.string

-- Display: Trading Action Reason
tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_action_reason.labels = {
  ["N"] = "Trading Action Reason: Normal (N)",
  ["H"] = "Trading Action Reason: Volatility Auction (H)",
}

tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_action_reason.display = function(value)
  return tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_action_reason.labels[value] or "Trading Action Reason: Unknown("..value..")"
end

-- Dissect: Trading Action Reason
tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_action_reason.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_action_reason.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_action_reason.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_action_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.trading_action_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading State: Current trading state for orderbook.

tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_state = {}

-- Size: Trading State
tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_state.size = 1

-- Parse: Trading State
tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_state.parse = TvbRange.string

-- Display: Trading State
tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_state.labels = {
  ["V"] = "Trading State: Suspended (V)",
  ["T"] = "Trading State: Active (T)",
}

tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_state.display = function(value)
  return tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_state.labels[value] or "Trading State: Unknown("..value..")"
end

-- Dissect: Trading State
tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_state.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_state.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_state.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.trading_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Orderbook: Unique orderbook for underlying market identifier.

tadawul_saudiexchange_totalview_itch_v1_9_composite.underlying_orderbook = {}

-- Size: Underlying Orderbook
tadawul_saudiexchange_totalview_itch_v1_9_composite.underlying_orderbook.size = 4

-- Parse: Underlying Orderbook
tadawul_saudiexchange_totalview_itch_v1_9_composite.underlying_orderbook.parse = TvbRange.uint

-- Display: Underlying Orderbook
tadawul_saudiexchange_totalview_itch_v1_9_composite.underlying_orderbook.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Underlying Orderbook: No Value"
  end

  return "Underlying Orderbook: "..value
end

-- Dissect: Underlying Orderbook
tadawul_saudiexchange_totalview_itch_v1_9_composite.underlying_orderbook.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.underlying_orderbook.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.underlying_orderbook.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.underlying_orderbook.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.underlying_orderbook, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_message = {}

-- Display: Unsequenced Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect runtime sized field: Unsequenced Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_message.display(value, packet, parent, size)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.unsequenced_message, range, range:raw(), display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Unsequenced Message Type: Value identifying unsequenced message type

tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_message_type.display = function(value)
  return "Unsequenced Message Type: "..value
end

-- Dissect: Unsequenced Message Type
tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_message_type.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Username: Session username

tadawul_saudiexchange_totalview_itch_v1_9_composite.username = {}

-- Size: Username
tadawul_saudiexchange_totalview_itch_v1_9_composite.username.size = 6

-- Display: Username
tadawul_saudiexchange_totalview_itch_v1_9_composite.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
tadawul_saudiexchange_totalview_itch_v1_9_composite.username.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.username, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Value: Index Value (see section 2.2).

tadawul_saudiexchange_totalview_itch_v1_9_composite.value = {}

-- Size: Value
tadawul_saudiexchange_totalview_itch_v1_9_composite.value.size = 8

-- Parse: Value
tadawul_saudiexchange_totalview_itch_v1_9_composite.value.parse = TvbRange.uint64

-- Display: Value
tadawul_saudiexchange_totalview_itch_v1_9_composite.value.display = function(value)
  return "Value: "..value
end

-- Dissect: Value
tadawul_saudiexchange_totalview_itch_v1_9_composite.value.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.value.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.value.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Weight: Index member's relative weight based on the number of shares issued.

tadawul_saudiexchange_totalview_itch_v1_9_composite.weight = {}

-- Size: Weight
tadawul_saudiexchange_totalview_itch_v1_9_composite.weight.size = 4

-- Parse: Weight
tadawul_saudiexchange_totalview_itch_v1_9_composite.weight.parse = TvbRange.uint

-- Display: Weight
tadawul_saudiexchange_totalview_itch_v1_9_composite.weight.display = function(value)
  return "Weight: "..value
end

-- Dissect: Weight
tadawul_saudiexchange_totalview_itch_v1_9_composite.weight.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.weight.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.weight.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Yield: The yield of the new order.

tadawul_saudiexchange_totalview_itch_v1_9_composite.yield = {}

-- Size: Yield
tadawul_saudiexchange_totalview_itch_v1_9_composite.yield.size = 4

-- Parse: Yield
tadawul_saudiexchange_totalview_itch_v1_9_composite.yield.parse = TvbRange.uint

-- Display: Yield
tadawul_saudiexchange_totalview_itch_v1_9_composite.yield.display = function(raw, value)
  -- Check null sentinel value
  if raw == 2147483647 then
    return "Yield: No Value"
  end

  return "Yield: "..value
end

-- Translate: Yield
tadawul_saudiexchange_totalview_itch_v1_9_composite.yield.translate = function(raw)
  -- Check null sentinel value
  if raw == 2147483647 then
    return 0/0
  end

  return raw
end

-- Dissect: Yield
tadawul_saudiexchange_totalview_itch_v1_9_composite.yield.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.yield.size
  local range = buffer(offset, length)
  local raw = tadawul_saudiexchange_totalview_itch_v1_9_composite.yield.parse(range)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.yield.translate(raw)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.yield.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.yield, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Yield Decimals: The number of decimals for Yield values in subsequent messages for this
-- Orderbook.

tadawul_saudiexchange_totalview_itch_v1_9_composite.yield_decimals = {}

-- Size: Yield Decimals
tadawul_saudiexchange_totalview_itch_v1_9_composite.yield_decimals.size = 4

-- Parse: Yield Decimals
tadawul_saudiexchange_totalview_itch_v1_9_composite.yield_decimals.parse = TvbRange.uint

-- Display: Yield Decimals
tadawul_saudiexchange_totalview_itch_v1_9_composite.yield_decimals.display = function(value)
  return "Yield Decimals: "..value
end

-- Dissect: Yield Decimals
tadawul_saudiexchange_totalview_itch_v1_9_composite.yield_decimals.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.yield_decimals.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.yield_decimals.parse(range)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.yield_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.yield_decimals, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Scaled Best Bid

tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_best_bid = {}

-- Display: Scaled Best Bid
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_best_bid.display = function(value)
  return "Scaled Best Bid: " .. string.format("%.15g", value)
end

-- Composite: Scaled Best Bid
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_best_bid.composite = function(buffer, offset, record, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid.size
  local range = buffer(offset, length)
  local mantissa = range:uint()

  if mantissa == 2147483647 then
    local field_tree = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.scaled_best_bid, range, 0/0, "Scaled Best Bid: No Value")
    local mantissa_display = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid.display(mantissa, tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid.translate(mantissa))

    tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.best_bid, range, tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid.translate(mantissa), mantissa_display)

    return offset + length, 0/0
  end

  local value = mantissa / (10 ^ record.price_decimals)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_best_bid.display(value)
  local field_tree = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.scaled_best_bid, range, value, display)
  local mantissa_display = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid.display(mantissa, tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid.translate(mantissa))

  tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.best_bid, range, tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid.translate(mantissa), mantissa_display)

  local price_decimals_entry = tree.add(field_tree, "Price Decimals: " .. tostring(record.price_decimals))
  tree.set_generated(price_decimals_entry)

  return offset + length, value
end

-- Dissect: Scaled Best Bid
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_best_bid.dissect = function(buffer, offset, packet, parent)
  if tadawul_saudiexchange_totalview_itch_v1_9_composite.format_decimals then
    local record = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.current
    if record ~= nil and record.price_decimals ~= nil then
      return tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_best_bid.composite(buffer, offset, record, packet, parent)
    end
  end

  return tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Scaled Best Offer

tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_best_offer = {}

-- Display: Scaled Best Offer
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_best_offer.display = function(value)
  return "Scaled Best Offer: " .. string.format("%.15g", value)
end

-- Composite: Scaled Best Offer
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_best_offer.composite = function(buffer, offset, record, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer.size
  local range = buffer(offset, length)
  local mantissa = range:uint()

  if mantissa == 2147483647 then
    local field_tree = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.scaled_best_offer, range, 0/0, "Scaled Best Offer: No Value")
    local mantissa_display = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer.display(mantissa, tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer.translate(mantissa))

    tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.best_offer, range, tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer.translate(mantissa), mantissa_display)

    return offset + length, 0/0
  end

  local value = mantissa / (10 ^ record.price_decimals)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_best_offer.display(value)
  local field_tree = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.scaled_best_offer, range, value, display)
  local mantissa_display = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer.display(mantissa, tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer.translate(mantissa))

  tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.best_offer, range, tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer.translate(mantissa), mantissa_display)

  local price_decimals_entry = tree.add(field_tree, "Price Decimals: " .. tostring(record.price_decimals))
  tree.set_generated(price_decimals_entry)

  return offset + length, value
end

-- Dissect: Scaled Best Offer
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_best_offer.dissect = function(buffer, offset, packet, parent)
  if tadawul_saudiexchange_totalview_itch_v1_9_composite.format_decimals then
    local record = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.current
    if record ~= nil and record.price_decimals ~= nil then
      return tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_best_offer.composite(buffer, offset, record, packet, parent)
    end
  end

  return tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Scaled Execution Price

tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_execution_price = {}

-- Display: Scaled Execution Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_execution_price.display = function(value)
  return "Scaled Execution Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Execution Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_execution_price.composite = function(buffer, offset, record, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_price.size
  local range = buffer(offset, length)
  local mantissa = range:uint()
  local value = mantissa / (10 ^ record.price_decimals)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_execution_price.display(value)
  local field_tree = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.scaled_execution_price, range, value, display)
  local mantissa_display = tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_price.display(tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_price.translate(mantissa))

  tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.execution_price, range, tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_price.translate(mantissa), mantissa_display)

  local price_decimals_entry = tree.add(field_tree, "Price Decimals: " .. tostring(record.price_decimals))
  tree.set_generated(price_decimals_entry)

  return offset + length, value
end

-- Dissect: Scaled Execution Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_execution_price.dissect = function(buffer, offset, packet, parent)
  if tadawul_saudiexchange_totalview_itch_v1_9_composite.format_decimals then
    local record = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.current
    if record ~= nil and record.price_decimals ~= nil then
      return tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_execution_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Scaled Execution Yield

tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_execution_yield = {}

-- Display: Scaled Execution Yield
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_execution_yield.display = function(value)
  return "Scaled Execution Yield: " .. string.format("%.15g", value)
end

-- Composite: Scaled Execution Yield
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_execution_yield.composite = function(buffer, offset, record, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_yield.size
  local range = buffer(offset, length)
  local mantissa = range:uint()

  if mantissa == 2147483647 then
    local field_tree = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.scaled_execution_yield, range, 0/0, "Scaled Execution Yield: No Value")
    local mantissa_display = tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_yield.display(mantissa, tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_yield.translate(mantissa))

    tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.execution_yield, range, tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_yield.translate(mantissa), mantissa_display)

    return offset + length, 0/0
  end

  local value = mantissa / (10 ^ record.yield_decimals)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_execution_yield.display(value)
  local field_tree = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.scaled_execution_yield, range, value, display)
  local mantissa_display = tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_yield.display(mantissa, tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_yield.translate(mantissa))

  tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.execution_yield, range, tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_yield.translate(mantissa), mantissa_display)

  local yield_decimals_entry = tree.add(field_tree, "Yield Decimals: " .. tostring(record.yield_decimals))
  tree.set_generated(yield_decimals_entry)

  return offset + length, value
end

-- Dissect: Scaled Execution Yield
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_execution_yield.dissect = function(buffer, offset, packet, parent)
  if tadawul_saudiexchange_totalview_itch_v1_9_composite.format_decimals then
    local record = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.current
    if record ~= nil and record.yield_decimals ~= nil then
      return tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_execution_yield.composite(buffer, offset, record, packet, parent)
    end
  end

  return tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_yield.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Timestamp

tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp = {}

-- Translate: Timestamp
tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.translate = function(nanoseconds, stored_second)
  return UInt64.new(stored_second) * 1000000000 + nanoseconds
end

-- Display: Timestamp
tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.display = function(nanoseconds, stored_second, packet)
  -- Raw display mode
  if tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp_format == 0 then
    return "Timestamp: "..(stored_second * 1000000000 + nanoseconds)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_second + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.composite = function(buffer, offset, stored_second, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:uint()
  local value = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.translate(nanoseconds, stored_second)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.display(nanoseconds, stored_second, packet)
  parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.timestamp, range, value, display)

  tadawul_saudiexchange_totalview_itch_v1_9_composite.second.generated(stored_second, range, packet, parent)

  display = tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.dissect = function(buffer, offset, packet, parent)
  if tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp_format ~= 0 then
    local stored_second = tadawul_saudiexchange_totalview_itch_v1_9_composite.second.current

    if stored_second ~= nil then
      return tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.composite(buffer, offset, stored_second, packet, parent)
    end
  end

  return tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Scaled Price

tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_price = {}

-- Display: Scaled Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_price.display = function(value)
  return "Scaled Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_price.composite = function(buffer, offset, record, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.price.size
  local range = buffer(offset, length)
  local mantissa = range:uint()

  if mantissa == 2147483647 then
    local field_tree = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.scaled_price, range, 0/0, "Scaled Price: No Value")
    local mantissa_display = tadawul_saudiexchange_totalview_itch_v1_9_composite.price.display(mantissa, tadawul_saudiexchange_totalview_itch_v1_9_composite.price.translate(mantissa))

    tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price, range, tadawul_saudiexchange_totalview_itch_v1_9_composite.price.translate(mantissa), mantissa_display)

    return offset + length, 0/0
  end

  local value = mantissa / (10 ^ record.price_decimals)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_price.display(value)
  local field_tree = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.scaled_price, range, value, display)
  local mantissa_display = tadawul_saudiexchange_totalview_itch_v1_9_composite.price.display(mantissa, tadawul_saudiexchange_totalview_itch_v1_9_composite.price.translate(mantissa))

  tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price, range, tadawul_saudiexchange_totalview_itch_v1_9_composite.price.translate(mantissa), mantissa_display)

  local price_decimals_entry = tree.add(field_tree, "Price Decimals: " .. tostring(record.price_decimals))
  tree.set_generated(price_decimals_entry)

  return offset + length, value
end

-- Dissect: Scaled Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_price.dissect = function(buffer, offset, packet, parent)
  if tadawul_saudiexchange_totalview_itch_v1_9_composite.format_decimals then
    local record = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.current
    if record ~= nil and record.price_decimals ~= nil then
      return tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return tadawul_saudiexchange_totalview_itch_v1_9_composite.price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Scaled Theoretical Opening Price

tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_theoretical_opening_price = {}

-- Display: Scaled Theoretical Opening Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_theoretical_opening_price.display = function(value)
  return "Scaled Theoretical Opening Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Theoretical Opening Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_theoretical_opening_price.composite = function(buffer, offset, record, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_price.size
  local range = buffer(offset, length)
  local mantissa = range:uint()

  if mantissa == 2147483647 then
    local field_tree = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.scaled_theoretical_opening_price, range, 0/0, "Scaled Theoretical Opening Price: No Value")
    local mantissa_display = tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_price.display(mantissa, tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_price.translate(mantissa))

    tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.theoretical_opening_price, range, tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_price.translate(mantissa), mantissa_display)

    return offset + length, 0/0
  end

  local value = mantissa / (10 ^ record.price_decimals)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_theoretical_opening_price.display(value)
  local field_tree = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.scaled_theoretical_opening_price, range, value, display)
  local mantissa_display = tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_price.display(mantissa, tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_price.translate(mantissa))

  tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.theoretical_opening_price, range, tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_price.translate(mantissa), mantissa_display)

  local price_decimals_entry = tree.add(field_tree, "Price Decimals: " .. tostring(record.price_decimals))
  tree.set_generated(price_decimals_entry)

  return offset + length, value
end

-- Dissect: Scaled Theoretical Opening Price
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_theoretical_opening_price.dissect = function(buffer, offset, packet, parent)
  if tadawul_saudiexchange_totalview_itch_v1_9_composite.format_decimals then
    local record = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.current
    if record ~= nil and record.price_decimals ~= nil then
      return tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_theoretical_opening_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Scaled Yield

tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_yield = {}

-- Display: Scaled Yield
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_yield.display = function(value)
  return "Scaled Yield: " .. string.format("%.15g", value)
end

-- Composite: Scaled Yield
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_yield.composite = function(buffer, offset, record, packet, parent)
  local length = tadawul_saudiexchange_totalview_itch_v1_9_composite.yield.size
  local range = buffer(offset, length)
  local mantissa = range:uint()

  if mantissa == 2147483647 then
    local field_tree = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.scaled_yield, range, 0/0, "Scaled Yield: No Value")
    local mantissa_display = tadawul_saudiexchange_totalview_itch_v1_9_composite.yield.display(mantissa, tadawul_saudiexchange_totalview_itch_v1_9_composite.yield.translate(mantissa))

    tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.yield, range, tadawul_saudiexchange_totalview_itch_v1_9_composite.yield.translate(mantissa), mantissa_display)

    return offset + length, 0/0
  end

  local value = mantissa / (10 ^ record.yield_decimals)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_yield.display(value)
  local field_tree = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.scaled_yield, range, value, display)
  local mantissa_display = tadawul_saudiexchange_totalview_itch_v1_9_composite.yield.display(mantissa, tadawul_saudiexchange_totalview_itch_v1_9_composite.yield.translate(mantissa))

  tree.add(field_tree, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.yield, range, tadawul_saudiexchange_totalview_itch_v1_9_composite.yield.translate(mantissa), mantissa_display)

  local yield_decimals_entry = tree.add(field_tree, "Yield Decimals: " .. tostring(record.yield_decimals))
  tree.set_generated(yield_decimals_entry)

  return offset + length, value
end

-- Dissect: Scaled Yield
tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_yield.dissect = function(buffer, offset, packet, parent)
  if tadawul_saudiexchange_totalview_itch_v1_9_composite.format_decimals then
    local record = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.current
    if record ~= nil and record.yield_decimals ~= nil then
      return tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_yield.composite(buffer, offset, record, packet, parent)
    end
  end

  return tadawul_saudiexchange_totalview_itch_v1_9_composite.yield.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Tadawul SaudiExchange TotalView Itch 1.9.Composite
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- End Of Session: SoupBinTCP server signals end of session; client may now disconnect. Carries no
-- payload

tadawul_saudiexchange_totalview_itch_v1_9_composite.end_of_session = {}

-- Display: End Of Session
tadawul_saudiexchange_totalview_itch_v1_9_composite.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
tadawul_saudiexchange_totalview_itch_v1_9_composite.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Server Heartbeat: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

tadawul_saudiexchange_totalview_itch_v1_9_composite.server_heartbeat = {}

-- Display: Server Heartbeat
tadawul_saudiexchange_totalview_itch_v1_9_composite.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
tadawul_saudiexchange_totalview_itch_v1_9_composite.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- News Message: A News item has been published by the exchange.

tadawul_saudiexchange_totalview_itch_v1_9_composite.news_message = {}

-- Calculate size of: News Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.news_message.size = function(buffer, offset)
  local index = 0

  index = index + tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.size

  index = index + tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.size

  index = index + tadawul_saudiexchange_totalview_itch_v1_9_composite.news_id.size

  index = index + tadawul_saudiexchange_totalview_itch_v1_9_composite.language_code.size

  index = index + tadawul_saudiexchange_totalview_itch_v1_9_composite.title.size(buffer, offset + index)

  index = index + tadawul_saudiexchange_totalview_itch_v1_9_composite.reference.size(buffer, offset + index)

  index = index + tadawul_saudiexchange_totalview_itch_v1_9_composite.news_text.size(buffer, offset + index)

  return index
end

-- Display: News Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.news_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: News Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.news_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer (record lookup)
  index, orderbook, orderbook_record = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.lookup(buffer, index, packet, parent)

  -- News Id: Integer
  index, news_id = tadawul_saudiexchange_totalview_itch_v1_9_composite.news_id.dissect(buffer, index, packet, parent)

  -- Language Code: Alpha
  index, language_code = tadawul_saudiexchange_totalview_itch_v1_9_composite.language_code.dissect(buffer, index, packet, parent)

  -- Title: Null-Terminated Alpha
  index, title = tadawul_saudiexchange_totalview_itch_v1_9_composite.title.dissect(buffer, index, packet, parent)

  -- Reference: Null-Terminated Alpha
  index, reference = tadawul_saudiexchange_totalview_itch_v1_9_composite.reference.dissect(buffer, index, packet, parent)

  -- News Text: Null-Terminated Alpha
  index, news_text = tadawul_saudiexchange_totalview_itch_v1_9_composite.news_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: News Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.news_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.news_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.news_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.news_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.news_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Best Bid Offer Message: The top-of-book has changed for an Orderbook.

tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid_offer_message = {}

-- Size: Best Bid Offer Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid_offer_message.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid_size.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer_size.size

-- Display: Best Bid Offer Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid_offer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Bid Offer Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid_offer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer (record lookup)
  index, orderbook, orderbook_record = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.lookup(buffer, index, packet, parent)

  -- Best Bid: Integer
  index, best_bid = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_best_bid.dissect(buffer, index, packet, parent)

  -- Best Bid Size: Integer
  index, best_bid_size = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid_size.dissect(buffer, index, packet, parent)

  -- Best Offer: Integer
  index, best_offer = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_best_offer.dissect(buffer, index, packet, parent)

  -- Best Offer Size: Integer
  index, best_offer_size = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Bid Offer Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid_offer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.best_bid_offer_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid_offer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid_offer_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid_offer_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Index Value Message: The value of an Index has been updated.

tadawul_saudiexchange_totalview_itch_v1_9_composite.index_value_message = {}

-- Size: Index Value Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.index_value_message.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.value.size

-- Display: Index Value Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.index_value_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Value Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.index_value_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer (record lookup)
  index, orderbook, orderbook_record = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.lookup(buffer, index, packet, parent)

  -- Value: Integer
  index, value = tadawul_saudiexchange_totalview_itch_v1_9_composite.value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Index Value Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.index_value_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.index_value_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.index_value_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.index_value_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.index_value_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Index Member Directory Message: Provides a member of an Index.

tadawul_saudiexchange_totalview_itch_v1_9_composite.index_member_directory_message = {}

-- Size: Index Member Directory Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.index_member_directory_message.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.index_orderbook.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.member_orderbook.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.weight.size

-- Display: Index Member Directory Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.index_member_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Member Directory Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.index_member_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.dissect(buffer, index, packet, parent)

  -- Index Orderbook: Integer (record lookup)
  index, index_orderbook, index_orderbook_record = tadawul_saudiexchange_totalview_itch_v1_9_composite.index_orderbook.lookup(buffer, index, packet, parent)

  -- Member Orderbook: Integer (record lookup)
  index, member_orderbook, member_orderbook_record = tadawul_saudiexchange_totalview_itch_v1_9_composite.member_orderbook.lookup(buffer, index, packet, parent)

  -- Weight: Integer
  index, weight = tadawul_saudiexchange_totalview_itch_v1_9_composite.weight.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Index Member Directory Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.index_member_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.index_member_directory_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.index_member_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.index_member_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.index_member_directory_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Orderbook Price Message: A reference/close/settlement price has changed for a book.

tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_price_message = {}

-- Size: Orderbook Price Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_price_message.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.price.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.price_type.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_price_reason.size

-- Display: Orderbook Price Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orderbook Price Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer (record lookup)
  index, orderbook, orderbook_record = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.lookup(buffer, index, packet, parent)

  -- Price: Integer
  index, price = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_price.dissect(buffer, index, packet, parent)

  -- Price Type: Alpha
  index, price_type = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_type.dissect(buffer, index, packet, parent)

  -- Orderbook Price Reason: Alpha
  index, orderbook_price_reason = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_price_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Orderbook Price Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.orderbook_price_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Indicative Price Quantity Message: Theoretical Opening Price has changed for a book.

tadawul_saudiexchange_totalview_itch_v1_9_composite.indicative_price_quantity_message = {}

-- Size: Indicative Price Quantity Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.indicative_price_quantity_message.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_quantity.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.best_offer.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_price.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.cross_type.size

-- Display: Indicative Price Quantity Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.indicative_price_quantity_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Indicative Price Quantity Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.indicative_price_quantity_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.dissect(buffer, index, packet, parent)

  -- Theoretical Opening Quantity: Integer
  index, theoretical_opening_quantity = tadawul_saudiexchange_totalview_itch_v1_9_composite.theoretical_opening_quantity.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer (record lookup)
  index, orderbook, orderbook_record = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.lookup(buffer, index, packet, parent)

  -- Best Bid: Integer
  index, best_bid = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_best_bid.dissect(buffer, index, packet, parent)

  -- Best Offer: Integer
  index, best_offer = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_best_offer.dissect(buffer, index, packet, parent)

  -- Theoretical Opening Price: Integer
  index, theoretical_opening_price = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_theoretical_opening_price.dissect(buffer, index, packet, parent)

  -- Cross Type: Alpha
  index, cross_type = tadawul_saudiexchange_totalview_itch_v1_9_composite.cross_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Indicative Price Quantity Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.indicative_price_quantity_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.indicative_price_quantity_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.indicative_price_quantity_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.indicative_price_quantity_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.indicative_price_quantity_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Replace Message: An order in the book has been updated.

tadawul_saudiexchange_totalview_itch_v1_9_composite.order_replace_message = {}

-- Size: Order Replace Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_replace_message.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.original_order_number.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.new_order_number.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.price.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.yield.size

-- Display: Order Replace Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_replace_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replace Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_replace_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.dissect(buffer, index, packet, parent)

  -- Original Order Number: Integer (record lookup)
  index, original_order_number, original_order_number_record = tadawul_saudiexchange_totalview_itch_v1_9_composite.original_order_number.lookup(buffer, index, packet, parent)

  -- New Order Number: Integer
  index, new_order_number = tadawul_saudiexchange_totalview_itch_v1_9_composite.new_order_number.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_price.dissect(buffer, index, packet, parent)

  -- Yield: Integer
  index, yield = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_yield.dissect(buffer, index, packet, parent)

  -- File Add Order Message record again by new_order_number
  if show.records and not packet.visited then
    local rekeyed = tadawul_saudiexchange_totalview_itch_v1_9_composite.add_order_message.current
    if rekeyed ~= nil then
      tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.current.add_order_message[tostring(new_order_number)] = {
        record_frame = packet.number,
        record_previous = tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.current.add_order_message[tostring(new_order_number)],
        orderbook = rekeyed.orderbook,
      }
    end
  end

  return index
end

-- Dissect: Order Replace Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_replace_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.order_replace_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_replace_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_replace_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.order_replace_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Delete Message: An order in the book has been removed.

tadawul_saudiexchange_totalview_itch_v1_9_composite.order_delete_message = {}

-- Size: Order Delete Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_delete_message.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.order_number.size

-- Display: Order Delete Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Delete Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer (record lookup)
  index, order_number, order_number_record = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_number.lookup(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Delete Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.order_delete_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.order_delete_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Message: A quantity not published in the book has been traded.

tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_message = {}

-- Size: Trade Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_message.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.executed_quantity.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.printable.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_price.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.match_number.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_indicator.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_yield.size

-- Display: Trade Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Integer
  index, executed_quantity = tadawul_saudiexchange_totalview_itch_v1_9_composite.executed_quantity.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer (record lookup)
  index, orderbook, orderbook_record = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.lookup(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = tadawul_saudiexchange_totalview_itch_v1_9_composite.printable.dissect(buffer, index, packet, parent)

  -- Execution Price: Integer
  index, execution_price = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_execution_price.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = tadawul_saudiexchange_totalview_itch_v1_9_composite.match_number.dissect(buffer, index, packet, parent)

  -- Trade Indicator: Alpha
  index, trade_indicator = tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_indicator.dissect(buffer, index, packet, parent)

  -- Execution Yield: Integer
  index, execution_yield = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_execution_yield.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.trade_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Executed With Price Message: An order in the book has been traded at the specified Price.

tadawul_saudiexchange_totalview_itch_v1_9_composite.order_executed_with_price_message = {}

-- Size: Order Executed With Price Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_executed_with_price_message.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.order_number.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.executed_quantity.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.match_number.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_indicator.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.printable.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_price.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.execution_yield.size

-- Display: Order Executed With Price Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_executed_with_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed With Price Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_executed_with_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer (record lookup)
  index, order_number, order_number_record = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_number.lookup(buffer, index, packet, parent)

  -- Executed Quantity: Integer
  index, executed_quantity = tadawul_saudiexchange_totalview_itch_v1_9_composite.executed_quantity.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = tadawul_saudiexchange_totalview_itch_v1_9_composite.match_number.dissect(buffer, index, packet, parent)

  -- Trade Indicator: Alpha
  index, trade_indicator = tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_indicator.dissect(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = tadawul_saudiexchange_totalview_itch_v1_9_composite.printable.dissect(buffer, index, packet, parent)

  -- Execution Price: Integer
  index, execution_price = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_execution_price.dissect(buffer, index, packet, parent)

  -- Execution Yield: Integer
  index, execution_yield = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_execution_yield.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed With Price Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_executed_with_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.order_executed_with_price_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_executed_with_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_executed_with_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.order_executed_with_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Executed Message: An order in the book has been traded at its resting Price.

tadawul_saudiexchange_totalview_itch_v1_9_composite.order_executed_message = {}

-- Size: Order Executed Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_executed_message.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.order_number.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.executed_quantity.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.match_number.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_indicator.size

-- Display: Order Executed Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer (record lookup)
  index, order_number, order_number_record = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_number.lookup(buffer, index, packet, parent)

  -- Executed Quantity: Integer
  index, executed_quantity = tadawul_saudiexchange_totalview_itch_v1_9_composite.executed_quantity.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = tadawul_saudiexchange_totalview_itch_v1_9_composite.match_number.dissect(buffer, index, packet, parent)

  -- Trade Indicator: Alpha
  index, trade_indicator = tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.order_executed_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Add Order Message: An order has been added to the book.

tadawul_saudiexchange_totalview_itch_v1_9_composite.add_order_message = {}

-- Size: Add Order Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.add_order_message.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.order_number.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.side.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.price.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.yield.size

-- Display: Add Order Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_number.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = tadawul_saudiexchange_totalview_itch_v1_9_composite.side.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer (record lookup)
  index, orderbook, orderbook_record = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.lookup(buffer, index, packet, parent)

  -- Price: Integer
  index, price = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_price.dissect(buffer, index, packet, parent)

  -- Yield: Integer
  index, yield = tadawul_saudiexchange_totalview_itch_v1_9_composite.scaled_yield.dissect(buffer, index, packet, parent)

  -- Cache Add Order Message record by order_number
  if show.records and not packet.visited then
    tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.current.add_order_message[tostring(order_number)] = {
      record_frame = packet.number,
      record_previous = tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.current.add_order_message[tostring(order_number)],
      orderbook = orderbook,
    }
  end

  return index
end

-- Dissect: Add Order Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.add_order_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Orderbook Trading Action Message: Suspension/unsuspension of an Orderbook.

tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_trading_action_message = {}

-- Size: Orderbook Trading Action Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_trading_action_message.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_state.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_action_reason.size

-- Display: Orderbook Trading Action Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orderbook Trading Action Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer (record lookup)
  index, orderbook, orderbook_record = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.lookup(buffer, index, packet, parent)

  -- Trading State: Alpha
  index, trading_state = tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_state.dissect(buffer, index, packet, parent)

  -- Trading Action Reason: Alpha
  index, trading_action_reason = tadawul_saudiexchange_totalview_itch_v1_9_composite.trading_action_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Orderbook Trading Action Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.orderbook_trading_action_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Orderbook Directory Message: Reference data for an Orderbook.

tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message = {}

-- Size: Orderbook Directory Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.isin.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.sec_code.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.currency.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.group.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.minimum_quantity.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_table_id.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_table_id.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.price_decimals.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.delisting_or_maturity_date.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.quotation_basis.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.instrument.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.underlying_orderbook.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_price.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_interval.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_price_decimal.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.put_call.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.yield_decimals.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.open_interest.size

-- Display: Orderbook Directory Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orderbook Directory Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer
  index, orderbook = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook.dissect(buffer, index, packet, parent)

  -- Isin: Alpha
  index, isin = tadawul_saudiexchange_totalview_itch_v1_9_composite.isin.dissect(buffer, index, packet, parent)

  -- Sec Code: Alpha
  index, sec_code = tadawul_saudiexchange_totalview_itch_v1_9_composite.sec_code.dissect(buffer, index, packet, parent)

  -- Currency: Alpha
  index, currency = tadawul_saudiexchange_totalview_itch_v1_9_composite.currency.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = tadawul_saudiexchange_totalview_itch_v1_9_composite.group.dissect(buffer, index, packet, parent)

  -- Minimum Quantity: Integer
  index, minimum_quantity = tadawul_saudiexchange_totalview_itch_v1_9_composite.minimum_quantity.dissect(buffer, index, packet, parent)

  -- Quantity Tick Size Table Id: Integer
  index, quantity_tick_size_table_id = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Price Tick Size Table Id: Integer
  index, price_tick_size_table_id = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Price Decimals: Integer
  index, price_decimals = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_decimals.dissect(buffer, index, packet, parent)

  -- Delisting Or Maturity Date: Integer
  index, delisting_or_maturity_date = tadawul_saudiexchange_totalview_itch_v1_9_composite.delisting_or_maturity_date.dissect(buffer, index, packet, parent)

  -- Quotation Basis: Alpha
  index, quotation_basis = tadawul_saudiexchange_totalview_itch_v1_9_composite.quotation_basis.dissect(buffer, index, packet, parent)

  -- Instrument: Alpha
  index, instrument = tadawul_saudiexchange_totalview_itch_v1_9_composite.instrument.dissect(buffer, index, packet, parent)

  -- Underlying Orderbook: Integer
  index, underlying_orderbook = tadawul_saudiexchange_totalview_itch_v1_9_composite.underlying_orderbook.dissect(buffer, index, packet, parent)

  -- Strike Price: Integer
  index, strike_price = tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_price.dissect(buffer, index, packet, parent)

  -- Strike Interval: Integer
  index, strike_interval = tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_interval.dissect(buffer, index, packet, parent)

  -- Strike Price Decimal: Integer
  index, strike_price_decimal = tadawul_saudiexchange_totalview_itch_v1_9_composite.strike_price_decimal.dissect(buffer, index, packet, parent)

  -- Put Call: Alpha
  index, put_call = tadawul_saudiexchange_totalview_itch_v1_9_composite.put_call.dissect(buffer, index, packet, parent)

  -- Yield Decimals: Integer
  index, yield_decimals = tadawul_saudiexchange_totalview_itch_v1_9_composite.yield_decimals.dissect(buffer, index, packet, parent)

  -- Open Interest: Integer
  index, open_interest = tadawul_saudiexchange_totalview_itch_v1_9_composite.open_interest.dissect(buffer, index, packet, parent)

  -- Cache Orderbook Directory Message record by orderbook
  if show.records and not packet.visited then
    tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.current.orderbook_directory_message[orderbook] = {
      record_frame = packet.number,
      record_previous = tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.current.orderbook_directory_message[orderbook],
      orderbook = orderbook,
      isin = isin,
      sec_code = sec_code,
      currency = currency,
      group = group,
      minimum_quantity = minimum_quantity,
      quantity_tick_size_table_id = quantity_tick_size_table_id,
      price_tick_size_table_id = price_tick_size_table_id,
      price_decimals = price_decimals,
      delisting_or_maturity_date = delisting_or_maturity_date,
      quotation_basis = quotation_basis,
      instrument = instrument,
      underlying_orderbook = underlying_orderbook,
      strike_price = strike_price,
      strike_interval = strike_interval,
      strike_price_decimal = strike_price_decimal,
      put_call = put_call,
      yield_decimals = yield_decimals,
      open_interest = open_interest,
    }
  end

  return index
end

-- Dissect: Orderbook Directory Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.orderbook_directory_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quantity Tick Size Message: Quantity tick table for one or more Orderbooks.

tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_message = {}

-- Size: Quantity Tick Size Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_message.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_table_id.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_start.size

-- Display: Quantity Tick Size Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quantity Tick Size Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.dissect(buffer, index, packet, parent)

  -- Quantity Tick Size Table Id: Integer
  index, quantity_tick_size_table_id = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Quantity Tick Size: Integer
  index, quantity_tick_size = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size.dissect(buffer, index, packet, parent)

  -- Quantity Start: Integer
  index, quantity_start = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_start.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quantity Tick Size Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.quantity_tick_size_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Price Tick Size Message: Price tick table for one or more Orderbooks.

tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_message = {}

-- Size: Price Tick Size Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_message.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_table_id.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.price_start.size

-- Display: Price Tick Size Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Tick Size Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.dissect(buffer, index, packet, parent)

  -- Price Tick Size Table Id: Integer
  index, price_tick_size_table_id = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Price Tick Size: Integer
  index, price_tick_size = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size.dissect(buffer, index, packet, parent)

  -- Price Start: Integer
  index, price_start = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_start.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Tick Size Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.price_tick_size_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- System Event Message: Trading system event has been triggered.

tadawul_saudiexchange_totalview_itch_v1_9_composite.system_event_message = {}

-- Size: System Event Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.system_event_message.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.nanoseconds.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.group.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.event_code.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_optional.size

-- Display: System Event Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = tadawul_saudiexchange_totalview_itch_v1_9_composite.group.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = tadawul_saudiexchange_totalview_itch_v1_9_composite.event_code.dissect(buffer, index, packet, parent)

  -- Orderbook Optional: Integer (record lookup)
  index, orderbook_optional, orderbook_optional_record = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_optional.lookup(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.system_event_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Timestamp Seconds Message: Number of seconds since midnight of the start of the trading day.

tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp_seconds_message = {}

-- Size: Timestamp Seconds Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp_seconds_message.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.second.size

-- Display: Timestamp Seconds Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp_seconds_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Timestamp Seconds Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp_seconds_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Second: Integer
  index, second = tadawul_saudiexchange_totalview_itch_v1_9_composite.second.dissect(buffer, index, packet, parent)

  -- Store Second Value
  tadawul_saudiexchange_totalview_itch_v1_9_composite.second.current = second

  if not packet.visited then
    tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.current.second.last = second
  end

  return index
end

-- Dissect: Timestamp Seconds Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp_seconds_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.timestamp_seconds_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp_seconds_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp_seconds_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp_seconds_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_message = {}

-- Dispatch: Sequenced Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_message.dispatch = {
  ["T"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.timestamp_seconds_message.dissect,
  ["S"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.system_event_message.dissect,
  ["L"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.price_tick_size_message.dissect,
  ["M"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.quantity_tick_size_message.dissect,
  ["R"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_directory_message.dissect,
  ["H"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_trading_action_message.dissect,
  ["A"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.add_order_message.dissect,
  ["E"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_executed_message.dissect,
  ["C"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_executed_with_price_message.dissect,
  ["P"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.trade_message.dissect,
  ["D"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_delete_message.dissect,
  ["U"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.order_replace_message.dissect,
  ["I"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.indicative_price_quantity_message.dissect,
  ["X"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.orderbook_price_message.dissect,
  ["Y"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.index_member_directory_message.dissect,
  ["Z"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.index_value_message.dissect,
  ["Q"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.best_bid_offer_message.dissect,
  ["N"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.news_message.dissect,
}

-- Dissect: Sequenced Message
tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(tadawul_saudiexchange_totalview_itch_v1_9_composite.accepted_sequence_number.current)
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
          local sequence = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if tadawul_saudiexchange_totalview_itch_v1_9_composite.stream_frame ~= packet.number or tadawul_saudiexchange_totalview_itch_v1_9_composite.stream_occurrence >= #memo then
          tadawul_saudiexchange_totalview_itch_v1_9_composite.stream_frame = packet.number
          tadawul_saudiexchange_totalview_itch_v1_9_composite.stream_occurrence = 0
        end
        tadawul_saudiexchange_totalview_itch_v1_9_composite.stream_occurrence = tadawul_saudiexchange_totalview_itch_v1_9_composite.stream_occurrence + 1
        local value = memo[tadawul_saudiexchange_totalview_itch_v1_9_composite.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 18 values
  index, sequenced_message_type = tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 18 branches
  index = tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.sequenced_data_packet, buffer(offset, 0))
    local current = tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-----------------------------------------------------------------------
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

tadawul_saudiexchange_totalview_itch_v1_9_composite.login_rejected_packet = {}

-- Size: Login Rejected Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.login_rejected_packet.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.reject_reason_code.size

-- Display: Login Rejected Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = tadawul_saudiexchange_totalview_itch_v1_9_composite.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.login_rejected_packet, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

tadawul_saudiexchange_totalview_itch_v1_9_composite.login_accepted_packet = {}

-- Size: Login Accepted Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.login_accepted_packet.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.accepted_session.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.accepted_sequence_number.size

-- Display: Login Accepted Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = tadawul_saudiexchange_totalview_itch_v1_9_composite.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = tadawul_saudiexchange_totalview_itch_v1_9_composite.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  tadawul_saudiexchange_totalview_itch_v1_9_composite.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.login_accepted_packet, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

tadawul_saudiexchange_totalview_itch_v1_9_composite.debug_packet = {}

-- Calculate size of: Debug Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = tadawul_saudiexchange_totalview_itch_v1_9_composite.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.debug_packet, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Payload: Branch

tadawul_saudiexchange_totalview_itch_v1_9_composite.server_payload = {}

-- Dispatch: Server Payload
tadawul_saudiexchange_totalview_itch_v1_9_composite.server_payload.dispatch = {
  ["+"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.debug_packet.dissect,
  ["A"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.login_accepted_packet.dissect,
  ["J"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.login_rejected_packet.dissect,
  ["S"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.sequenced_data_packet.dissect,
  ["H"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.server_heartbeat.dissect,
  ["Z"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.end_of_session.dissect,
}

-- Dissect: Server Payload
tadawul_saudiexchange_totalview_itch_v1_9_composite.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = tadawul_saudiexchange_totalview_itch_v1_9_composite.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Server Packet Header: Packet header of a packet sent by the server

tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_header = {}

-- Size: Server Packet Header
tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_header.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.packet_length.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_type.size

-- Display: Server Packet Header
tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = tadawul_saudiexchange_totalview_itch_v1_9_composite.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.server_packet_header, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

tadawul_saudiexchange_totalview_itch_v1_9_composite.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = tadawul_saudiexchange_totalview_itch_v1_9_composite.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(tadawul_saudiexchange_totalview_itch_v1_9_composite.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(tadawul_saudiexchange_totalview_itch_v1_9_composite.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_header.size then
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

tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet = {}

-- Verify required size of Tcp packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet.requiredsize = function(buffer)
  return buffer:len() >= tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet_header.size
end

-- Dissect Server Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
    data.second.frames[packet.number] = data.second.last
  end
  tadawul_saudiexchange_totalview_itch_v1_9_composite.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  tadawul_saudiexchange_totalview_itch_v1_9_composite.second.current = data.second.frames[packet.number]
  tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = tadawul_saudiexchange_totalview_itch_v1_9_composite.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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

tadawul_saudiexchange_totalview_itch_v1_9_composite.logout_request = {}

-- Display: Logout Request
tadawul_saudiexchange_totalview_itch_v1_9_composite.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
tadawul_saudiexchange_totalview_itch_v1_9_composite.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Client Heartbeat: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

tadawul_saudiexchange_totalview_itch_v1_9_composite.client_heartbeat = {}

-- Display: Client Heartbeat
tadawul_saudiexchange_totalview_itch_v1_9_composite.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
tadawul_saudiexchange_totalview_itch_v1_9_composite.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String
  index, unsequenced_message_type = tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Unsequenced Message
  local size_of_unsequenced_message = packet_length - 2

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_message.dissect(buffer, index, packet, parent, size_of_unsequenced_message)

  return index
end

-- Dissect: Unsequenced Data Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-----------------------------------------------------------------------
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

tadawul_saudiexchange_totalview_itch_v1_9_composite.login_request_packet = {}

-- Size: Login Request Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.login_request_packet.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.username.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.password.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.requested_session.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.requested_sequence_number.size

-- Display: Login Request Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = tadawul_saudiexchange_totalview_itch_v1_9_composite.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = tadawul_saudiexchange_totalview_itch_v1_9_composite.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = tadawul_saudiexchange_totalview_itch_v1_9_composite.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = tadawul_saudiexchange_totalview_itch_v1_9_composite.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.login_request_packet, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Payload: Branch

tadawul_saudiexchange_totalview_itch_v1_9_composite.client_payload = {}

-- Dispatch: Client Payload
tadawul_saudiexchange_totalview_itch_v1_9_composite.client_payload.dispatch = {
  ["+"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.debug_packet.dissect,
  ["L"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.login_request_packet.dissect,
  ["U"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.unsequenced_data_packet.dissect,
  ["R"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.client_heartbeat.dissect,
  ["O"] = tadawul_saudiexchange_totalview_itch_v1_9_composite.logout_request.dissect,
}

-- Dissect: Client Payload
tadawul_saudiexchange_totalview_itch_v1_9_composite.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = tadawul_saudiexchange_totalview_itch_v1_9_composite.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Client Packet Header: Packet header of a packet sent by the client

tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_header = {}

-- Size: Client Packet Header
tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_header.size =
  tadawul_saudiexchange_totalview_itch_v1_9_composite.packet_length.size + 
  tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_type.size

-- Display: Client Packet Header
tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = tadawul_saudiexchange_totalview_itch_v1_9_composite.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.client_packet_header, buffer(offset, 0))
    local index = tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

tadawul_saudiexchange_totalview_itch_v1_9_composite.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = tadawul_saudiexchange_totalview_itch_v1_9_composite.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(tadawul_saudiexchange_totalview_itch_v1_9_composite.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = tadawul_saudiexchange_totalview_itch_v1_9_composite.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(tadawul_saudiexchange_totalview_itch_v1_9_composite.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_header.size then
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

tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet = {}

-- Verify required size of Tcp packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet.requiredsize = function(buffer)
  return buffer:len() >= tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet_header.size
end

-- Dissect Client Packet
tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = tadawul_saudiexchange_totalview_itch_v1_9_composite.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.init()
  tadawul_saudiexchange_totalview_itch_v1_9_composite.accepted_sequence_number.current = nil
  tadawul_saudiexchange_totalview_itch_v1_9_composite.second.current = nil
  tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.current = nil
  tadawul_saudiexchange_totalview_itch_v1_9_composite.conversation.flows = {}
end

-- Connection roles for Tadawul SaudiExchange TotalView Itch 1.9.Composite: Client is the initiator, Server is the acceptor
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
tadawul_saudiexchange_totalview_itch_v1_9_composite.role = function(packet, buffer)
  if omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.acceptor_port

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
    if buffer ~= nil and not tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet.fingerprint(buffer) and tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.prefs.swap_sides then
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
tadawul_saudiexchange_totalview_itch_v1_9_composite.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Tadawul SaudiExchange TotalView Itch 1.9.Composite
function omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.name

  local role = tadawul_saudiexchange_totalview_itch_v1_9_composite.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite, buffer(), omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.description, "("..buffer:len().." Bytes)")
    return tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_tadawul_saudiexchange_totalview_itch_v1_9_composite, buffer(), omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.description, "("..buffer:len().." Bytes)")
  return tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet.fingerprint = function(buffer)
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
tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for Tadawul SaudiExchange TotalView Itch 1.9.Composite (Tcp)
local function omi_tadawul_saudiexchange_totalview_itch_v1_9_composite_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not tadawul_saudiexchange_totalview_itch_v1_9_composite.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_tadawul_saudiexchange_totalview_itch_v1_9_composite
  omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Tadawul SaudiExchange TotalView Itch 1.9.Composite (Tcp)
local function omi_tadawul_saudiexchange_totalview_itch_v1_9_composite_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not tadawul_saudiexchange_totalview_itch_v1_9_composite.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_tadawul_saudiexchange_totalview_itch_v1_9_composite
  omi_tadawul_saudiexchange_totalview_itch_v1_9_composite.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Tadawul SaudiExchange TotalView Itch 1.9.Composite (Tcp): apply the heuristic of the sender's connection role
local function omi_tadawul_saudiexchange_totalview_itch_v1_9_composite_tcp_heuristic(buffer, packet, parent)
  local role = tadawul_saudiexchange_totalview_itch_v1_9_composite.role(packet)
  local initiator = omi_tadawul_saudiexchange_totalview_itch_v1_9_composite_tcp_initiator_heuristic
  local acceptor = omi_tadawul_saudiexchange_totalview_itch_v1_9_composite_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  tadawul_saudiexchange_totalview_itch_v1_9_composite.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  tadawul_saudiexchange_totalview_itch_v1_9_composite.swap(packet)

  return false
end

-- Register Heuristics for Tadawul SaudiExchange TotalView Itch 1.9.Composite
omi_tadawul_saudiexchange_totalview_itch_v1_9_composite:register_heuristic("tcp", omi_tadawul_saudiexchange_totalview_itch_v1_9_composite_tcp_heuristic)

-- Register Tadawul SaudiExchange TotalView Itch 1.9.Composite for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_tadawul_saudiexchange_totalview_itch_v1_9_composite)
