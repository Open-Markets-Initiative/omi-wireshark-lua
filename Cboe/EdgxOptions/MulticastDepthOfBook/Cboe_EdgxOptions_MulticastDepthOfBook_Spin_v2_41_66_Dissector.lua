-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe EdgxOptions MulticastDepthOfBook Spin 2.41.66 Protocol
local omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66 = Proto("Omi.Cboe.EdgxOptions.MulticastDepthOfBook.Spin.v2.41.66", "Cboe EdgxOptions MulticastDepthOfBook Spin 2.41.66")

-- Protocol table
local cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe EdgxOptions MulticastDepthOfBook Spin 2.41.66 Fields
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.add_flags = ProtoField.new("Add Flags", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.addflags", ftypes.STRING, nil, nil, nil, "Add Flags bit field used in Add Order Long, Add Order Short, and Add Order Expanded messages.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.aon = ProtoField.new("Aon", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.aon", ftypes.UINT8, {[0]="Order Is A Firm Quote", [1]="Order Is Aon All Or None"}, base.DEC, 0x08, "Options only. 0 = Firm quote, 1 = AON (All or None).")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.auction_end_offset = ProtoField.new("Auction End Offset", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.auctionendoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last timestamp.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.auction_id = ProtoField.new("Auction Id", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.auctionid", ftypes.UINT64, nil, nil, nil, "Day specific identifier assigned to this auction.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.auction_only_price = ProtoField.new("Auction Only Price", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.auctiononlyprice", ftypes.DOUBLE, nil, nil, nil, "Uncollared VMIM price computed on the queuing book only.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.auction_type = ProtoField.new("Auction Type", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.auctiontype", ftypes.STRING, nil, nil, nil, "G = GTH Opening (C1 Only), O = RTH Opening (C1 Only), H = Halt Re-Opening, V = Volatility Opening.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.buy_contracts = ProtoField.new("Buy Contracts", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.buycontracts", ftypes.UINT32, nil, nil, nil, "Cumulative Buy contracts at the Reference Price and above.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.canceled_quantity_long = ProtoField.new("Canceled Quantity Long", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.canceledquantitylong", ftypes.UINT32, nil, nil, nil, "Number of contracts canceled.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.canceled_quantity_short = ProtoField.new("Canceled Quantity Short", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.canceledquantityshort", ftypes.UINT16, nil, nil, nil, "Number of contracts canceled.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.client_id = ProtoField.new("Client Id", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.clientid", ftypes.STRING, nil, nil, nil, "Optional user specified value attributed to this quote. Space filled otherwise.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.composite_market_bid_price = ProtoField.new("Composite Market Bid Price", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.compositemarketbidprice", ftypes.DOUBLE, nil, nil, nil, "Bid Price of the prevailing Composite Market.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.composite_market_offer_price = ProtoField.new("Composite Market Offer Price", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.compositemarketofferprice", ftypes.DOUBLE, nil, nil, nil, "Offer Price of the prevailing Composite Market.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.contracts = ProtoField.new("Contracts", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.contracts", ftypes.UINT32, nil, nil, nil, "Cumulative number of contracts executed during the auction or CMC matching.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.customer_indicator = ProtoField.new("Customer Indicator", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.customerindicator", ftypes.STRING, nil, nil, nil, "Customer Indicator. Space means N/A on C2 Options.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.display = ProtoField.new("Display", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.display", ftypes.UINT8, {[0]="Order Is Not Aggregated In The Cboe Sip Quote", [1]="Order Is Aggregated In The Cboe Sip Quote"}, base.DEC, 0x01, "0 = Order is not aggregated in the SIP quote, 1 = Order is aggregated in the SIP quote.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.executed_quantity = ProtoField.new("Executed Quantity", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.executedquantity", ftypes.UINT32, nil, nil, nil, "Number of contracts executed.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.execution_id = ProtoField.new("Execution Id", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.executionid", ftypes.UINT64, nil, nil, nil, "Cboe generated day-unique execution identifier of this execution. Execution Id is also referenced in the Trade Break message.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.expanded_symbol = ProtoField.new("Expanded Symbol", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.expandedsymbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.feed_symbol = ProtoField.new("Feed Symbol", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.feedsymbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.filler = ProtoField.new("Filler", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.filler", ftypes.STRING, nil, nil, nil, "(space filled)")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.gth_trading_status = ProtoField.new("Gth Trading Status", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.gthtradingstatus", ftypes.STRING, nil, nil, nil, "C1 Only. H = Halted, Q = Quote-Only, R = Opening Rotation, T = Trading.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.indicative_price = ProtoField.new("Indicative Price", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.indicativeprice", ftypes.DOUBLE, nil, nil, nil, "Collared VMIM price computed on the combined queuing book and the continuous book.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.instrument_count = ProtoField.new("Instrument Count", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.instrumentcount", ftypes.UINT32, nil, nil, nil, "Number of Symbol Mapping and Complex Instrument Definition messages (if applicable) which will be contained in this spin.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.instrument_definition_response_status = ProtoField.new("Instrument Definition Response Status", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.instrumentdefinitionresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted or reason for reject. All non-A status codes should be interpreted as a reject.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.length = ProtoField.new("Length", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.login_response_status = ProtoField.new("Login Response Status", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.loginresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted or reason for reject.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.lower_strike_price = ProtoField.new("Lower Strike Price", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.lowerstrikeprice", ftypes.DOUBLE, nil, nil, nil, "SOQ lower strike price.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.maintain_priority = ProtoField.new("Maintain Priority", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.maintainpriority", ftypes.UINT8, {[0]="Reset Priority", [1]="Maintain Priority"}, base.DEC, 0x02, "0 = Reset priority, 1 = Maintain priority.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.message_count = ProtoField.new("Message Count", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.message_length = ProtoField.new("Message Length", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.message_type = ProtoField.new("Message Type", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.modify_flags = ProtoField.new("Modify Flags", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.modifyflags", ftypes.STRING, nil, nil, nil, "Modify Flags bit field used in Modify Order Long and Modify Order Short messages.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.multiplier = ProtoField.new("Multiplier", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.multiplier", ftypes.DOUBLE, nil, nil, nil, "Width multiplier.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.opening_condition = ProtoField.new("Opening Condition", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.openingcondition", ftypes.STRING, nil, nil, nil, "Opening Condition.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.order_count = ProtoField.new("Order Count", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.ordercount", ftypes.UINT32, nil, nil, nil, "Number of Add Order messages which will be contained in this spin.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.order_id = ProtoField.new("Order Id", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.orderid", ftypes.UINT64, nil, nil, nil, "Day-specific identifier assigned to this order.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.osi_symbol = ProtoField.new("Osi Symbol", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.osisymbol", ftypes.STRING, nil, nil, nil, "OSI Symbol.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.participant_id = ProtoField.new("Participant Id", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.participantid", ftypes.STRING, nil, nil, nil, "Optionally specified. If specified, the Executing Firm ID of firm attributed to this quote. Space filled otherwise.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.password = ProtoField.new("Password", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.password", ftypes.STRING, nil, nil, nil, "Password supplied by Cboe.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.price_long = ProtoField.new("Price Long", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.pricelong", ftypes.DOUBLE, nil, nil, nil, "The limit order price.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.price_short = ProtoField.new("Price Short", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.priceshort", ftypes.DOUBLE, nil, nil, nil, "The limit order price.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.quantity_long = ProtoField.new("Quantity Long", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.quantitylong", ftypes.UINT32, nil, nil, nil, "Number of contracts being added to the book (may be less than the number entered).")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.quantity_short = ProtoField.new("Quantity Short", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.quantityshort", ftypes.UINT16, nil, nil, nil, "Number of contracts being added to the book (may be less than the number entered).")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.reference_price = ProtoField.new("Reference Price", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.referenceprice", ftypes.DOUBLE, nil, nil, nil, "Collared VMIM price computed on the queuing book only.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.remaining_quantity = ProtoField.new("Remaining Quantity", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.remainingquantity", ftypes.UINT32, nil, nil, nil, "Number of contracts remaining after the execution.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.reserved_1 = ProtoField.new("Reserved 1", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.reserved_2 = ProtoField.new("Reserved 2", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.reserved_3 = ProtoField.new("Reserved 3", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.reserved3", ftypes.UINT8, nil, base.DEC, 0x07, "Bits 0-2 Reserved (Bit 0 set to 1).")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.reserved_4 = ProtoField.new("Reserved 4", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.reserved4", ftypes.UINT8, nil, base.DEC, 0xF0, "Reserved.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.reserved_5 = ProtoField.new("Reserved 5", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.reserved5", ftypes.BYTES, nil, nil, nil, "Reserved.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.reserved_6 = ProtoField.new("Reserved 6", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.reserved6", ftypes.UINT8, nil, base.DEC, 0xFC, "Reserved.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.secondreserved1", ftypes.BYTES, nil, nil, nil, "Reserved.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.sell_contracts = ProtoField.new("Sell Contracts", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.sellcontracts", ftypes.UINT32, nil, nil, nil, "Cumulative Sell contracts at the Reference Price and below.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.sequence = ProtoField.new("Sequence", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.sequence", ftypes.UINT32, nil, nil, nil, "Spin is available which is current through this sequence number.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.session_sub_id = ProtoField.new("Session Sub Id", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.sessionsubid", ftypes.STRING, nil, nil, nil, "SessionSubId supplied by Cboe.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.side = ProtoField.new("Side", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.side", ftypes.STRING, nil, nil, nil, "B or S.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.side_indicator = ProtoField.new("Side Indicator", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.sideindicator", ftypes.STRING, nil, nil, nil, "B = Buy Order, S = Sell Order.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.soq_identifier = ProtoField.new("Soq Identifier", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.soqidentifier", ftypes.STRING, nil, nil, nil, "Dissemination symbol of the final SOQ right padded with spaces.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.spin_response_status = ProtoField.new("Spin Response Status", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.spinresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted or reason for reject. All non-A status codes should be interpreted as a reject.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.stock_symbol = ProtoField.new("Stock Symbol", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.stocksymbol", ftypes.STRING, nil, nil, nil, "Stock Symbol right padded with spaces.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.symbol = ProtoField.new("Symbol", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.symbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.symbol_condition = ProtoField.new("Symbol Condition", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.symbolcondition", ftypes.STRING, nil, nil, nil, "N = Normal, C = Closing Only.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.time = ProtoField.new("Time", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.time", ftypes.UINT32, nil, nil, nil, "Number of whole seconds elapsed since the start of the current Eastern Time calendar day, derived by converting the current Eastern wall clock time (HH:MM:SS) to seconds.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.time_offset = ProtoField.new("Time Offset", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.timeoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last unit timestamp.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.trade_condition = ProtoField.new("Trade Condition", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.tradecondition", ftypes.STRING, nil, nil, nil, "Trade Condition. See Options Trade Condition Codes.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.trading_status = ProtoField.new("Trading Status", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.tradingstatus", ftypes.STRING, nil, nil, nil, "H = Halted, L = Curb Trading (C1 Only), Q = Quote-Only, R = Opening Rotation, T = RTH Trading.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.underlying = ProtoField.new("Underlying", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.underlying", ftypes.STRING, nil, nil, nil, "Symbol of underlying equity right padded with spaces.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.unit = ProtoField.new("Unit", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.upper_strike_price = ProtoField.new("Upper Strike Price", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.upperstrikeprice", ftypes.DOUBLE, nil, nil, nil, "SOQ upper strike price.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.username = ProtoField.new("Username", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.username", ftypes.STRING, nil, nil, nil, "Username supplied by Cboe.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.width_type = ProtoField.new("Width Type", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.widthtype", ftypes.STRING, nil, nil, nil, "R = Regular, V = Volatility.")

-- Cboe EdgxOptions MulticastDepthOfBook Spin 2.41.66 Framing
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.message = ProtoField.new("Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.message", ftypes.STRING)
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.message_header = ProtoField.new("Message Header", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.messageheader", ftypes.STRING)
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.packet = ProtoField.new("Packet", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.packet", ftypes.STRING, nil, nil, nil, "Pitch Tcp Packet")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.packet_header = ProtoField.new("Packet Header", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.packetheader", ftypes.STRING)

-- Cboe EdgxOptions MulticastDepthOfBook 2.41.66 Application Messages
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.add_order_expanded_message = ProtoField.new("Add Order Expanded Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.addorderexpandedmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe book. The Expanded variant accommodates larger symbol sizes possible through the ISRA plan and includes additional attribution fields.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.add_order_long_message = ProtoField.new("Add Order Long Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.addorderlongmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe book. It includes a day-specific Order Id assigned by Cboe to the order.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.add_order_short_message = ProtoField.new("Add Order Short Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.addordershortmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe book. The Short variant is used when the price can be represented by a Binary Short Price and the quantity by an unsigned 16-bit integer.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.auction_cancel_message = ProtoField.new("Auction Cancel Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.auctioncancelmessage", ftypes.STRING, nil, nil, nil, "C1 and EDGX Options Only. Auction Cancel messages are used to disseminate the cancelation of an earlier Auction Notification message.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.auction_notification_message = ProtoField.new("Auction Notification Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.auctionnotificationmessage", ftypes.STRING, nil, nil, nil, "C1 and EDGX Options Only. Auction Notification messages are used to disseminate order details of an auction. Auctions will be available for a defined period of time known as the exposure period.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.auction_summary_message = ProtoField.new("Auction Summary Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.auctionsummarymessage", ftypes.STRING, nil, nil, nil, "Auction Summary messages are used to disseminate the results of an auction, including Opening and Re-Opening on the Cboe Options Exchange.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.auction_trade_message = ProtoField.new("Auction Trade Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.auctiontrademessage", ftypes.STRING, nil, nil, nil, "C1 and EDGX Options Only. Auction Trade messages are used to disseminate executions resulting from an options auction.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.constituent_symbol_mapping_message = ProtoField.new("Constituent Symbol Mapping Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.constituentsymbolmappingmessage", ftypes.STRING, nil, nil, nil, "C1 Only. The Constituent Symbol Mapping message is used to communicate which options series are Constituent Series in a Volatility Settlement Special Opening Quote (SOQ).")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.delete_order_message = ProtoField.new("Delete Order Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.deleteordermessage", ftypes.STRING, nil, nil, nil, "The Delete Order message is sent whenever a booked order is cancelled or leaves the order book.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.end_of_session_message = ProtoField.new("End Of Session Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.endofsessionmessage", ftypes.STRING, nil, nil, nil, "The End of Session message is sent for each unit when the unit shuts down for the trading day. This message is used as the signal that processing for the day is complete.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.instrument_definition_finished_message = ProtoField.new("Instrument Definition Finished Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.instrumentdefinitionfinishedmessage", ftypes.BYTES, nil, nil, nil, "The Instrument Definition Finished message is sent to indicate that all Symbol Mapping and Complex Instrument Definition messages for this unit have been sent. An Instrument Definition Finished message is only sent if an Instrument Definition Request message was not rejected.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.instrument_definition_request_message = ProtoField.new("Instrument Definition Request Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.instrumentdefinitionrequestmessage", ftypes.STRING, nil, nil, nil, "The Instrument Definition Request message is used by a user's process to request transmission of this unit's Symbol Mappings and Complex Instrument Definitions. Refer to Options Specific Symbol Processing for more complete details regarding Sequence specification as well as buffering requirements.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.instrument_definition_response_message = ProtoField.new("Instrument Definition Response Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.instrumentdefinitionresponsemessage", ftypes.STRING, nil, nil, nil, "The Instrument Definition Response message is sent in response to a user's Instrument Definition Request message indicating whether a spin will be sent.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.login_message = ProtoField.new("Login Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.loginmessage", ftypes.STRING, nil, nil, nil, "The Login message is the first message sent to the Spin Server by a user's process after the connection to the Spin Server is established. Failure to login before sending any other message type will result in the connection being dropped by the Spin Server. The format of the Login message for the Spin Server is identical to that of the GRP.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.login_response_message = ProtoField.new("Login Response Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.loginresponsemessage", ftypes.STRING, nil, nil, nil, "The Login Response message is sent by the Spin Server to a user's process in response to a Login message. The status field is used to reflect an accepted login or the reason the session was not accepted. If login fails, the connection will be dropped after the Login Response message is sent.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.modify_order_long_message = ProtoField.new("Modify Order Long Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.modifyorderlongmessage", ftypes.STRING, nil, nil, nil, "The Modify Order message is sent whenever an open order is visibly modified. The Order Id refers to the Order Id of the original Add Order message.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.modify_order_short_message = ProtoField.new("Modify Order Short Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.modifyordershortmessage", ftypes.STRING, nil, nil, nil, "The Modify Order message is sent whenever an open order is visibly modified. The Order Id refers to the Order Id of the original Add Order message. The Short variant is used when the price can be represented by a Binary Short Price and the quantity by an unsigned 16-bit integer.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.options_auction_update_message = ProtoField.new("Options Auction Update Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.optionsauctionupdatemessage", ftypes.STRING, nil, nil, nil, "Options Auction Update messages are used to disseminate price and size information and Composite Market bid and offer prices during Opening and Re-Opening (halt) auctions on the Cboe Options Exchange.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.order_executed_at_price_size_message = ProtoField.new("Order Executed At Price Size Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.orderexecutedatpricesizemessage", ftypes.STRING, nil, nil, nil, "Order Executed at Price/Size messages are sent when a visible order on the Cboe book is executed in whole or in part at a different price than the limit price on the original Add Order message or the limit order price in the latest Modify Order message referencing the Order Id.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.order_executed_message = ProtoField.new("Order Executed Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "Order Executed messages are sent when a visible order on the Cboe book is executed in whole or in part. The execution will always be at the displayed price of the resting order.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.reduce_size_long_message = ProtoField.new("Reduce Size Long Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.reducesizelongmessage", ftypes.STRING, nil, nil, nil, "Reduce Size messages are sent when a visible order on the Cboe book is partially reduced.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.reduce_size_short_message = ProtoField.new("Reduce Size Short Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.reducesizeshortmessage", ftypes.STRING, nil, nil, nil, "Reduce Size messages are sent when a visible order on the Cboe book is partially reduced. The Short variant is used when the canceled quantity can be represented by an unsigned 16-bit integer.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.soq_strike_range_update_message = ProtoField.new("Soq Strike Range Update Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.soqstrikerangeupdatemessage", ftypes.STRING, nil, nil, nil, "C1 Only. The SOQ Strike Range Update message disseminates the minimum and maximum strike prices of the strike price range used to calculate the Special Opening Quote (SOQ) on a Volatility Settlement date.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.spin_finished_message = ProtoField.new("Spin Finished Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.spinfinishedmessage", ftypes.STRING, nil, nil, nil, "The Spin Finished message is sent to indicate that all messages for the spin requested have been sent. A Spin Finished message is only sent if a Spin Request message was not rejected. Upon receipt of a Spin Finished message, any buffered multicast messages should be applied to the member's copy of the book to make it current.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.spin_image_available_message = ProtoField.new("Spin Image Available Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.spinimageavailablemessage", ftypes.STRING, nil, nil, nil, "The Spin Image Available message is sent once per second and indicates through what sequence number a spin is available.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.spin_request_message = ProtoField.new("Spin Request Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.spinrequestmessage", ftypes.STRING, nil, nil, nil, "The Spin Request message is used by a user's process to request transmission of a spin of the unit's order book. See Options Specific Symbol Processing for more complete details regarding Sequence specification as well as buffering requirements.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.spin_response_message = ProtoField.new("Spin Response Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.spinresponsemessage", ftypes.STRING, nil, nil, nil, "The Spin Response message is sent in response to a user's Spin Request message indicating whether a spin will be sent.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.symbol_mapping_message = ProtoField.new("Symbol Mapping Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.symbolmappingmessage", ftypes.STRING, nil, nil, nil, "A Symbol Mapping message is used to map the 6 character multicast feed symbol field to an OSI symbol and Underlying. These messages are not sequenced and are sent continuously through the day at variable rates as bandwidth allows.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.time_message = ProtoField.new("Time Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.timemessage", ftypes.STRING, nil, nil, nil, "A Time message is immediately generated and sent when there is a PITCH event for a given clock second. If there is no PITCH event for a given clock second, then no Time message is sent for that second. All subsequent time offset fields for the same unit will use the new Time value as the base until another Time message is received for the same unit. The Time field is the number of seconds relative to midnight Eastern Time.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.trade_break_message = ProtoField.new("Trade Break Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.tradebreakmessage", ftypes.STRING, nil, nil, nil, "The Trade Break message is sent whenever an execution on Cboe is broken. Trade breaks are rare, but can occur in the event of an erroneous execution.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.trade_expanded_message = ProtoField.new("Trade Expanded Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.tradeexpandedmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions of non-displayed orders on the Cboe book and routed executions to other trading centers. The Expanded variant accommodates larger symbol sizes possible through the ISRA plan.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.trade_long_message = ProtoField.new("Trade Long Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.tradelongmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions of non-displayed orders on the Cboe book and routed executions to other trading centers.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.trade_short_message = ProtoField.new("Trade Short Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.tradeshortmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions of non-displayed orders on the Cboe book and routed executions to other trading centers. The Short variant is used when the price can be represented by a Binary Short Price and the quantity by an unsigned 16-bit integer.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.trading_status_message = ProtoField.new("Trading Status Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "The Trading Status message is used to indicate the current trading status of an options contract. A Trading Status message will be sent whenever a security's trading status changes. The Trading Status field will be used to represent the status of the RTH (9:30 a.m. ET - 4:15 p.m. ET) and Curb sessions. The GTH Trading Status field will be used to represent the status of series that trade during the GTH session. The GTH session runs from 8:15 p.m. to 9:25 a.m. ET for GTH-eligible Products (C1 only).")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.transaction_begin_message = ProtoField.new("Transaction Begin Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.transactionbeginmessage", ftypes.STRING, nil, nil, nil, "The Transaction Begin message indicates any subsequent messages, up to the accompanying Transaction End message, are all part of the same transaction block.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.transaction_end_message = ProtoField.new("Transaction End Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.transactionendmessage", ftypes.STRING, nil, nil, nil, "The Transaction End message indicates that a transaction indicated by a previous Transaction Begin message has completed.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.unit_clear_message = ProtoField.new("Unit Clear Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.unitclearmessage", ftypes.STRING, nil, nil, nil, "The Unit Clear message instructs feed recipients to clear all orders for the Cboe book in the unit specified in the Sequenced Unit Header. This message will be sent at startup each day. It would also be distributed in certain recovery events such as a data center fail-over.")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.width_update_message = ProtoField.new("Width Update Message", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.widthupdatemessage", ftypes.STRING, nil, nil, nil, "The Width Update message is used to communicate opening quote width multiplier. This message will be sent in the event that the exchange decides to change the quote width multiplier on a per underlying basis.")

-- Cboe EdgxOptions MulticastDepthOfBook Spin 2.41.66 Generated Fields
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.message_index = ProtoField.new("Message Index", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.messageindex", ftypes.UINT16)
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.auction_end_time = ProtoField.new("Auction End Time", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.auctionendtime", ftypes.UINT64)
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.timestamp = ProtoField.new("Timestamp", "cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.experts.length_too_small = ProtoExpert.new("cboe.edgxoptions.multicastdepthofbook.spin.v2.41.66.lengthtoosmall", "Length too small to reach the end of its Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Cboe EdgxOptions MulticastDepthOfBook Spin 2.41.66 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe EdgxOptions MulticastDepthOfBook Spin 2.41.66 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Cboe EdgxOptions MulticastDepthOfBook Spin 2.41.66 Show Options
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.prefs.show_application_messages then
    show.application_messages = omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.prefs.show_headers then
    show.headers = omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.prefs.show_headers
  end
  if show.padding ~= omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.prefs.show_padding then
    show.padding = omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.prefs.show_padding
  end
  if show.structs ~= omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.prefs.show_structs then
    show.structs = omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.prefs.show_indexes then
    show.indexes = omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.prefs.show_indexes
  end
  if cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp_format ~= omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.prefs.timestamp_format then
    cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp_format = omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.prefs.timestamp_format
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
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.conversation = {}
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.conversation.data = function(packet)
  local key = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.conversation.key(packet)
  local data = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.conversation.flows[key]
  if data == nil then
    data = { time = { last = nil, frames = {} } }
    cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.conversation.current = nil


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


-----------------------------------------------------------------------
-- Cboe EdgxOptions MulticastDepthOfBook Spin 2.41.66 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction End Offset: Nanosecond offset from last timestamp.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_offset = {}

-- Size: Auction End Offset
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_offset.size = 4

-- Parse: Auction End Offset
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_offset.parse = TvbRange.le_uint

-- Display: Auction End Offset
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_offset.display = function(value)
  return "Auction End Offset: "..value
end

-- Dissect: Auction End Offset
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_offset.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_offset.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.auction_end_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Id: Day specific identifier assigned to this auction.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_id = {}

-- Size: Auction Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_id.size = 8

-- Parse: Auction Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_id.parse = TvbRange.le_uint64

-- Display: Auction Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_id.display = function(value)
  return "Auction Id: "..value
end

-- Dissect: Auction Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_id.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_id.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Only Price: Uncollared VMIM price computed on the queuing book only.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_only_price = {}

-- Size: Auction Only Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_only_price.size = 8

-- Parse: Auction Only Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_only_price.parse = TvbRange.le_uint64

-- Display: Auction Only Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_only_price.display = function(value)
  return "Auction Only Price: "..value
end

-- Translate: Auction Only Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_only_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Auction Only Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_only_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_only_price.size
  local range = buffer(offset, length)
  local raw = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_only_price.parse(range)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_only_price.translate(raw)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_only_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.auction_only_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: G = GTH Opening (C1 Only), O = RTH Opening (C1 Only), H = Halt Re-Opening, V =
-- Volatility Opening.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_type = {}

-- Size: Auction Type
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_type.size = 1

-- Parse: Auction Type
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_type.parse = TvbRange.string

-- Display: Auction Type
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_type.labels = {
  ["O"] = "Auction Type: Opening Auction C 1 Only (O)",
  ["C"] = "Auction Type: Closing Auction (C)",
  ["G"] = "Auction Type: Gth Opening C 1 Only (G)",
  ["H"] = "Auction Type: Halt Auction Or Halt Re Opening (H)",
  ["I"] = "Auction Type: Ipo Auction (I)",
  ["M"] = "Auction Type: Cboe Market Close (M)",
  ["V"] = "Auction Type: Volatility Auction Or Volatility Opening (V)",
  ["P"] = "Auction Type: Periodic Auction Byx Only (P)",
  ["B"] = "Auction Type: Bats Auction Mechanism Bam Edgx Only Or Aim C 1 Only (B)",
  ["S"] = "Auction Type: Solicitation Auction Mechanism C 1 Only (S)",
  ["T"] = "Auction Type: Step Up Mechanism Sum (T)",
  ["A"] = "Auction Type: Sum All Or None (A)",
}

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_type.display = function(value)
  return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_type.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_type.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Contracts: Cumulative Buy contracts at the Reference Price and above.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.buy_contracts = {}

-- Size: Buy Contracts
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.buy_contracts.size = 4

-- Parse: Buy Contracts
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.buy_contracts.parse = TvbRange.le_uint

-- Display: Buy Contracts
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.buy_contracts.display = function(value)
  return "Buy Contracts: "..value
end

-- Dissect: Buy Contracts
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.buy_contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.buy_contracts.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.buy_contracts.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.buy_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.buy_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Canceled Quantity Long: Number of contracts canceled.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.canceled_quantity_long = {}

-- Size: Canceled Quantity Long
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.canceled_quantity_long.size = 4

-- Parse: Canceled Quantity Long
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.canceled_quantity_long.parse = TvbRange.le_uint

-- Display: Canceled Quantity Long
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.canceled_quantity_long.display = function(value)
  return "Canceled Quantity Long: "..value
end

-- Dissect: Canceled Quantity Long
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.canceled_quantity_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.canceled_quantity_long.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.canceled_quantity_long.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.canceled_quantity_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.canceled_quantity_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Canceled Quantity Short: Number of contracts canceled.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.canceled_quantity_short = {}

-- Size: Canceled Quantity Short
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.canceled_quantity_short.size = 2

-- Parse: Canceled Quantity Short
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.canceled_quantity_short.parse = TvbRange.le_uint

-- Display: Canceled Quantity Short
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.canceled_quantity_short.display = function(value)
  return "Canceled Quantity Short: "..value
end

-- Dissect: Canceled Quantity Short
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.canceled_quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.canceled_quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.canceled_quantity_short.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.canceled_quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.canceled_quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Id: Optional user specified value attributed to this quote. Space filled otherwise.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.client_id = {}

-- Size: Client Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.client_id.size = 4

-- Display: Client Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.client_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Client Id: No Value"
  end

  return "Client Id: "..value
end

-- Dissect: Client Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.client_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.client_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.client_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Client Id: No Value"
  end

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.client_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Composite Market Bid Price: Bid Price of the prevailing Composite Market.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_bid_price = {}

-- Size: Composite Market Bid Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_bid_price.size = 8

-- Parse: Composite Market Bid Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_bid_price.parse = TvbRange.le_uint64

-- Display: Composite Market Bid Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_bid_price.display = function(value)
  return "Composite Market Bid Price: "..value
end

-- Translate: Composite Market Bid Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_bid_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Composite Market Bid Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_bid_price.size
  local range = buffer(offset, length)
  local raw = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_bid_price.parse(range)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_bid_price.translate(raw)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.composite_market_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Composite Market Offer Price: Offer Price of the prevailing Composite Market.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_offer_price = {}

-- Size: Composite Market Offer Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_offer_price.size = 8

-- Parse: Composite Market Offer Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_offer_price.parse = TvbRange.le_uint64

-- Display: Composite Market Offer Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_offer_price.display = function(value)
  return "Composite Market Offer Price: "..value
end

-- Translate: Composite Market Offer Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_offer_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Composite Market Offer Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_offer_price.size
  local range = buffer(offset, length)
  local raw = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_offer_price.parse(range)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_offer_price.translate(raw)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.composite_market_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contracts: Cumulative number of contracts executed during the auction or CMC matching.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.contracts = {}

-- Size: Contracts
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.contracts.size = 4

-- Parse: Contracts
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.contracts.parse = TvbRange.le_uint

-- Display: Contracts
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.contracts.display = function(value)
  return "Contracts: "..value
end

-- Dissect: Contracts
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.contracts.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.contracts.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Indicator: Customer Indicator. Space means N/A on C2 Options.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.customer_indicator = {}

-- Size: Customer Indicator
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.customer_indicator.size = 1

-- Display: Customer Indicator
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.customer_indicator.labels = {
  ["N"] = "Customer Indicator: Non Customer (N)",
  ["C"] = "Customer Indicator: Customer (C)",
}

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.customer_indicator.display = function(value)
  return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.customer_indicator.labels[value] or "Customer Indicator: Unknown("..value..")"
end

-- Dissect: Customer Indicator
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.customer_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.customer_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.customer_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Customer Indicator: No Value"
  end

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.customer_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Quantity: Number of contracts executed.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.executed_quantity = {}

-- Size: Executed Quantity
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.executed_quantity.size = 4

-- Parse: Executed Quantity
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.executed_quantity.parse = TvbRange.le_uint

-- Display: Executed Quantity
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.executed_quantity.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.executed_quantity.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Id: Cboe generated day-unique execution identifier of this execution. Execution Id is
-- also referenced in the Trade Break message.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id = {}

-- Size: Execution Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.size = 8

-- Parse: Execution Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.parse = TvbRange.le_uint64

-- Display: Execution Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expanded Symbol: Symbol right padded with spaces.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.expanded_symbol = {}

-- Size: Expanded Symbol
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.expanded_symbol.size = 8

-- Display: Expanded Symbol
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.expanded_symbol.display = function(value)
  return "Expanded Symbol: "..value
end

-- Dissect: Expanded Symbol
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.expanded_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.expanded_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.expanded_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.expanded_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Feed Symbol: Symbol right padded with spaces.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.feed_symbol = {}

-- Size: Feed Symbol
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.feed_symbol.size = 6

-- Display: Feed Symbol
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.feed_symbol.display = function(value)
  return "Feed Symbol: "..value
end

-- Dissect: Feed Symbol
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.feed_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.feed_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.feed_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.feed_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Filler: (space filled)

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.filler = {}

-- Size: Filler
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.filler.size = 2

-- Display: Filler
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.filler.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.filler.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.filler, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gth Trading Status: C1 Only. H = Halted, Q = Quote-Only, R = Opening Rotation, T = Trading.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.gth_trading_status = {}

-- Size: Gth Trading Status
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.gth_trading_status.size = 1

-- Parse: Gth Trading Status
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.gth_trading_status.parse = TvbRange.string

-- Display: Gth Trading Status
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.gth_trading_status.labels = {
  ["H"] = "Gth Trading Status: Halted (H)",
  ["Q"] = "Gth Trading Status: Quote Only (Q)",
  ["R"] = "Gth Trading Status: Opening Rotation (R)",
  ["T"] = "Gth Trading Status: Trading (T)",
}

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.gth_trading_status.display = function(value)
  return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.gth_trading_status.labels[value] or "Gth Trading Status: Unknown("..value..")"
end

-- Dissect: Gth Trading Status
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.gth_trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.gth_trading_status.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.gth_trading_status.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.gth_trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.gth_trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Price: Collared VMIM price computed on the combined queuing book and the continuous
-- book.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.indicative_price = {}

-- Size: Indicative Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.indicative_price.size = 8

-- Parse: Indicative Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.indicative_price.parse = TvbRange.le_uint64

-- Display: Indicative Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.indicative_price.display = function(value)
  return "Indicative Price: "..value
end

-- Translate: Indicative Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.indicative_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Indicative Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.indicative_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.indicative_price.size
  local range = buffer(offset, length)
  local raw = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.indicative_price.parse(range)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.indicative_price.translate(raw)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.indicative_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.indicative_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Count: Number of Symbol Mapping and Complex Instrument Definition messages (if
-- applicable) which will be contained in this spin.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_count = {}

-- Size: Instrument Count
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_count.size = 4

-- Parse: Instrument Count
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_count.parse = TvbRange.le_uint

-- Display: Instrument Count
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_count.display = function(value)
  return "Instrument Count: "..value
end

-- Dissect: Instrument Count
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_count.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_count.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.instrument_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Definition Response Status: Accepted or reason for reject. All non-A status codes
-- should be interpreted as a reject.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_status = {}

-- Size: Instrument Definition Response Status
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_status.size = 1

-- Parse: Instrument Definition Response Status
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_status.parse = TvbRange.string

-- Display: Instrument Definition Response Status
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_status.labels = {
  ["A"] = "Instrument Definition Response Status: Accepted (A)",
  ["O"] = "Instrument Definition Response Status: Out Of Range Sequence Must Be 0 (O)",
  ["S"] = "Instrument Definition Response Status: Spin Already In Progress Only One Spin Can Be Running At A Time (S)",
}

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_status.display = function(value)
  return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_status.labels[value] or "Instrument Definition Response Status: Unknown("..value..")"
end

-- Dissect: Instrument Definition Response Status
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_status.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_status.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.instrument_definition_response_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.length = {}

-- Size: Length
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.length.size = 2

-- Parse: Length
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.length.parse = TvbRange.le_uint

-- Display: Length
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.length.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.length.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Login Response Status: Accepted or reason for reject.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_status = {}

-- Size: Login Response Status
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_status.size = 1

-- Parse: Login Response Status
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_status.parse = TvbRange.string

-- Display: Login Response Status
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_status.labels = {
  ["A"] = "Login Response Status: Login Accepted (A)",
  ["N"] = "Login Response Status: Not Authorized Invalid Username Password (N)",
  ["B"] = "Login Response Status: Session In Use (B)",
  ["S"] = "Login Response Status: Invalid Session (S)",
}

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_status.display = function(value)
  return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_status.labels[value] or "Login Response Status: Unknown("..value..")"
end

-- Dissect: Login Response Status
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_status.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_status.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.login_response_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Strike Price: SOQ lower strike price.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.lower_strike_price = {}

-- Size: Lower Strike Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.lower_strike_price.size = 8

-- Parse: Lower Strike Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.lower_strike_price.parse = TvbRange.le_uint64

-- Display: Lower Strike Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.lower_strike_price.display = function(value)
  return "Lower Strike Price: "..value
end

-- Translate: Lower Strike Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.lower_strike_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Lower Strike Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.lower_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.lower_strike_price.size
  local range = buffer(offset, length)
  local raw = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.lower_strike_price.parse(range)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.lower_strike_price.translate(raw)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.lower_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.lower_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_count = {}

-- Size: Message Count
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_count.size = 1

-- Parse: Message Count
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_count.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_count.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_length = {}

-- Size: Message Length
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_length.size = 1

-- Parse: Message Length
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_length.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_length.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_type = {}

-- Size: Message Type
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_type.size = 1

-- Parse: Message Type
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_type.display = function(value)
  if value == 0x01 then
    return "Message Type: Login Message (0x01)"
  end
  if value == 0x02 then
    return "Message Type: Login Response Message (0x02)"
  end
  if value == 0x80 then
    return "Message Type: Spin Image Available Message (0x80)"
  end
  if value == 0x81 then
    return "Message Type: Spin Request Message (0x81)"
  end
  if value == 0x82 then
    return "Message Type: Spin Response Message (0x82)"
  end
  if value == 0x83 then
    return "Message Type: Spin Finished Message (0x83)"
  end
  if value == 0x84 then
    return "Message Type: Instrument Definition Request Message (0x84)"
  end
  if value == 0x85 then
    return "Message Type: Instrument Definition Response Message (0x85)"
  end
  if value == 0x86 then
    return "Message Type: Instrument Definition Finished Message (0x86)"
  end
  if value == 0x20 then
    return "Message Type: Time Message (0x20)"
  end
  if value == 0x97 then
    return "Message Type: Unit Clear Message (0x97)"
  end
  if value == 0xBC then
    return "Message Type: Transaction Begin Message (0xBC)"
  end
  if value == 0xBD then
    return "Message Type: Transaction End Message (0xBD)"
  end
  if value == 0x21 then
    return "Message Type: Add Order Long Message (0x21)"
  end
  if value == 0x22 then
    return "Message Type: Add Order Short Message (0x22)"
  end
  if value == 0x2F then
    return "Message Type: Add Order Expanded Message (0x2F)"
  end
  if value == 0x23 then
    return "Message Type: Order Executed Message (0x23)"
  end
  if value == 0x24 then
    return "Message Type: Order Executed At Price Size Message (0x24)"
  end
  if value == 0x25 then
    return "Message Type: Reduce Size Long Message (0x25)"
  end
  if value == 0x26 then
    return "Message Type: Reduce Size Short Message (0x26)"
  end
  if value == 0x27 then
    return "Message Type: Modify Order Long Message (0x27)"
  end
  if value == 0x28 then
    return "Message Type: Modify Order Short Message (0x28)"
  end
  if value == 0x29 then
    return "Message Type: Delete Order Message (0x29)"
  end
  if value == 0x2A then
    return "Message Type: Trade Long Message (0x2A)"
  end
  if value == 0x2B then
    return "Message Type: Trade Short Message (0x2B)"
  end
  if value == 0x30 then
    return "Message Type: Trade Expanded Message (0x30)"
  end
  if value == 0x2C then
    return "Message Type: Trade Break Message (0x2C)"
  end
  if value == 0x2D then
    return "Message Type: End Of Session Message (0x2D)"
  end
  if value == 0x2E then
    return "Message Type: Symbol Mapping Message (0x2E)"
  end
  if value == 0x31 then
    return "Message Type: Trading Status Message (0x31)"
  end
  if value == 0xD2 then
    return "Message Type: Width Update Message (0xD2)"
  end
  if value == 0xD1 then
    return "Message Type: Options Auction Update Message (0xD1)"
  end
  if value == 0x96 then
    return "Message Type: Auction Summary Message (0x96)"
  end
  if value == 0xAD then
    return "Message Type: Auction Notification Message (0xAD)"
  end
  if value == 0xAE then
    return "Message Type: Auction Cancel Message (0xAE)"
  end
  if value == 0xAF then
    return "Message Type: Auction Trade Message (0xAF)"
  end
  if value == 0x9D then
    return "Message Type: Soq Strike Range Update Message (0x9D)"
  end
  if value == 0x9E then
    return "Message Type: Constituent Symbol Mapping Message (0x9E)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_type.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_type.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Multiplier: Width multiplier.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.multiplier = {}

-- Size: Multiplier
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.multiplier.size = 4

-- Parse: Multiplier
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.multiplier.parse = TvbRange.le_uint

-- Display: Multiplier
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.multiplier.display = function(value)
  return "Multiplier: "..value
end

-- Translate: Multiplier
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.multiplier.translate = function(raw)
  return raw/10
end

-- Dissect: Multiplier
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.multiplier.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.multiplier.size
  local range = buffer(offset, length)
  local raw = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.multiplier.parse(range)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.multiplier.translate(raw)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Condition: Opening Condition.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.opening_condition = {}

-- Size: Opening Condition
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.opening_condition.size = 1

-- Parse: Opening Condition
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.opening_condition.parse = TvbRange.string

-- Display: Opening Condition
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.opening_condition.labels = {
  ["O"] = "Opening Condition: Would Open (O)",
  ["Q"] = "Opening Condition: Need Quote To Open (Q)",
  ["B"] = "Opening Condition: Need More Buyers C 1 Only (B)",
  ["S"] = "Opening Condition: Need More Sellers C 1 Only (S)",
  ["C"] = "Opening Condition: Crossed Composite Market (C)",
}

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.opening_condition.display = function(value)
  return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.opening_condition.labels[value] or "Opening Condition: Unknown("..value..")"
end

-- Dissect: Opening Condition
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.opening_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.opening_condition.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.opening_condition.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.opening_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.opening_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Count: Number of Add Order messages which will be contained in this spin.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_count = {}

-- Size: Order Count
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_count.size = 4

-- Parse: Order Count
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_count.parse = TvbRange.le_uint

-- Display: Order Count
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_count.display = function(value)
  return "Order Count: "..value
end

-- Dissect: Order Count
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_count.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_count.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.order_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Day-specific identifier assigned to this order.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id = {}

-- Size: Order Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.size = 8

-- Parse: Order Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Osi Symbol: OSI Symbol.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.osi_symbol = {}

-- Size: Osi Symbol
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.osi_symbol.size = 21

-- Display: Osi Symbol
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.osi_symbol.display = function(value)
  return "Osi Symbol: "..value
end

-- Dissect: Osi Symbol
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.osi_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.osi_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.osi_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.osi_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Optionally specified. If specified, the Executing Firm ID of firm attributed to
-- this quote. Space filled otherwise.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.participant_id = {}

-- Size: Participant Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.participant_id.size = 4

-- Display: Participant Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.participant_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Participant Id: No Value"
  end

  return "Participant Id: "..value
end

-- Dissect: Participant Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.participant_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Participant Id: No Value"
  end

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Password supplied by Cboe.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.password = {}

-- Size: Password
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.password.size = 10

-- Display: Password
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.password.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Long: The limit order price.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long = {}

-- Size: Price Long
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.size = 8

-- Parse: Price Long
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.parse = TvbRange.le_uint64

-- Display: Price Long
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.display = function(value)
  return "Price Long: "..value
end

-- Translate: Price Long
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price Long
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.size
  local range = buffer(offset, length)
  local raw = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.parse(range)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.translate(raw)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Short: The limit order price.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_short = {}

-- Size: Price Short
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_short.size = 2

-- Parse: Price Short
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_short.parse = TvbRange.le_uint

-- Display: Price Short
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_short.display = function(value)
  return "Price Short: "..value
end

-- Translate: Price Short
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Price Short
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_short.size
  local range = buffer(offset, length)
  local raw = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_short.parse(range)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_short.translate(raw)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Long: Number of contracts being added to the book (may be less than the number entered).

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_long = {}

-- Size: Quantity Long
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_long.size = 4

-- Parse: Quantity Long
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_long.parse = TvbRange.le_uint

-- Display: Quantity Long
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_long.display = function(value)
  return "Quantity Long: "..value
end

-- Dissect: Quantity Long
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_long.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_long.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.quantity_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Short: Number of contracts being added to the book (may be less than the number
-- entered).

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_short = {}

-- Size: Quantity Short
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_short.size = 2

-- Parse: Quantity Short
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_short.parse = TvbRange.le_uint

-- Display: Quantity Short
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_short.display = function(value)
  return "Quantity Short: "..value
end

-- Dissect: Quantity Short
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_short.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price: Collared VMIM price computed on the queuing book only.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reference_price = {}

-- Size: Reference Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reference_price.size = 8

-- Parse: Reference Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reference_price.parse = TvbRange.le_uint64

-- Display: Reference Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Translate: Reference Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reference_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Reference Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reference_price.size
  local range = buffer(offset, length)
  local raw = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reference_price.parse(range)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reference_price.translate(raw)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Remaining Quantity: Number of contracts remaining after the execution.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.remaining_quantity = {}

-- Size: Remaining Quantity
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.remaining_quantity.size = 4

-- Parse: Remaining Quantity
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.remaining_quantity.parse = TvbRange.le_uint

-- Display: Remaining Quantity
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.remaining_quantity.display = function(value)
  return "Remaining Quantity: "..value
end

-- Dissect: Remaining Quantity
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.remaining_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.remaining_quantity.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.remaining_quantity.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.remaining_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.remaining_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_1 = {}

-- Size: Reserved 1
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_1.size = 1

-- Parse: Reserved 1
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_1.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_1.parse(range):tohex(false, " ")
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 2: Reserved.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_2 = {}

-- Size: Reserved 2
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_2.size = 2

-- Parse: Reserved 2
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_2.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_2.parse(range):tohex(false, " ")
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 5: Reserved.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_5 = {}

-- Size: Reserved 5
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_5.size = 5

-- Parse: Reserved 5
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_5.parse = TvbRange.bytes

-- Display: Reserved 5
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_5.display = function(value)
  return "Reserved 5: "..value
end

-- Dissect: Reserved 5
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_5.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_5.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_5.parse(range):tohex(false, " ")
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_5.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.reserved_5, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 1: Reserved.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.second_reserved_1 = {}

-- Size: Second Reserved 1
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.second_reserved_1.size = 1

-- Parse: Second Reserved 1
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.second_reserved_1.parse = TvbRange.bytes

-- Display: Second Reserved 1
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.second_reserved_1.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.second_reserved_1.parse(range):tohex(false, " ")
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.second_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.second_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Contracts: Cumulative Sell contracts at the Reference Price and below.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sell_contracts = {}

-- Size: Sell Contracts
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sell_contracts.size = 4

-- Parse: Sell Contracts
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sell_contracts.parse = TvbRange.le_uint

-- Display: Sell Contracts
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sell_contracts.display = function(value)
  return "Sell Contracts: "..value
end

-- Dissect: Sell Contracts
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sell_contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sell_contracts.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sell_contracts.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sell_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.sell_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Spin is available which is current through this sequence number.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence = {}

-- Size: Sequence
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.size = 4

-- Parse: Sequence
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Sub Id: SessionSubId supplied by Cboe.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.session_sub_id = {}

-- Size: Session Sub Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.session_sub_id.size = 4

-- Display: Session Sub Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.session_sub_id.display = function(value)
  return "Session Sub Id: "..value
end

-- Dissect: Session Sub Id
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.session_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.session_sub_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.session_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.session_sub_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: B or S.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side = {}

-- Size: Side
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side.size = 1

-- Parse: Side
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side.parse = TvbRange.string

-- Display: Side
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
}

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side.display = function(value)
  return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side Indicator: B = Buy Order, S = Sell Order.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator = {}

-- Size: Side Indicator
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.size = 1

-- Parse: Side Indicator
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.parse = TvbRange.string

-- Display: Side Indicator
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.labels = {
  ["B"] = "Side Indicator: Buy Order (B)",
  ["S"] = "Side Indicator: Sell Order (S)",
}

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.display = function(value)
  return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.labels[value] or "Side Indicator: Unknown("..value..")"
end

-- Dissect: Side Indicator
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.side_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Soq Identifier: Dissemination symbol of the final SOQ right padded with spaces.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.soq_identifier = {}

-- Size: Soq Identifier
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.soq_identifier.size = 20

-- Display: Soq Identifier
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.soq_identifier.display = function(value)
  return "Soq Identifier: "..value
end

-- Dissect: Soq Identifier
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.soq_identifier.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.soq_identifier.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.soq_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.soq_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spin Response Status: Accepted or reason for reject. All non-A status codes should be interpreted
-- as a reject.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_status = {}

-- Size: Spin Response Status
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_status.size = 1

-- Parse: Spin Response Status
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_status.parse = TvbRange.string

-- Display: Spin Response Status
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_status.labels = {
  ["A"] = "Spin Response Status: Accepted (A)",
  ["O"] = "Spin Response Status: Out Of Range Sequence Requested Is Greater Than Sequence Available By The Next Spin (O)",
  ["S"] = "Spin Response Status: Spin Already In Progress Only One Spin Can Be Running At A Time (S)",
}

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_status.display = function(value)
  return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_status.labels[value] or "Spin Response Status: Unknown("..value..")"
end

-- Dissect: Spin Response Status
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_status.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_status.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.spin_response_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock Symbol: Stock Symbol right padded with spaces.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.stock_symbol = {}

-- Size: Stock Symbol
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.stock_symbol.size = 8

-- Display: Stock Symbol
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.stock_symbol.display = function(value)
  return "Stock Symbol: "..value
end

-- Dissect: Stock Symbol
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.stock_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.stock_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.stock_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.stock_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Symbol right padded with spaces.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol = {}

-- Size: Symbol
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol.size = 6

-- Display: Symbol
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Condition: N = Normal, C = Closing Only.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_condition = {}

-- Size: Symbol Condition
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_condition.size = 1

-- Parse: Symbol Condition
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_condition.parse = TvbRange.string

-- Display: Symbol Condition
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_condition.labels = {
  ["N"] = "Symbol Condition: Normal (N)",
  ["C"] = "Symbol Condition: Closing Only (C)",
}

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_condition.display = function(value)
  return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_condition.labels[value] or "Symbol Condition: Unknown("..value..")"
end

-- Dissect: Symbol Condition
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_condition.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_condition.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.symbol_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time: Number of whole seconds elapsed since the start of the current Eastern Time calendar day,
-- derived by converting the current Eastern wall clock time (HH:MM:SS) to seconds.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time = {}

-- Size: Time
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time.size = 4

-- Parse: Time
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time.parse = TvbRange.le_uint

-- Store: Time
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time.current = nil

-- Generated: Time
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time.generated = function(value, range, packet, parent)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time.display(value)
  local time = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.time, range, value, display)
  tree.set_generated(time)
end

-- Display: Time
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time.display = function(value)
  return "Time: "..value
end

-- Dissect: Time
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Offset: Nanosecond offset from last unit timestamp.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset = {}

-- Size: Time Offset
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size = 4

-- Parse: Time Offset
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.parse = TvbRange.le_uint

-- Display: Time Offset
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.display = function(value)
  return "Time Offset: "..value
end

-- Dissect: Time Offset
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.time_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Condition: Trade Condition. See Options Trade Condition Codes.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_condition = {}

-- Size: Trade Condition
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_condition.size = 1

-- Parse: Trade Condition
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_condition.parse = TvbRange.string

-- Display: Trade Condition
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_condition.labels = {
  ["a"] = "Trade Condition: Single Leg Auction Non Iso Cboe Auction Types Include Aim Sam (a)",
  ["b"] = "Trade Condition: Single Leg Auction Iso Cboe Auction Types Are Aim Iso Sam Iso (b)",
  ["c"] = "Trade Condition: Single Leg Cross Non Iso Cboe Auction Types Include Cust To Cust Aim Qcc (c)",
  ["d"] = "Trade Condition: Single Leg Cross Iso Cboe Order Type Is Cust To Cust Aim Iso (d)",
  ["e"] = "Trade Condition: Single Leg Floor Trade (e)",
  ["f"] = "Trade Condition: Complex To Complex Electronic Trade (f)",
  ["g"] = "Trade Condition: Complex Auction Trade (g)",
  ["h"] = "Trade Condition: Complex Cross (h)",
  ["j"] = "Trade Condition: Complex Electronic Trade Against Single Legs (j)",
  ["k"] = "Trade Condition: Complex With Stock Options Auction Trade (k)",
  ["m"] = "Trade Condition: Complex Floor Trade Against Single Legs (m)",
  ["n"] = "Trade Condition: Complex With Stock Electronic Trade (n)",
  ["o"] = "Trade Condition: Complex With Stock Cross (o)",
  ["p"] = "Trade Condition: Complex With Stock Floor Trade (p)",
  ["t"] = "Trade Condition: Complex Floor Trade Of Proprietary Products Marked As Combo Order (t)",
  ["u"] = "Trade Condition: Multilateral Compression Trade Of Proprietary Products (u)",
  ["v"] = "Trade Condition: Extended Hours Trade (v)",
  ["I"] = "Trade Condition: Electronic Trade (I)",
  ["K"] = "Trade Condition: Cabinet Order (K)",
  ["O"] = "Trade Condition: Opening Trade (O)",
  ["S"] = "Trade Condition: Iso (S)",
}

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_condition.display = function(value)
  return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_condition.labels[value] or "Trade Condition: Unknown("..value..")"
end

-- Dissect: Trade Condition
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_condition.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_condition.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.trade_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: H = Halted, L = Curb Trading (C1 Only), Q = Quote-Only, R = Opening Rotation, T =
-- RTH Trading.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status = {}

-- Size: Trading Status
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status.size = 1

-- Parse: Trading Status
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status.parse = TvbRange.string

-- Display: Trading Status
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status.labels = {
  ["H"] = "Trading Status: Halted (H)",
  ["L"] = "Trading Status: Curb Trading C 1 Only (L)",
  ["Q"] = "Trading Status: Quote Only (Q)",
  ["R"] = "Trading Status: Opening Rotation (R)",
  ["T"] = "Trading Status: Rth Trading (T)",
}

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status.display = function(value)
  return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying: Symbol of underlying equity right padded with spaces.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.underlying = {}

-- Size: Underlying
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.underlying.size = 8

-- Display: Underlying
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.underlying.display = function(value)
  return "Underlying: "..value
end

-- Dissect: Underlying
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.underlying.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.underlying.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.underlying.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.underlying, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.unit = {}

-- Size: Unit
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.unit.size = 1

-- Parse: Unit
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.unit.parse = TvbRange.uint

-- Display: Unit
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.unit.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.unit.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper Strike Price: SOQ upper strike price.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.upper_strike_price = {}

-- Size: Upper Strike Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.upper_strike_price.size = 8

-- Parse: Upper Strike Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.upper_strike_price.parse = TvbRange.le_uint64

-- Display: Upper Strike Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.upper_strike_price.display = function(value)
  return "Upper Strike Price: "..value
end

-- Translate: Upper Strike Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.upper_strike_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Upper Strike Price
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.upper_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.upper_strike_price.size
  local range = buffer(offset, length)
  local raw = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.upper_strike_price.parse(range)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.upper_strike_price.translate(raw)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.upper_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.upper_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Username supplied by Cboe.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.username = {}

-- Size: Username
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.username.size = 4

-- Display: Username
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.username.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Width Type: R = Regular, V = Volatility.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_type = {}

-- Size: Width Type
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_type.size = 1

-- Parse: Width Type
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_type.parse = TvbRange.string

-- Display: Width Type
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_type.labels = {
  ["R"] = "Width Type: Regular (R)",
  ["V"] = "Width Type: Volatility (V)",
}

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_type.display = function(value)
  return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_type.labels[value] or "Width Type: Unknown("..value..")"
end

-- Dissect: Width Type
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_type.size
  local range = buffer(offset, length)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_type.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.width_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction End Time

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_time = {}

-- Translate: Auction End Time
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_time.translate = function(auction_end_offset, stored_time)
  return UInt64.new(stored_time) * 1000000000 + auction_end_offset
end

-- Display: Auction End Time
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_time.display = function(auction_end_offset, stored_time, packet)
  -- Raw display mode
  if cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp_format == 0 then
    return "Auction End Time: "..(stored_time * 1000000000 + auction_end_offset)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_time + math.floor(auction_end_offset / 1000000000)
  local fraction = auction_end_offset % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Auction End Time: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Auction End Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Auction End Time
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_time.composite = function(buffer, offset, stored_time, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_offset.size
  local range = buffer(offset, length)
  local auction_end_offset = range:le_uint()
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_time.translate(auction_end_offset, stored_time)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_time.display(auction_end_offset, stored_time, packet)
  parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.auction_end_time, range, value, display)

  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time.generated(stored_time, range, packet, parent)

  display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_offset.display(auction_end_offset)
  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.auction_end_offset, range, auction_end_offset, display)

  return offset + length, value
end

-- Dissect: Auction End Time
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_time.dissect = function(buffer, offset, packet, parent)
  if cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp_format ~= 0 then
    local stored_time = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time.current

    if stored_time ~= nil then
      return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_time.composite(buffer, offset, stored_time, packet, parent)
    end
  end

  return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_offset.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Timestamp

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp = {}

-- Translate: Timestamp
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.translate = function(time_offset, stored_time)
  return UInt64.new(stored_time) * 1000000000 + time_offset
end

-- Display: Timestamp
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.display = function(time_offset, stored_time, packet)
  -- Raw display mode
  if cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp_format == 0 then
    return "Timestamp: "..(stored_time * 1000000000 + time_offset)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_time + math.floor(time_offset / 1000000000)
  local fraction = time_offset % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.composite = function(buffer, offset, stored_time, packet, parent)
  local length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size
  local range = buffer(offset, length)
  local time_offset = range:le_uint()
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.translate(time_offset, stored_time)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.display(time_offset, stored_time, packet)
  parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.timestamp, range, value, display)

  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time.generated(stored_time, range, packet, parent)

  display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.display(time_offset)
  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.time_offset, range, time_offset, display)

  return offset + length, value
end

-- Dissect: Timestamp
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect = function(buffer, offset, packet, parent)
  if cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp_format ~= 0 then
    local stored_time = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time.current

    if stored_time ~= nil then
      return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.composite(buffer, offset, stored_time, packet, parent)
    end
  end

  return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Cboe EdgxOptions MulticastDepthOfBook Spin 2.41.66
-----------------------------------------------------------------------

-- ***********************************************************************
-- Constituent Symbol Mapping Message: C1 Only. The Constituent Symbol Mapping message is used to
-- communicate which options series are Constituent Series in a Volatility Settlement Special
-- Opening Quote (SOQ).

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.constituent_symbol_mapping_message = {}

-- Size: Constituent Symbol Mapping Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.constituent_symbol_mapping_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.feed_symbol.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.osi_symbol.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_condition.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.underlying.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.soq_identifier.size

-- Display: Constituent Symbol Mapping Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.constituent_symbol_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Constituent Symbol Mapping Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.constituent_symbol_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Feed Symbol: Printable ASCII
  index, feed_symbol = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.feed_symbol.dissect(buffer, index, packet, parent)

  -- Osi Symbol: Printable ASCII
  index, osi_symbol = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.osi_symbol.dissect(buffer, index, packet, parent)

  -- Symbol Condition: Alphanumeric
  index, symbol_condition = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_condition.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.underlying.dissect(buffer, index, packet, parent)

  -- Soq Identifier: Printable ASCII
  index, soq_identifier = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.soq_identifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Constituent Symbol Mapping Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.constituent_symbol_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.constituent_symbol_mapping_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.constituent_symbol_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.constituent_symbol_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.constituent_symbol_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Soq Strike Range Update Message: C1 Only. The SOQ Strike Range Update message disseminates the
-- minimum and maximum strike prices of the strike price range used to calculate the Special Opening
-- Quote (SOQ) on a Volatility Settlement date.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.soq_strike_range_update_message = {}

-- Size: Soq Strike Range Update Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.soq_strike_range_update_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.soq_identifier.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.lower_strike_price.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.upper_strike_price.size

-- Display: Soq Strike Range Update Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.soq_strike_range_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Soq Strike Range Update Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.soq_strike_range_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Soq Identifier: Printable ASCII
  index, soq_identifier = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.soq_identifier.dissect(buffer, index, packet, parent)

  -- Lower Strike Price: Binary Long Price
  index, lower_strike_price = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.lower_strike_price.dissect(buffer, index, packet, parent)

  -- Upper Strike Price: Binary Long Price
  index, upper_strike_price = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.upper_strike_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Soq Strike Range Update Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.soq_strike_range_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.soq_strike_range_update_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.soq_strike_range_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.soq_strike_range_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.soq_strike_range_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Trade Message: C1 and EDGX Options Only. Auction Trade messages are used to disseminate
-- executions resulting from an options auction.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_trade_message = {}

-- Size: Auction Trade Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_trade_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.contracts.size

-- Display: Auction Trade Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Trade Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_id.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.dissect(buffer, index, packet, parent)

  -- Contracts: Binary
  index, contracts = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.contracts.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Trade Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.auction_trade_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Cancel Message: C1 and EDGX Options Only. Auction Cancel messages are used to disseminate
-- the cancelation of an earlier Auction Notification message.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_cancel_message = {}

-- Size: Auction Cancel Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_cancel_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_id.size

-- Display: Auction Cancel Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Cancel Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Cancel Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.auction_cancel_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Notification Message: C1 and EDGX Options Only. Auction Notification messages are used to
-- disseminate order details of an auction. Auctions will be available for a defined period of time
-- known as the exposure period.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_notification_message = {}

-- Size: Auction Notification Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_notification_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_type.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.contracts.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.customer_indicator.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.participant_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.client_id.size

-- Display: Auction Notification Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Notification Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_id.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_type.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.dissect(buffer, index, packet, parent)

  -- Contracts: Binary
  index, contracts = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.contracts.dissect(buffer, index, packet, parent)

  -- Customer Indicator: Alphanumeric
  index, customer_indicator = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.customer_indicator.dissect(buffer, index, packet, parent)

  -- Participant Id: Alphanumeric
  index, participant_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.participant_id.dissect(buffer, index, packet, parent)

  -- Auction End Offset: Binary
  index, auction_end_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_end_time.dissect(buffer, index, packet, parent)

  -- Client Id: Alphanumeric
  index, client_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.client_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Notification Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.auction_notification_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Summary Message: Auction Summary messages are used to disseminate the results of an
-- auction, including Opening and Re-Opening on the Cboe Options Exchange.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_summary_message = {}

-- Size: Auction Summary Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_summary_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.stock_symbol.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_type.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.contracts.size

-- Display: Auction Summary Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Summary Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Stock Symbol: Printable ASCII
  index, stock_symbol = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.stock_symbol.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_type.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.dissect(buffer, index, packet, parent)

  -- Contracts: Binary
  index, contracts = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.contracts.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Summary Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.auction_summary_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Options Auction Update Message: Options Auction Update messages are used to disseminate price and
-- size information and Composite Market bid and offer prices during Opening and Re-Opening (halt)
-- auctions on the Cboe Options Exchange.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.options_auction_update_message = {}

-- Size: Options Auction Update Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.options_auction_update_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.expanded_symbol.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_type.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reference_price.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.buy_contracts.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sell_contracts.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.indicative_price.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_only_price.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.opening_condition.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_bid_price.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_offer_price.size

-- Display: Options Auction Update Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.options_auction_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Auction Update Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.options_auction_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Expanded Symbol: Printable ASCII
  index, expanded_symbol = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.expanded_symbol.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_type.dissect(buffer, index, packet, parent)

  -- Reference Price: Binary Long Price
  index, reference_price = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reference_price.dissect(buffer, index, packet, parent)

  -- Buy Contracts: Binary
  index, buy_contracts = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.buy_contracts.dissect(buffer, index, packet, parent)

  -- Sell Contracts: Binary
  index, sell_contracts = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sell_contracts.dissect(buffer, index, packet, parent)

  -- Indicative Price: Binary Long Price
  index, indicative_price = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.indicative_price.dissect(buffer, index, packet, parent)

  -- Auction Only Price: Binary Long Price
  index, auction_only_price = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_only_price.dissect(buffer, index, packet, parent)

  -- Opening Condition: Alphanumeric
  index, opening_condition = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.opening_condition.dissect(buffer, index, packet, parent)

  -- Composite Market Bid Price: Binary Long Price
  index, composite_market_bid_price = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_bid_price.dissect(buffer, index, packet, parent)

  -- Composite Market Offer Price: Binary Long Price
  index, composite_market_offer_price = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.composite_market_offer_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Auction Update Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.options_auction_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.options_auction_update_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.options_auction_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.options_auction_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.options_auction_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Width Update Message: The Width Update message is used to communicate opening quote width
-- multiplier. This message will be sent in the event that the exchange decides to change the quote
-- width multiplier on a per underlying basis.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_update_message = {}

-- Size: Width Update Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_update_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.underlying.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_type.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.multiplier.size

-- Display: Width Update Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Width Update Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.underlying.dissect(buffer, index, packet, parent)

  -- Width Type: Alphanumeric
  index, width_type = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_type.dissect(buffer, index, packet, parent)

  -- Multiplier: Multiplier
  index, multiplier = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.multiplier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Width Update Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.width_update_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Message: The Trading Status message is used to indicate the current trading status
-- of an options contract. A Trading Status message will be sent whenever a security's trading
-- status changes. The Trading Status field will be used to represent the status of the RTH (9:30
-- a.m. ET - 4:15 p.m. ET) and Curb sessions. The GTH Trading Status field will be used to represent
-- the status of series that trade during the GTH session. The GTH session runs from 8:15 p.m. to
-- 9:25 a.m. ET for GTH-eligible Products (C1 only).

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status_message = {}

-- Size: Trading Status Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_2.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_1.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.gth_trading_status.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.second_reserved_1.size

-- Display: Trading Status Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol.dissect(buffer, index, packet, parent)

  -- Reserved 2: Reserved
  if show.padding then
    index, reserved_2 = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_2.size
  end

  -- Trading Status: Alpha
  index, trading_status = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status.dissect(buffer, index, packet, parent)

  -- Reserved 1: Reserved
  if show.padding then
    index, reserved_1 = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_1.size
  end

  -- Gth Trading Status: Alpha
  index, gth_trading_status = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.gth_trading_status.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: Reserved
  if show.padding then
    index, second_reserved_1 = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.second_reserved_1.size
  end

  return index
end

-- Dissect: Trading Status Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.trading_status_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Mapping Message: A Symbol Mapping message is used to map the 6 character multicast feed
-- symbol field to an OSI symbol and Underlying. These messages are not sequenced and are sent
-- continuously through the day at variable rates as bandwidth allows.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_mapping_message = {}

-- Size: Symbol Mapping Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_mapping_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.feed_symbol.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.osi_symbol.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_condition.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.underlying.size

-- Display: Symbol Mapping Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Mapping Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Feed Symbol: Printable ASCII
  index, feed_symbol = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.feed_symbol.dissect(buffer, index, packet, parent)

  -- Osi Symbol: Printable ASCII
  index, osi_symbol = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.osi_symbol.dissect(buffer, index, packet, parent)

  -- Symbol Condition: Alphanumeric
  index, symbol_condition = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_condition.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.underlying.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Mapping Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.symbol_mapping_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Session Message: The End of Session message is sent for each unit when the unit shuts down
-- for the trading day. This message is used as the signal that processing for the day is complete.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.end_of_session_message = {}

-- Size: End Of Session Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.end_of_session_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size

-- Display: End Of Session Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.end_of_session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Session Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.end_of_session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Session Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.end_of_session_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.end_of_session_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.end_of_session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.end_of_session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.end_of_session_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Break Message: The Trade Break message is sent whenever an execution on Cboe is broken.
-- Trade breaks are rare, but can occur in the event of an erroneous execution.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_break_message = {}

-- Size: Trade Break Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_break_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.size

-- Display: Trade Break Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_break_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Break Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_break_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Break Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_break_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.trade_break_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_break_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_break_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_break_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Expanded Message: The Trade message provides information about executions of non-displayed
-- orders on the Cboe book and routed executions to other trading centers. The Expanded variant
-- accommodates larger symbol sizes possible through the ISRA plan.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_expanded_message = {}

-- Size: Trade Expanded Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_expanded_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_long.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.expanded_symbol.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_condition.size

-- Display: Trade Expanded Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_expanded_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Expanded Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_expanded_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Long: Binary
  index, quantity_long = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_long.dissect(buffer, index, packet, parent)

  -- Expanded Symbol: Printable ASCII
  index, expanded_symbol = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.expanded_symbol.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Expanded Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_expanded_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.trade_expanded_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_expanded_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_expanded_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_expanded_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Short Message: The Trade message provides information about executions of non-displayed
-- orders on the Cboe book and routed executions to other trading centers. The Short variant is used
-- when the price can be represented by a Binary Short Price and the quantity by an unsigned 16-bit
-- integer.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_short_message = {}

-- Size: Trade Short Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_short_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_short.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_short.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_condition.size

-- Display: Trade Short Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Short Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_short.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_short.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Short Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.trade_short_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Long Message: The Trade message provides information about executions of non-displayed
-- orders on the Cboe book and routed executions to other trading centers.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_long_message = {}

-- Size: Trade Long Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_long_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_long.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_condition.size

-- Display: Trade Long Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Long Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Long: Binary
  index, quantity_long = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_long.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Long Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.trade_long_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Delete Order Message: The Delete Order message is sent whenever a booked order is cancelled or
-- leaves the order book.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.delete_order_message = {}

-- Size: Delete Order Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.delete_order_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.size

-- Display: Delete Order Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.delete_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.delete_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Order Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.delete_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.delete_order_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.delete_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.delete_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.delete_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Flags: Modify Flags bit field used in Modify Order Long and Modify Order Short messages.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_flags = {}

-- Size: Modify Flags
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_flags.size = 1

-- Parse: Modify Flags
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_flags.parse = TvbRange.le_uint

-- Display: Modify Flags
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Display flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Display"
  end
  -- Is Maintain Priority flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Maintain Priority"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Modify Flags
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_flags.bits = function(range, value, packet, parent)

  -- Display: 1 Bit Enum with 2 values
  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.display, range, value)

  -- Maintain Priority: 1 Bit Enum with 2 values
  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.maintain_priority, range, value)

  -- Reserved 6: 6 Bit
  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.reserved_6, range, value)
end

-- Dissect: Modify Flags
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_flags.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_flags.size
  local range = buffer(offset, size)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_flags.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.modify_flags, range, display)

  if show.structs then
    cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Modify Order Short Message: The Modify Order message is sent whenever an open order is visibly
-- modified. The Order Id refers to the Order Id of the original Add Order message. The Short
-- variant is used when the price can be represented by a Binary Short Price and the quantity by an
-- unsigned 16-bit integer.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_order_short_message = {}

-- Size: Modify Order Short Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_order_short_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_short.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_short.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_flags.size

-- Display: Modify Order Short Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Short Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_short.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_short.dissect(buffer, index, packet, parent)

  -- Modify Flags: Struct of 3 fields
  index, modify_flags = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Short Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.modify_order_short_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Order Long Message: The Modify Order message is sent whenever an open order is visibly
-- modified. The Order Id refers to the Order Id of the original Add Order message.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_order_long_message = {}

-- Size: Modify Order Long Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_order_long_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_long.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_flags.size

-- Display: Modify Order Long Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_order_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Long Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_order_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.dissect(buffer, index, packet, parent)

  -- Quantity Long: Binary
  index, quantity_long = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_long.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.dissect(buffer, index, packet, parent)

  -- Modify Flags: Struct of 3 fields
  index, modify_flags = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Long Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_order_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.modify_order_long_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_order_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_order_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_order_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reduce Size Short Message: Reduce Size messages are sent when a visible order on the Cboe book is
-- partially reduced. The Short variant is used when the canceled quantity can be represented by an
-- unsigned 16-bit integer.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reduce_size_short_message = {}

-- Size: Reduce Size Short Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reduce_size_short_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.canceled_quantity_short.size

-- Display: Reduce Size Short Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reduce_size_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reduce Size Short Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reduce_size_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.dissect(buffer, index, packet, parent)

  -- Canceled Quantity Short: Binary
  index, canceled_quantity_short = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.canceled_quantity_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reduce Size Short Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reduce_size_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.reduce_size_short_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reduce_size_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reduce_size_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reduce_size_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reduce Size Long Message: Reduce Size messages are sent when a visible order on the Cboe book is
-- partially reduced.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reduce_size_long_message = {}

-- Size: Reduce Size Long Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reduce_size_long_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.canceled_quantity_long.size

-- Display: Reduce Size Long Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reduce_size_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reduce Size Long Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reduce_size_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.dissect(buffer, index, packet, parent)

  -- Canceled Quantity Long: Binary
  index, canceled_quantity_long = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.canceled_quantity_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reduce Size Long Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reduce_size_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.reduce_size_long_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reduce_size_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reduce_size_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reduce_size_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed At Price Size Message: Order Executed at Price/Size messages are sent when a
-- visible order on the Cboe book is executed in whole or in part at a different price than the
-- limit price on the original Add Order message or the limit order price in the latest Modify Order
-- message referencing the Order Id.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_executed_at_price_size_message = {}

-- Size: Order Executed At Price Size Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_executed_at_price_size_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.executed_quantity.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.remaining_quantity.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_condition.size

-- Display: Order Executed At Price Size Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_executed_at_price_size_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed At Price Size Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_executed_at_price_size_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Binary
  index, executed_quantity = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.executed_quantity.dissect(buffer, index, packet, parent)

  -- Remaining Quantity: Binary
  index, remaining_quantity = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.remaining_quantity.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed At Price Size Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_executed_at_price_size_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.order_executed_at_price_size_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_executed_at_price_size_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_executed_at_price_size_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_executed_at_price_size_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: Order Executed messages are sent when a visible order on the Cboe book is
-- executed in whole or in part. The execution will always be at the displayed price of the resting
-- order.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_executed_message = {}

-- Size: Order Executed Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_executed_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.executed_quantity.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_condition.size

-- Display: Order Executed Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Binary
  index, executed_quantity = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.executed_quantity.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.order_executed_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Flags: Add Flags bit field used in Add Order Long, Add Order Short, and Add Order Expanded
-- messages.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_flags = {}

-- Size: Add Flags
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_flags.size = 1

-- Parse: Add Flags
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_flags.parse = TvbRange.le_uint

-- Display: Add Flags
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Aon flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Aon"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Add Flags
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_flags.bits = function(range, value, packet, parent)

  -- Reserved 3: 3 Bit
  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.reserved_3, range, value)

  -- Aon: 1 Bit Enum with 2 values
  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.aon, range, value)

  -- Reserved 4: 4 Bit
  tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.reserved_4, range, value)
end

-- Dissect: Add Flags
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_flags.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_flags.size
  local range = buffer(offset, size)
  local value = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_flags.parse(range)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.add_flags, range, display)

  if show.structs then
    cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Add Order Expanded Message: An Add Order message represents a newly accepted visible order on the
-- Cboe book. The Expanded variant accommodates larger symbol sizes possible through the ISRA plan
-- and includes additional attribution fields.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_expanded_message = {}

-- Size: Add Order Expanded Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_expanded_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_long.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.expanded_symbol.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_flags.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.participant_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.customer_indicator.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.client_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_5.size

-- Display: Add Order Expanded Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_expanded_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Expanded Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_expanded_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Long: Binary
  index, quantity_long = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_long.dissect(buffer, index, packet, parent)

  -- Expanded Symbol: Printable ASCII
  index, expanded_symbol = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.expanded_symbol.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.dissect(buffer, index, packet, parent)

  -- Add Flags: Struct of 3 fields
  index, add_flags = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_flags.dissect(buffer, index, packet, parent)

  -- Participant Id: Alphanumeric
  index, participant_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.participant_id.dissect(buffer, index, packet, parent)

  -- Customer Indicator: Alphanumeric
  index, customer_indicator = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.customer_indicator.dissect(buffer, index, packet, parent)

  -- Client Id: Alphanumeric
  index, client_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.client_id.dissect(buffer, index, packet, parent)

  -- Reserved 5: Reserved
  if show.padding then
    index, reserved_5 = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_5.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reserved_5.size
  end

  return index
end

-- Dissect: Add Order Expanded Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_expanded_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.add_order_expanded_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_expanded_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_expanded_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_expanded_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Short Message: An Add Order message represents a newly accepted visible order on the
-- Cboe book. The Short variant is used when the price can be represented by a Binary Short Price
-- and the quantity by an unsigned 16-bit integer.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_short_message = {}

-- Size: Add Order Short Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_short_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_short.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_short.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_flags.size

-- Display: Add Order Short Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Short Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_short.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_short.dissect(buffer, index, packet, parent)

  -- Add Flags: Struct of 3 fields
  index, add_flags = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Short Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.add_order_short_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Long Message: An Add Order message represents a newly accepted visible order on the
-- Cboe book. It includes a day-specific Order Id assigned by Cboe to the order.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_long_message = {}

-- Size: Add Order Long Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_long_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_long.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_flags.size

-- Display: Add Order Long Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Long Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Long: Binary
  index, quantity_long = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.quantity_long.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.price_long.dissect(buffer, index, packet, parent)

  -- Add Flags: Struct of 3 fields
  index, add_flags = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Long Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.add_order_long_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Transaction End Message: The Transaction End message indicates that a transaction indicated by a
-- previous Transaction Begin message has completed.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.transaction_end_message = {}

-- Size: Transaction End Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.transaction_end_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size

-- Display: Transaction End Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.transaction_end_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Transaction End Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.transaction_end_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Transaction End Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.transaction_end_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.transaction_end_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.transaction_end_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.transaction_end_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.transaction_end_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Transaction Begin Message: The Transaction Begin message indicates any subsequent messages, up to
-- the accompanying Transaction End message, are all part of the same transaction block.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.transaction_begin_message = {}

-- Size: Transaction Begin Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.transaction_begin_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size

-- Display: Transaction Begin Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.transaction_begin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Transaction Begin Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.transaction_begin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Transaction Begin Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.transaction_begin_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.transaction_begin_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.transaction_begin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.transaction_begin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.transaction_begin_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unit Clear Message: The Unit Clear message instructs feed recipients to clear all orders for the
-- Cboe book in the unit specified in the Sequenced Unit Header. This message will be sent at
-- startup each day. It would also be distributed in certain recovery events such as a data center
-- fail-over.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.unit_clear_message = {}

-- Size: Unit Clear Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.unit_clear_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_offset.size

-- Display: Unit Clear Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.unit_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Clear Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.unit_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Clear Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.unit_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.unit_clear_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.unit_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.unit_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.unit_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Message: A Time message is immediately generated and sent when there is a PITCH event for a
-- given clock second. If there is no PITCH event for a given clock second, then no Time message is
-- sent for that second. All subsequent time offset fields for the same unit will use the new Time
-- value as the base until another Time message is received for the same unit. The Time field is the
-- number of seconds relative to midnight Eastern Time.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_message = {}

-- Size: Time Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time.size

-- Display: Time Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary
  index, time = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time.dissect(buffer, index, packet, parent)

  -- Store Time Value
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time.current = time

  if not packet.visited then
    cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.conversation.current.time.last = time
  end

  return index
end

-- Dissect: Time Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.time_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Definition Finished Message: The Instrument Definition Finished message is sent to
-- indicate that all Symbol Mapping and Complex Instrument Definition messages for this unit have
-- been sent. An Instrument Definition Finished message is only sent if an Instrument Definition
-- Request message was not rejected.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_finished_message = {}

-- Display: Instrument Definition Finished Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_finished_message.display = function(packet, parent, length)
  return "Instrument Definition Finished Message"
end


-- Dissect: Instrument Definition Finished Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_finished_message.dissect = function(buffer, offset, packet, parent)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_finished_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Instrument Definition Response Message: The Instrument Definition Response message is sent in
-- response to a user's Instrument Definition Request message indicating whether a spin will be
-- sent.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_message = {}

-- Size: Instrument Definition Response Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_count.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_status.size

-- Display: Instrument Definition Response Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Definition Response Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.dissect(buffer, index, packet, parent)

  -- Instrument Count: Binary
  index, instrument_count = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_count.dissect(buffer, index, packet, parent)

  -- Instrument Definition Response Status: Alphanumeric
  index, instrument_definition_response_status = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Definition Response Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.instrument_definition_response_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Definition Request Message: The Instrument Definition Request message is used by a
-- user's process to request transmission of this unit's Symbol Mappings and Complex Instrument
-- Definitions. Refer to Options Specific Symbol Processing for more complete details regarding
-- Sequence specification as well as buffering requirements.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_request_message = {}

-- Size: Instrument Definition Request Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_request_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.size

-- Display: Instrument Definition Request Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Definition Request Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Definition Request Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.instrument_definition_request_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Finished Message: The Spin Finished message is sent to indicate that all messages for the
-- spin requested have been sent. A Spin Finished message is only sent if a Spin Request message was
-- not rejected. Upon receipt of a Spin Finished message, any buffered multicast messages should be
-- applied to the member's copy of the book to make it current.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_finished_message = {}

-- Size: Spin Finished Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_finished_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.size

-- Display: Spin Finished Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_finished_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Finished Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_finished_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Finished Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_finished_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.spin_finished_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_finished_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_finished_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_finished_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Response Message: The Spin Response message is sent in response to a user's Spin Request
-- message indicating whether a spin will be sent.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_message = {}

-- Size: Spin Response Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_count.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_status.size

-- Display: Spin Response Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Response Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.dissect(buffer, index, packet, parent)

  -- Order Count: Binary
  index, order_count = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_count.dissect(buffer, index, packet, parent)

  -- Spin Response Status: Alphanumeric
  index, spin_response_status = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Response Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.spin_response_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Request Message: The Spin Request message is used by a user's process to request
-- transmission of a spin of the unit's order book. See Options Specific Symbol Processing for more
-- complete details regarding Sequence specification as well as buffering requirements.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_request_message = {}

-- Size: Spin Request Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_request_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.size

-- Display: Spin Request Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Request Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Request Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.spin_request_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Image Available Message: The Spin Image Available message is sent once per second and
-- indicates through what sequence number a spin is available.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_image_available_message = {}

-- Size: Spin Image Available Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_image_available_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.size

-- Display: Spin Image Available Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_image_available_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Image Available Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_image_available_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Image Available Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_image_available_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.spin_image_available_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_image_available_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_image_available_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_image_available_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Response Message: The Login Response message is sent by the Spin Server to a user's process
-- in response to a Login message. The status field is used to reflect an accepted login or the
-- reason the session was not accepted. If login fails, the connection will be dropped after the
-- Login Response message is sent.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_message = {}

-- Size: Login Response Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_status.size

-- Display: Login Response Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Response Status: Alphanumeric
  index, login_response_status = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.login_response_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Message: The Login message is the first message sent to the Spin Server by a user's process
-- after the connection to the Spin Server is established. Failure to login before sending any other
-- message type will result in the connection being dropped by the Spin Server. The format of the
-- Login message for the Spin Server is identical to that of the GRP.

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_message = {}

-- Size: Login Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_message.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.session_sub_id.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.username.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.filler.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.password.size

-- Display: Login Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Sub Id: Alphanumeric
  index, session_sub_id = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.session_sub_id.dissect(buffer, index, packet, parent)

  -- Username: Alphanumeric
  index, username = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.username.dissect(buffer, index, packet, parent)

  -- Filler: Alphanumeric
  index, filler = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.filler.dissect(buffer, index, packet, parent)

  -- Password: Alphanumeric
  index, password = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.password.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.login_message, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.payload = {}

-- Dissect: Payload
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Login Message
  if message_type == 0x01 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Login Response Message
  if message_type == 0x02 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.login_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Image Available Message
  if message_type == 0x80 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_image_available_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Request Message
  if message_type == 0x81 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Response Message
  if message_type == 0x82 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Finished Message
  if message_type == 0x83 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.spin_finished_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Definition Request Message
  if message_type == 0x84 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Definition Response Message
  if message_type == 0x85 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Definition Finished Message
  if message_type == 0x86 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.instrument_definition_finished_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Time Message
  if message_type == 0x20 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Unit Clear Message
  if message_type == 0x97 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.unit_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Transaction Begin Message
  if message_type == 0xBC then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.transaction_begin_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Transaction End Message
  if message_type == 0xBD then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.transaction_end_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Long Message
  if message_type == 0x21 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Short Message
  if message_type == 0x22 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Expanded Message
  if message_type == 0x2F then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.add_order_expanded_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Executed Message
  if message_type == 0x23 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_executed_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Executed At Price Size Message
  if message_type == 0x24 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.order_executed_at_price_size_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reduce Size Long Message
  if message_type == 0x25 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reduce_size_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reduce Size Short Message
  if message_type == 0x26 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.reduce_size_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Order Long Message
  if message_type == 0x27 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_order_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Order Short Message
  if message_type == 0x28 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.modify_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Delete Order Message
  if message_type == 0x29 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.delete_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Long Message
  if message_type == 0x2A then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Short Message
  if message_type == 0x2B then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Expanded Message
  if message_type == 0x30 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_expanded_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Break Message
  if message_type == 0x2C then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trade_break_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect End Of Session Message
  if message_type == 0x2D then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.end_of_session_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Symbol Mapping Message
  if message_type == 0x2E then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.symbol_mapping_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trading Status Message
  if message_type == 0x31 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.trading_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Width Update Message
  if message_type == 0xD2 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.width_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Options Auction Update Message
  if message_type == 0xD1 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.options_auction_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Summary Message
  if message_type == 0x96 then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_summary_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Notification Message
  if message_type == 0xAD then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_notification_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Cancel Message
  if message_type == 0xAE then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_cancel_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Trade Message
  if message_type == 0xAF then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.auction_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Soq Strike Range Update Message
  if message_type == 0x9D then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.soq_strike_range_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Constituent Symbol Mapping Message
  if message_type == 0x9E then
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.constituent_symbol_mapping_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_header = {}

-- Size: Message Header
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_header.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_length.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_type.size

-- Display: Message Header
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 38 values
  index, message_type = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.message_header, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message = {}

-- Read runtime size of: Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 38 branches
  index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.message, buffer(offset, 0))
    local current = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.heartbeat = {}

-- Display: Heartbeat
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.messages = {}

-- Dispatch: Messages
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.messages.dispatch = {
  [0] = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.heartbeat.dissect,
}

-- Dissect: Messages
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.packet_header = {}

-- Size: Packet Header
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.packet_header.size =
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.length.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_count.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.unit.size + 
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.size

-- Display: Packet Header
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.unit.dissect(buffer, index, packet, parent)

  -- Sequence: Binary
  index, sequence = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.fields.packet_header, buffer(offset, 0))
    local index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Tcp Packet

cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.packet = {}

-- Verify required size of Tcp packet
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.packet_header.size
end

-- Dissect Packet
cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.conversation.data(packet)
  if not packet.visited then
    data.time.frames[packet.number] = data.time.last
  end
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time.current = data.time.frames[packet.number]
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.init()
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.time.current = nil
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.conversation.current = nil
  cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.conversation.flows = {}
end

-- Dissector for Cboe EdgxOptions MulticastDepthOfBook Spin 2.41.66
function omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.name

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.packet_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index, 2):le_uint()
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 8 then
      parent:add_proto_expert_info(omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.experts.length_too_small, "Packet of "..size.." bytes ends inside its Packet Header")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66, buffer(index, size), omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.description, "("..size.." Bytes)")
    cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe EdgxOptions MulticastDepthOfBook Spin 2.41.66 (Tcp)
local function omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66
  omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe EdgxOptions MulticastDepthOfBook Spin 2.41.66
omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66:register_heuristic("tcp", omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66_tcp_heuristic)

-- Register Cboe EdgxOptions MulticastDepthOfBook Spin 2.41.66 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_cboe_edgxoptions_multicastdepthofbook_spin_v2_41_66)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 2.41.66
--   Date: Wednesday, April 1, 2026
--   Specification: US_EQUITIES_OPTIONS_MULTICAST_PITCH_SPECIFICATION.pdf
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
