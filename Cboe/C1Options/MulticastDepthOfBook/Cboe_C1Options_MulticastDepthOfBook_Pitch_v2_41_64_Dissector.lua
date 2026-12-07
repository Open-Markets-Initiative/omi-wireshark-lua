-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe C1Options MulticastDepthOfBook Pitch 2.41.64 Protocol
local omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64 = Proto("Omi.Cboe.C1Options.MulticastDepthOfBook.Pitch.v2.41.64", "Cboe C1Options MulticastDepthOfBook Pitch 2.41.64")

-- Protocol table
local cboe_c1options_multicastdepthofbook_pitch_v2_41_64 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe C1Options MulticastDepthOfBook Pitch 2.41.64 Fields
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.add_flags = ProtoField.new("Add Flags", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.addflags", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.aon = ProtoField.new("Aon", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.aon", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Options Only. 0 = Order is a firm quote, 1 = Order is AON (All or None)")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.auction_end_offset = ProtoField.new("Auction End Offset", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.auctionendoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last timestamp")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.auction_id = ProtoField.new("Auction Id", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.auctionid", ftypes.UINT64, nil, nil, nil, "Day specific identifier assigned to this auction.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.auction_only_price = ProtoField.new("Auction Only Price", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.auctiononlyprice", ftypes.DOUBLE, nil, nil, nil, "Uncollared VMIM price computed on the queuing book only.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.auction_type = ProtoField.new("Auction Type", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.auctiontype", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.buy_contracts = ProtoField.new("Buy Contracts", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.buycontracts", ftypes.UINT32, nil, nil, nil, "Cumulative Buy contracts at the Reference Price and above.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.canceled_quantity_long = ProtoField.new("Canceled Quantity Long", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.canceledquantitylong", ftypes.UINT32, nil, nil, nil, "Number of shares/contracts canceled")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.canceled_quantity_short = ProtoField.new("Canceled Quantity Short", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.canceledquantityshort", ftypes.UINT16, nil, nil, nil, "Number of shares/contracts canceled")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.client_id = ProtoField.new("Client Id", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.clientid", ftypes.STRING, nil, nil, nil, "Optional user specified value attributed to this quote. Space filled otherwise.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.composite_market_bid_price = ProtoField.new("Composite Market Bid Price", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.compositemarketbidprice", ftypes.DOUBLE, nil, nil, nil, "Bid Price of the prevailing Composite Market")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.composite_market_offer_price = ProtoField.new("Composite Market Offer Price", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.compositemarketofferprice", ftypes.DOUBLE, nil, nil, nil, "Offer Price of the prevailing Composite Market.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.contracts = ProtoField.new("Contracts", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.contracts", ftypes.UINT32, nil, nil, nil, "Number of contracts available in the auction.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.customer_indicator = ProtoField.new("Customer Indicator", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.customerindicator", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.display = ProtoField.new("Display", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.display", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Order is displayed in the Cboe SIP quote")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.epoch_time_utc = ProtoField.new("Epoch Time", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.epochtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "C1 Options Only. Number of whole seconds since the Epoch (midnight January 1, 1970 UTC).")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.epoch_time = ProtoField.new("Epoch Time", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.epochtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "C1 Options Only. Number of whole seconds since the Epoch (midnight January 1, 1970 UTC).")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.executed_quantity = ProtoField.new("Executed Quantity", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.executedquantity", ftypes.UINT32, nil, nil, nil, "Number of shares/contracts executed")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.execution_id = ProtoField.new("Execution Id", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.executionid", ftypes.UINT64, nil, nil, nil, "Cboe generated day-unique execution identifier of this execution. Execution Id is also referenced in the Trade Break message")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.expanded_symbol = ProtoField.new("Expanded Symbol", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.expandedsymbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.feed_symbol = ProtoField.new("Feed Symbol", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.feedsymbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.gth_trading_status = ProtoField.new("Gth Trading Status", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.gthtradingstatus", ftypes.STRING, nil, nil, nil, "C1 Only. GTH Trading Status")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.indicative_price = ProtoField.new("Indicative Price", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.indicativeprice", ftypes.DOUBLE, nil, nil, nil, "Collared VMIM price computed on the combined queuing book and the continuous book.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.length = ProtoField.new("Length", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.lower_strike_price = ProtoField.new("Lower Strike Price", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.lowerstrikeprice", ftypes.DOUBLE, nil, nil, nil, "SOQ lower strike price")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.message_count = ProtoField.new("Message Count", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.message_length = ProtoField.new("Message Length", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.message_type = ProtoField.new("Message Type", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.midnight_reference_utc = ProtoField.new("Midnight Reference", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.midnightreference.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Midnight Eastern Time reference time for subsequent Time messages, expressed as number of whole seconds since the Epoch (Midnight January 1, 1970 UTC).")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.midnight_reference = ProtoField.new("Midnight Reference", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.midnightreference", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Midnight Eastern Time reference time for subsequent Time messages, expressed as number of whole seconds since the Epoch (Midnight January 1, 1970 UTC).")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.modify_flags = ProtoField.new("Modify Flags", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.modifyflags", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.multiplier = ProtoField.new("Multiplier", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.multiplier", ftypes.DOUBLE, nil, nil, nil, "Width multiplier")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.opening_condition = ProtoField.new("Opening Condition", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.openingcondition", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.order_id = ProtoField.new("Order Id", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.orderid", ftypes.UINT64, nil, nil, nil, "Day-specific identifier assigned to this order")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.osi_symbol = ProtoField.new("Osi Symbol", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.osisymbol", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.participant_id = ProtoField.new("Participant Id", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.participantid", ftypes.STRING, nil, nil, nil, "Optionally specified. If specified the Executing Firm ID of firm attributed to this quote. Space filled otherwise.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.price_long = ProtoField.new("Price Long", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.pricelong", ftypes.DOUBLE, nil, nil, nil, "The limit order price")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.price_short = ProtoField.new("Price Short", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.priceshort", ftypes.DOUBLE, nil, nil, nil, "The limit order price")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.priority = ProtoField.new("Priority", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.priority", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Maintain Priority")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.quantity_long = ProtoField.new("Quantity Long", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.quantitylong", ftypes.UINT32, nil, nil, nil, "Number of shares/contracts being added to the book (may be less than the number entered)")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.quantity_short = ProtoField.new("Quantity Short", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.quantityshort", ftypes.UINT16, nil, nil, nil, "Number of shares/contracts being added to the book (may be less than the number entered)")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.reference_price = ProtoField.new("Reference Price", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.referenceprice", ftypes.DOUBLE, nil, nil, nil, "Collared VMIM price computed on the queuing book only.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.remaining_quantity = ProtoField.new("Remaining Quantity", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.remainingquantity", ftypes.UINT32, nil, nil, nil, "Number of shares/contracts remaining after the execution")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.reserved_1 = ProtoField.new("Reserved 1", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.reserved_2 = ProtoField.new("Reserved 2", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.reserved_3 = ProtoField.new("Reserved 3", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.reserved3", ftypes.UINT8, nil, base.DEC, 0x07, "Reserved Bits 0-2")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.reserved_4 = ProtoField.new("Reserved 4", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.reserved4", ftypes.UINT8, nil, base.DEC, 0xF0, "Reserved Bits 4-7")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.reserved_5 = ProtoField.new("Reserved 5", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.reserved5", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.reserved_flags = ProtoField.new("Reserved Flags", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.reservedflags", ftypes.UINT8, nil, base.DEC, 0xFC, "Reserved 2-7 Bits")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.secondreserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.sell_contracts = ProtoField.new("Sell Contracts", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.sellcontracts", ftypes.UINT32, nil, nil, nil, "Cumulative Sell contracts at the Reference Price and below.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.sequence = ProtoField.new("Sequence", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.sequence", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.shares_contracts = ProtoField.new("Shares Contracts", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.sharescontracts", ftypes.UINT32, nil, nil, nil, "Cumulative number of shares/contracts executed during the auction or CMC matching")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.side = ProtoField.new("Side", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.side", ftypes.STRING, nil, nil, nil, "B or S")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.side_indicator = ProtoField.new("Side Indicator", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.sideindicator", ftypes.STRING, nil, nil, nil, "Order Side")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.soq_identifier = ProtoField.new("Soq Identifier", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.soqidentifier", ftypes.STRING, nil, nil, nil, "Dissemination symbol of the final SOQ right padded with spaces.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.stock_symbol = ProtoField.new("Stock Symbol", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.stocksymbol", ftypes.STRING, nil, nil, nil, "Stock Symbol right padded with spaces")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.symbol = ProtoField.new("Symbol", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.symbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.symbol_condition = ProtoField.new("Symbol Condition", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.symbolcondition", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.time = ProtoField.new("Time", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.time", ftypes.UINT32, nil, nil, nil, "Number of whole seconds from midnight Eastern Time")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.time_offset = ProtoField.new("Time Offset", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.timeoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last unit timestamp.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.trade_condition = ProtoField.new("Trade Condition", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.tradecondition", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.trade_date = ProtoField.new("Trade Date", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.tradedate", ftypes.UINT32, nil, nil, nil, "Current Trade Date")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.trading_status = ProtoField.new("Trading Status", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.tradingstatus", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.underlying = ProtoField.new("Underlying", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.underlying", ftypes.STRING, nil, nil, nil, "Underlying right padded with spaces.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.unit = ProtoField.new("Unit", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.upper_strike_price = ProtoField.new("Upper Strike Price", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.upperstrikeprice", ftypes.DOUBLE, nil, nil, nil, "SOQ upper strike price")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.width_type = ProtoField.new("Width Type", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.widthtype", ftypes.STRING)

-- Cboe C1Options MulticastDepthOfBook Pitch 2.41.64 Framing
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.message = ProtoField.new("Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.message", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.message_header = ProtoField.new("Message Header", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.messageheader", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.packet = ProtoField.new("Packet", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.packet", ftypes.STRING, nil, nil, nil, "Pitch Udp Packet")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.packet_header = ProtoField.new("Packet Header", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.packetheader", ftypes.STRING)

-- Cboe C1Options MulticastDepthOfBook 2.41.64 Application Messages
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_add_order_expanded_message = ProtoField.new("Ox Add Order Expanded Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxaddorderexpandedmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe book. Expanded version accommodates larger symbol sizes possible through the ISRA plan.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_add_order_long_message = ProtoField.new("Ox Add Order Long Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxaddorderlongmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe book")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_add_order_short_message = ProtoField.new("Ox Add Order Short Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxaddordershortmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe book")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_auction_cancel_message = ProtoField.new("Ox Auction Cancel Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxauctioncancelmessage", ftypes.STRING, nil, nil, nil, "Auction Cancel messages are used to disseminate the cancelation of an earlier Auction Notification message.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_auction_notification_message = ProtoField.new("Ox Auction Notification Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxauctionnotificationmessage", ftypes.STRING, nil, nil, nil, "Auction Notification messages are used to disseminate order details of an auction. Auctions will be available for a defined period of time known as the exposure period.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_auction_summary_message = ProtoField.new("Ox Auction Summary Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxauctionsummarymessage", ftypes.STRING, nil, nil, nil, "Auction Summary messages are used to disseminate the results of an auction, including Opening and Re-Opening on the Cboe Options Exchange")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_auction_trade_message = ProtoField.new("Ox Auction Trade Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxauctiontrademessage", ftypes.STRING, nil, nil, nil, "Auction Trade messages are used to disseminate executions resulting from an options auction.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_constituent_symbol_mapping_message = ProtoField.new("Ox Constituent Symbol Mapping Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxconstituentsymbolmappingmessage", ftypes.STRING, nil, nil, nil, "The Constituent Symbol Mapping message is only available on the C1 Exchange. This message is used to communicate which options series are Constituent Series in a Volatility Settlement Special Opening Quote (SOQ).")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_delete_order_message = ProtoField.new("Ox Delete Order Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxdeleteordermessage", ftypes.STRING, nil, nil, nil, "The Delete Order message is sent whenever a booked order is cancelled or leaves the order book")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_end_of_session = ProtoField.new("Ox End Of Session", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxendofsession", ftypes.STRING, nil, nil, nil, "The End of Session message is sent for each unit when the unit shuts down")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_modify_order_long_message = ProtoField.new("Ox Modify Order Long Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxmodifyorderlongmessage", ftypes.STRING, nil, nil, nil, "The Modify Order message is sent whenever an open order is visibly modified. The Order Id refers to the Order Id of the original Add Order message.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_modify_order_short_message = ProtoField.new("Ox Modify Order Short Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxmodifyordershortmessage", ftypes.STRING, nil, nil, nil, "The Modify Order message is sent whenever an open order is visibly modified. The Order Id refers to the Order Id of the original Add Order message.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_options_auction_update_message = ProtoField.new("Ox Options Auction Update Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxoptionsauctionupdatemessage", ftypes.STRING, nil, nil, nil, "Options Auction Update messages are used to disseminate price and size information and Composite Market bid and offer prices during Opening and Re-Opening (halt) auctions on the Cboe Options Exchange.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_order_executed_at_price_size_message = ProtoField.new("Ox Order Executed At Price Size Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxorderexecutedatpricesizemessage", ftypes.STRING, nil, nil, nil, "Order Executed at Price/Size messages are sent when a visible order on the Cboe book is executed in whole or in part at a different price than the limit price on the original Add Order message or the limit order price in the latest Modify Order message referencing the Order Id")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_order_executed_message = ProtoField.new("Ox Order Executed Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxorderexecutedmessage", ftypes.STRING, nil, nil, nil, "Order Executed messages are sent when a visible order on the Cboe book is executed in whole or in part")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_reduce_size_long_message = ProtoField.new("Ox Reduce Size Long Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxreducesizelongmessage", ftypes.STRING, nil, nil, nil, "Reduce Size messages are sent when a visible order on the Cboe book is partially reduced")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_reduce_size_short_message = ProtoField.new("Ox Reduce Size Short Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxreducesizeshortmessage", ftypes.STRING, nil, nil, nil, "Reduce Size messages are sent when a visible order on the Cboe book is partially reduced")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_soq_strike_range_update_message = ProtoField.new("Ox Soq Strike Range Update Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxsoqstrikerangeupdatemessage", ftypes.STRING, nil, nil, nil, "The SOQ Strike Range Update message is only available on the C1 Exchange. This message disseminates the minimum and maximum strike prices of the strike price range used to calculate the Special Opening Quote (SOQ) on a Volatility Settlement date.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_symbol_mapping_message = ProtoField.new("Ox Symbol Mapping Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxsymbolmappingmessage", ftypes.STRING, nil, nil, nil, "A Symbol Mapping message is used to map the 6 character multicast feed symbol field to an OSI symbol and Underlying. These messages are not sequenced and are sent continuously through the day at variable rates as bandwidth allows.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_time_message = ProtoField.new("Ox Time Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxtimemessage", ftypes.STRING, nil, nil, nil, "A Time message is immediately generated and sent when there is a PITCH event for a given clock second")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_time_reference_message = ProtoField.new("Ox Time Reference Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxtimereferencemessage", ftypes.STRING, nil, nil, nil, "The Time Reference message is used to provide a midnight reference point for recipients of the feed. It is sent whenever the system starts up and when the system crosses a midnight boundary.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_trade_break_message = ProtoField.new("Ox Trade Break Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxtradebreakmessage", ftypes.STRING, nil, nil, nil, "The Trade Break message is sent whenever an execution on Cboe is broken")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_trade_expanded_message = ProtoField.new("Ox Trade Expanded Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxtradeexpandedmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions of non-displayed orders on the Cboe book and routed executions to other trading centers. Expanded version accommodates larger symbol sizes possible through the ISRA plan.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_trade_long_message = ProtoField.new("Ox Trade Long Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxtradelongmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions of non-displayed orders on the Cboe book and routed executions to other trading centers")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_trade_short_message = ProtoField.new("Ox Trade Short Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxtradeshortmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions of non-displayed orders on the Cboe book and routed executions to other trading centers")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_trading_status_message = ProtoField.new("Ox Trading Status Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxtradingstatusmessage", ftypes.STRING, nil, nil, nil, "The Trading Status message is used to indicate the current trading status of a security")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_transaction_begin_message = ProtoField.new("Ox Transaction Begin Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxtransactionbeginmessage", ftypes.STRING, nil, nil, nil, "The Transaction Begin message indicates any subsequent messages, up to the accompanying Transaction End message, are all part of the same transaction block.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_transaction_end_message = ProtoField.new("Ox Transaction End Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxtransactionendmessage", ftypes.STRING, nil, nil, nil, "The Transaction End message indicates that a transaction indicated by a previous Transaction Begin message has completed.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_unit_clear_message = ProtoField.new("Ox Unit Clear Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxunitclearmessage", ftypes.STRING, nil, nil, nil, "The Unit Clear message instructs feed recipients to clear all orders for the Cboe book in the unit specified in the Sequenced Unit Header")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_width_update_message = ProtoField.new("Ox Width Update Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.oxwidthupdatemessage", ftypes.STRING, nil, nil, nil, "The Width Update message is used to communicate opening quote width multiplier. This message will be sent in the event that the exchange decides to change the quote width multiplier on a per underlying basis.")

-- Cboe C1Options MulticastDepthOfBook Pitch 2.41.64 Generated Fields
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.message_index = ProtoField.new("Message Index", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.messageindex", ftypes.UINT16)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.messagesequencenumber", ftypes.UINT64)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.auction_end_time = ProtoField.new("Auction End Time", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.auctionendtime", ftypes.UINT64)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.timestamp = ProtoField.new("Timestamp", "cboe.c1options.multicastdepthofbook.pitch.v2.41.64.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Cboe C1Options MulticastDepthOfBook Pitch 2.41.64 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 },
  { 4, "DateTime America/New York", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp_format = 3

-- Offset of the source's zone from utc in seconds, as the reader states it
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.zone_offset = 0


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe C1Options MulticastDepthOfBook Pitch 2.41.64 Element Dissection Options
show.structs = true
show.headers = true
show.application_messages = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Cboe C1Options MulticastDepthOfBook Pitch 2.41.64 Show Options
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.zone_offset = Pref.string("America/New York Utc Offset", "", "Offset of America/New York from Utc, as +HH:MM. This protocol names that zone and not its offset: stated here, a time kept on its clock reads as an instant, and an instant reads on its clock")

-- Handle changed preferences
function omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.show_application_messages then
    show.application_messages = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.show_headers then
    show.headers = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.show_headers
  end
  if show.padding ~= omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.show_padding then
    show.padding = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.show_padding
  end
  if show.structs ~= omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.show_structs then
    show.structs = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.show_indexes then
    show.indexes = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.show_indexes
  end
  if show.sequences ~= omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.show_sequences then
    show.sequences = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.show_sequences
  end
  if cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp_format ~= omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.timestamp_format then
    cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp_format = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.timestamp_format
  end
  local sign, hours, minutes = string.match(omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.prefs.zone_offset, "^%s*([+-]?)(%d%d?):?(%d?%d?)%s*$")

  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.zone_offset = 0

  if hours then
    cboe_c1options_multicastdepthofbook_pitch_v2_41_64.zone_offset = tonumber(hours) * 3600 + (tonumber(minutes) or 0) * 60
  end

  if sign == "-" then
    cboe_c1options_multicastdepthofbook_pitch_v2_41_64.zone_offset = -cboe_c1options_multicastdepthofbook_pitch_v2_41_64.zone_offset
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
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.conversation = {}
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.conversation.data = function(packet)
  local key = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.conversation.key(packet)
  local data = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.conversation.flows[key]
  if data == nil then
    data = { midnight_reference = { last = nil, frames = {} }, time = { last = nil, frames = {} } }
    cboe_c1options_multicastdepthofbook_pitch_v2_41_64.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.conversation.current = nil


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
-- Cboe C1Options MulticastDepthOfBook Pitch 2.41.64 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction End Offset: Nanosecond offset from last timestamp

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_offset = {}

-- Size: Auction End Offset
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_offset.size = 4

-- Parse: Auction End Offset
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_offset.parse = TvbRange.le_uint

-- Display: Auction End Offset
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_offset.display = function(value)
  return "Auction End Offset: "..value
end

-- Dissect: Auction End Offset
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_offset.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_offset.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.auction_end_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Id: Day specific identifier assigned to this auction.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_id = {}

-- Size: Auction Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_id.size = 8

-- Parse: Auction Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_id.parse = TvbRange.le_uint64

-- Display: Auction Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_id.display = function(value)
  return "Auction Id: "..value
end

-- Dissect: Auction Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_id.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Only Price: Uncollared VMIM price computed on the queuing book only.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_only_price = {}

-- Size: Auction Only Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_only_price.size = 8

-- Parse: Auction Only Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_only_price.parse = TvbRange.le_uint64

-- Display: Auction Only Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_only_price.display = function(value)
  return "Auction Only Price: "..value
end

-- Translate: Auction Only Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_only_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Auction Only Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_only_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_only_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_only_price.parse(range)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_only_price.translate(raw)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_only_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.auction_only_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_type = {}

-- Size: Auction Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_type.size = 1

-- Parse: Auction Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_type.parse = TvbRange.string

-- Display: Auction Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_type.labels = {
  ["G"] = "Auction Type: Gth Opening (G)",
  ["O"] = "Auction Type: Rth Opening (O)",
  ["H"] = "Auction Type: Halt Re Opening (H)",
  ["V"] = "Auction Type: Volatility Opening (V)",
}

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_type.display = function(value)
  return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_type.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Contracts: Cumulative Buy contracts at the Reference Price and above.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.buy_contracts = {}

-- Size: Buy Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.buy_contracts.size = 4

-- Parse: Buy Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.buy_contracts.parse = TvbRange.le_uint

-- Display: Buy Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.buy_contracts.display = function(value)
  return "Buy Contracts: "..value
end

-- Dissect: Buy Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.buy_contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.buy_contracts.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.buy_contracts.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.buy_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.buy_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Canceled Quantity Long: Number of shares/contracts canceled

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.canceled_quantity_long = {}

-- Size: Canceled Quantity Long
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.canceled_quantity_long.size = 4

-- Parse: Canceled Quantity Long
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.canceled_quantity_long.parse = TvbRange.le_uint

-- Display: Canceled Quantity Long
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.canceled_quantity_long.display = function(value)
  return "Canceled Quantity Long: "..value
end

-- Dissect: Canceled Quantity Long
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.canceled_quantity_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.canceled_quantity_long.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.canceled_quantity_long.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.canceled_quantity_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.canceled_quantity_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Canceled Quantity Short: Number of shares/contracts canceled

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.canceled_quantity_short = {}

-- Size: Canceled Quantity Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.canceled_quantity_short.size = 2

-- Parse: Canceled Quantity Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.canceled_quantity_short.parse = TvbRange.le_uint

-- Display: Canceled Quantity Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.canceled_quantity_short.display = function(value)
  return "Canceled Quantity Short: "..value
end

-- Dissect: Canceled Quantity Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.canceled_quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.canceled_quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.canceled_quantity_short.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.canceled_quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.canceled_quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Id: Optional user specified value attributed to this quote. Space filled otherwise.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.client_id = {}

-- Size: Client Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.client_id.size = 4

-- Display: Client Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.client_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Client Id: No Value"
  end

  return "Client Id: "..value
end

-- Dissect: Client Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.client_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.client_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.client_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Client Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.client_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Composite Market Bid Price: Bid Price of the prevailing Composite Market

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_bid_price = {}

-- Size: Composite Market Bid Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_bid_price.size = 8

-- Parse: Composite Market Bid Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_bid_price.parse = TvbRange.le_uint64

-- Display: Composite Market Bid Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_bid_price.display = function(value)
  return "Composite Market Bid Price: "..value
end

-- Translate: Composite Market Bid Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_bid_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Composite Market Bid Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_bid_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_bid_price.parse(range)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_bid_price.translate(raw)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.composite_market_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Composite Market Offer Price: Offer Price of the prevailing Composite Market.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_offer_price = {}

-- Size: Composite Market Offer Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_offer_price.size = 8

-- Parse: Composite Market Offer Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_offer_price.parse = TvbRange.le_uint64

-- Display: Composite Market Offer Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_offer_price.display = function(value)
  return "Composite Market Offer Price: "..value
end

-- Translate: Composite Market Offer Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_offer_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Composite Market Offer Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_offer_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_offer_price.parse(range)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_offer_price.translate(raw)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.composite_market_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contracts: Number of contracts available in the auction.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.contracts = {}

-- Size: Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.contracts.size = 4

-- Parse: Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.contracts.parse = TvbRange.le_uint

-- Display: Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.contracts.display = function(value)
  return "Contracts: "..value
end

-- Dissect: Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.contracts.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.contracts.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Indicator

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.customer_indicator = {}

-- Size: Customer Indicator
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.customer_indicator.size = 1

-- Display: Customer Indicator
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.customer_indicator.labels = {
  ["N"] = "Customer Indicator: Non Customer (N)",
  ["C"] = "Customer Indicator: Customer (C)",
}

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.customer_indicator.display = function(value)
  return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.customer_indicator.labels[value] or "Customer Indicator: Unknown("..value..")"
end

-- Dissect: Customer Indicator
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.customer_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.customer_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.customer_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Customer Indicator: No Value"
  end

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.customer_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Epoch Time: C1 Options Only. Number of whole seconds since the Epoch (midnight January 1, 1970
-- UTC).

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.epoch_time = {}

-- Size: Epoch Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.epoch_time.size = 4

-- Parse: Epoch Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.epoch_time.parse = TvbRange.le_uint

-- Dissect: Epoch Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.epoch_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.epoch_time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.epoch_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.epoch_time
  if cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp_format == 3 then field = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.epoch_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Executed Quantity: Number of shares/contracts executed

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.executed_quantity = {}

-- Size: Executed Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.executed_quantity.size = 4

-- Parse: Executed Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.executed_quantity.parse = TvbRange.le_uint

-- Display: Executed Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.executed_quantity.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.executed_quantity.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Id: Cboe generated day-unique execution identifier of this execution. Execution Id is
-- also referenced in the Trade Break message

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id = {}

-- Size: Execution Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.size = 8

-- Parse: Execution Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.parse = TvbRange.le_uint64

-- Display: Execution Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expanded Symbol: Symbol right padded with spaces

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.expanded_symbol = {}

-- Size: Expanded Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.expanded_symbol.size = 8

-- Display: Expanded Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.expanded_symbol.display = function(value)
  return "Expanded Symbol: "..value
end

-- Dissect: Expanded Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.expanded_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.expanded_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.expanded_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.expanded_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Feed Symbol: Symbol right padded with spaces

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.feed_symbol = {}

-- Size: Feed Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.feed_symbol.size = 6

-- Display: Feed Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.feed_symbol.display = function(value)
  return "Feed Symbol: "..value
end

-- Dissect: Feed Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.feed_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.feed_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.feed_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.feed_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gth Trading Status: C1 Only. GTH Trading Status

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.gth_trading_status = {}

-- Size: Gth Trading Status
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.gth_trading_status.size = 1

-- Parse: Gth Trading Status
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.gth_trading_status.parse = TvbRange.string

-- Display: Gth Trading Status
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.gth_trading_status.labels = {
  ["H"] = "Gth Trading Status: Halted (H)",
  ["Q"] = "Gth Trading Status: Quote Only (Q)",
  ["R"] = "Gth Trading Status: Opening Rotation (R)",
  ["T"] = "Gth Trading Status: Trading (T)",
}

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.gth_trading_status.display = function(value)
  return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.gth_trading_status.labels[value] or "Gth Trading Status: Unknown("..value..")"
end

-- Dissect: Gth Trading Status
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.gth_trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.gth_trading_status.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.gth_trading_status.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.gth_trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.gth_trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Price: Collared VMIM price computed on the combined queuing book and the continuous
-- book.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.indicative_price = {}

-- Size: Indicative Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.indicative_price.size = 8

-- Parse: Indicative Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.indicative_price.parse = TvbRange.le_uint64

-- Display: Indicative Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.indicative_price.display = function(value)
  return "Indicative Price: "..value
end

-- Translate: Indicative Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.indicative_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Indicative Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.indicative_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.indicative_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.indicative_price.parse(range)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.indicative_price.translate(raw)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.indicative_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.indicative_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.length = {}

-- Size: Length
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.length.size = 2

-- Parse: Length
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.length.parse = TvbRange.le_uint

-- Display: Length
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.length.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Strike Price: SOQ lower strike price

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.lower_strike_price = {}

-- Size: Lower Strike Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.lower_strike_price.size = 8

-- Parse: Lower Strike Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.lower_strike_price.parse = TvbRange.le_uint64

-- Display: Lower Strike Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.lower_strike_price.display = function(value)
  return "Lower Strike Price: "..value
end

-- Translate: Lower Strike Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.lower_strike_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Lower Strike Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.lower_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.lower_strike_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.lower_strike_price.parse(range)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.lower_strike_price.translate(raw)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.lower_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.lower_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_count = {}

-- Size: Message Count
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_count.size = 1

-- Parse: Message Count
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_count.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_count.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_length = {}

-- Size: Message Length
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_length.size = 1

-- Parse: Message Length
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_length.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_type = {}

-- Size: Message Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_type.size = 1

-- Parse: Message Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_type.display = function(value)
  if value == 0xB1 then
    return "Message Type: Ox Time Reference Message (0xB1)"
  end
  if value == 0x20 then
    return "Message Type: Ox Time Message (0x20)"
  end
  if value == 0x97 then
    return "Message Type: Ox Unit Clear Message (0x97)"
  end
  if value == 0xBC then
    return "Message Type: Ox Transaction Begin Message (0xBC)"
  end
  if value == 0xBD then
    return "Message Type: Ox Transaction End Message (0xBD)"
  end
  if value == 0x21 then
    return "Message Type: Ox Add Order Long Message (0x21)"
  end
  if value == 0x22 then
    return "Message Type: Ox Add Order Short Message (0x22)"
  end
  if value == 0x2F then
    return "Message Type: Ox Add Order Expanded Message (0x2F)"
  end
  if value == 0x23 then
    return "Message Type: Ox Order Executed Message (0x23)"
  end
  if value == 0x24 then
    return "Message Type: Ox Order Executed At Price Size Message (0x24)"
  end
  if value == 0x25 then
    return "Message Type: Ox Reduce Size Long Message (0x25)"
  end
  if value == 0x26 then
    return "Message Type: Ox Reduce Size Short Message (0x26)"
  end
  if value == 0x27 then
    return "Message Type: Ox Modify Order Long Message (0x27)"
  end
  if value == 0x28 then
    return "Message Type: Ox Modify Order Short Message (0x28)"
  end
  if value == 0x29 then
    return "Message Type: Ox Delete Order Message (0x29)"
  end
  if value == 0x2A then
    return "Message Type: Ox Trade Long Message (0x2A)"
  end
  if value == 0x2B then
    return "Message Type: Ox Trade Short Message (0x2B)"
  end
  if value == 0x30 then
    return "Message Type: Ox Trade Expanded Message (0x30)"
  end
  if value == 0x2C then
    return "Message Type: Ox Trade Break Message (0x2C)"
  end
  if value == 0x2D then
    return "Message Type: Ox End Of Session (0x2D)"
  end
  if value == 0x2E then
    return "Message Type: Ox Symbol Mapping Message (0x2E)"
  end
  if value == 0x31 then
    return "Message Type: Ox Trading Status Message (0x31)"
  end
  if value == 0xD2 then
    return "Message Type: Ox Width Update Message (0xD2)"
  end
  if value == 0xD1 then
    return "Message Type: Ox Options Auction Update Message (0xD1)"
  end
  if value == 0x96 then
    return "Message Type: Ox Auction Summary Message (0x96)"
  end
  if value == 0xAD then
    return "Message Type: Ox Auction Notification Message (0xAD)"
  end
  if value == 0xAE then
    return "Message Type: Ox Auction Cancel Message (0xAE)"
  end
  if value == 0xAF then
    return "Message Type: Ox Auction Trade Message (0xAF)"
  end
  if value == 0x9D then
    return "Message Type: Ox Soq Strike Range Update Message (0x9D)"
  end
  if value == 0x9E then
    return "Message Type: Ox Constituent Symbol Mapping Message (0x9E)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_type.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Midnight Reference: Midnight Eastern Time reference time for subsequent Time messages, expressed
-- as number of whole seconds since the Epoch (Midnight January 1, 1970 UTC).

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.midnight_reference = {}

-- Size: Midnight Reference
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.midnight_reference.size = 4

-- Parse: Midnight Reference
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.midnight_reference.parse = TvbRange.le_uint

-- Store: Midnight Reference
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.midnight_reference.current = nil

-- Generated: Midnight Reference
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.midnight_reference.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.midnight_reference
  if cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp_format == 3 then field = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.midnight_reference_utc end
  local midnight_reference = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(midnight_reference)
end

-- Dissect: Midnight Reference
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.midnight_reference.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.midnight_reference.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.midnight_reference.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.midnight_reference
  if cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp_format == 3 then field = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.midnight_reference_utc end

  local seconds = value

  -- Read on America/New York's clock: the instant moved by the offset the reader states for it
  if cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp_format == 4 and cboe_c1options_multicastdepthofbook_pitch_v2_41_64.zone_offset ~= 0 then
    local clock = seconds + cboe_c1options_multicastdepthofbook_pitch_v2_41_64.zone_offset
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Midnight Reference: "..os.date("!%Y-%m-%d %H:%M:%S", clock).." America/New York")
    return offset + length, value
  end

  tree.add(parent, field, range, NSTime.new(seconds, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Multiplier: Width multiplier

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.multiplier = {}

-- Size: Multiplier
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.multiplier.size = 4

-- Parse: Multiplier
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.multiplier.parse = TvbRange.le_uint

-- Display: Multiplier
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.multiplier.display = function(value)
  return "Multiplier: "..value
end

-- Translate: Multiplier
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.multiplier.translate = function(raw)
  return raw/10
end

-- Dissect: Multiplier
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.multiplier.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.multiplier.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.multiplier.parse(range)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.multiplier.translate(raw)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Condition

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.opening_condition = {}

-- Size: Opening Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.opening_condition.size = 1

-- Parse: Opening Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.opening_condition.parse = TvbRange.string

-- Display: Opening Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.opening_condition.labels = {
  ["O"] = "Opening Condition: Would Open (O)",
  ["Q"] = "Opening Condition: Need Quote To Open (Q)",
  ["B"] = "Opening Condition: Need More Buyers (B)",
  ["S"] = "Opening Condition: Need More Sellers (S)",
  ["C"] = "Opening Condition: Crossed Composite Market (C)",
}

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.opening_condition.display = function(value)
  return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.opening_condition.labels[value] or "Opening Condition: Unknown("..value..")"
end

-- Dissect: Opening Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.opening_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.opening_condition.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.opening_condition.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.opening_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.opening_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Day-specific identifier assigned to this order

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id = {}

-- Size: Order Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.size = 8

-- Parse: Order Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Osi Symbol

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.osi_symbol = {}

-- Size: Osi Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.osi_symbol.size = 21

-- Display: Osi Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.osi_symbol.display = function(value)
  return "Osi Symbol: "..value
end

-- Dissect: Osi Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.osi_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.osi_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.osi_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.osi_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Optionally specified. If specified the Executing Firm ID of firm attributed to
-- this quote. Space filled otherwise.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.participant_id = {}

-- Size: Participant Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.participant_id.size = 4

-- Display: Participant Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.participant_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Participant Id: No Value"
  end

  return "Participant Id: "..value
end

-- Dissect: Participant Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.participant_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Participant Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Long: The limit order price

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long = {}

-- Size: Price Long
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.size = 8

-- Parse: Price Long
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.parse = TvbRange.le_uint64

-- Display: Price Long
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.display = function(value)
  return "Price Long: "..value
end

-- Translate: Price Long
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price Long
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.parse(range)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.translate(raw)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Short: The limit order price

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_short = {}

-- Size: Price Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_short.size = 2

-- Parse: Price Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_short.parse = TvbRange.le_uint

-- Display: Price Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_short.display = function(value)
  return "Price Short: "..value
end

-- Translate: Price Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Price Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_short.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_short.parse(range)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_short.translate(raw)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Long: Number of shares/contracts being added to the book (may be less than the number
-- entered)

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_long = {}

-- Size: Quantity Long
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_long.size = 4

-- Parse: Quantity Long
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_long.parse = TvbRange.le_uint

-- Display: Quantity Long
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_long.display = function(value)
  return "Quantity Long: "..value
end

-- Dissect: Quantity Long
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_long.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_long.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.quantity_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Short: Number of shares/contracts being added to the book (may be less than the number
-- entered)

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_short = {}

-- Size: Quantity Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_short.size = 2

-- Parse: Quantity Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_short.parse = TvbRange.le_uint

-- Display: Quantity Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_short.display = function(value)
  return "Quantity Short: "..value
end

-- Dissect: Quantity Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_short.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price: Collared VMIM price computed on the queuing book only.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reference_price = {}

-- Size: Reference Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reference_price.size = 8

-- Parse: Reference Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reference_price.parse = TvbRange.le_uint64

-- Display: Reference Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Translate: Reference Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reference_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Reference Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reference_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reference_price.parse(range)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reference_price.translate(raw)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Remaining Quantity: Number of shares/contracts remaining after the execution

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.remaining_quantity = {}

-- Size: Remaining Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.remaining_quantity.size = 4

-- Parse: Remaining Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.remaining_quantity.parse = TvbRange.le_uint

-- Display: Remaining Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.remaining_quantity.display = function(value)
  return "Remaining Quantity: "..value
end

-- Dissect: Remaining Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.remaining_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.remaining_quantity.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.remaining_quantity.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.remaining_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.remaining_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_1 = {}

-- Size: Reserved 1
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_1.size = 1

-- Parse: Reserved 1
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_1.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_1.parse(range):tohex(false, " ")
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 2: Reserved

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_2 = {}

-- Size: Reserved 2
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_2.size = 2

-- Parse: Reserved 2
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_2.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_2.parse(range):tohex(false, " ")
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 5: Reserved

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_5 = {}

-- Size: Reserved 5
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_5.size = 5

-- Parse: Reserved 5
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_5.parse = TvbRange.bytes

-- Display: Reserved 5
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_5.display = function(value)
  return "Reserved 5: "..value
end

-- Dissect: Reserved 5
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_5.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_5.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_5.parse(range):tohex(false, " ")
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_5.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.reserved_5, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 1: Reserved

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.second_reserved_1 = {}

-- Size: Second Reserved 1
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.second_reserved_1.size = 1

-- Parse: Second Reserved 1
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.second_reserved_1.parse = TvbRange.bytes

-- Display: Second Reserved 1
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.second_reserved_1.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.second_reserved_1.parse(range):tohex(false, " ")
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.second_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.second_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Contracts: Cumulative Sell contracts at the Reference Price and below.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.sell_contracts = {}

-- Size: Sell Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.sell_contracts.size = 4

-- Parse: Sell Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.sell_contracts.parse = TvbRange.le_uint

-- Display: Sell Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.sell_contracts.display = function(value)
  return "Sell Contracts: "..value
end

-- Dissect: Sell Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.sell_contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.sell_contracts.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.sell_contracts.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.sell_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.sell_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Sequence Number of the first message to follow this header

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.sequence = {}

-- Size: Sequence
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.sequence.size = 4

-- Parse: Sequence
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.sequence.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.sequence.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares Contracts: Cumulative number of shares/contracts executed during the auction or CMC
-- matching

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.shares_contracts = {}

-- Size: Shares Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.shares_contracts.size = 4

-- Parse: Shares Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.shares_contracts.parse = TvbRange.le_uint

-- Display: Shares Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.shares_contracts.display = function(value)
  return "Shares Contracts: "..value
end

-- Dissect: Shares Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.shares_contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.shares_contracts.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.shares_contracts.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.shares_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.shares_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: B or S

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side = {}

-- Size: Side
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side.size = 1

-- Parse: Side
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side.parse = TvbRange.string

-- Display: Side
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side.display = function(value)
  return "Side: "..value
end

-- Dissect: Side
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side Indicator: Order Side

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator = {}

-- Size: Side Indicator
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.size = 1

-- Parse: Side Indicator
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.parse = TvbRange.string

-- Display: Side Indicator
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.labels = {
  ["B"] = "Side Indicator: Buy Order (B)",
  ["S"] = "Side Indicator: Sell Order (S)",
}

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.display = function(value)
  return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.labels[value] or "Side Indicator: Unknown("..value..")"
end

-- Dissect: Side Indicator
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.side_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Soq Identifier: Dissemination symbol of the final SOQ right padded with spaces.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.soq_identifier = {}

-- Size: Soq Identifier
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.soq_identifier.size = 20

-- Display: Soq Identifier
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.soq_identifier.display = function(value)
  return "Soq Identifier: "..value
end

-- Dissect: Soq Identifier
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.soq_identifier.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.soq_identifier.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.soq_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.soq_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock Symbol: Stock Symbol right padded with spaces

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.stock_symbol = {}

-- Size: Stock Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.stock_symbol.size = 8

-- Display: Stock Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.stock_symbol.display = function(value)
  return "Stock Symbol: "..value
end

-- Dissect: Stock Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.stock_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.stock_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.stock_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.stock_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Symbol right padded with spaces

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol = {}

-- Size: Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol.size = 6

-- Display: Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Condition

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol_condition = {}

-- Size: Symbol Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol_condition.size = 1

-- Parse: Symbol Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol_condition.parse = TvbRange.string

-- Display: Symbol Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol_condition.labels = {
  ["N"] = "Symbol Condition: Normal (N)",
  ["C"] = "Symbol Condition: Closing Only (C)",
}

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol_condition.display = function(value)
  return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol_condition.labels[value] or "Symbol Condition: Unknown("..value..")"
end

-- Dissect: Symbol Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol_condition.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol_condition.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.symbol_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time: Number of whole seconds from midnight Eastern Time

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time = {}

-- Size: Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.size = 4

-- Parse: Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.parse = TvbRange.le_uint

-- Store: Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.current = nil

-- Generated: Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.generated = function(value, range, packet, parent)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.display(value)
  local time = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.time, range, value, display)
  tree.set_generated(time)
end

-- Display: Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.display = function(value)
  return "Time: "..value
end

-- Dissect: Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Offset: Nanosecond offset from last unit timestamp.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset = {}

-- Size: Time Offset
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size = 4

-- Parse: Time Offset
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.parse = TvbRange.le_uint

-- Display: Time Offset
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.display = function(value)
  return "Time Offset: "..value
end

-- Dissect: Time Offset
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.time_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Condition

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_condition = {}

-- Size: Trade Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_condition.size = 1

-- Parse: Trade Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_condition.parse = TvbRange.string

-- Display: Trade Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_condition.display = function(value)
  return "Trade Condition: "..value
end

-- Dissect: Trade Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_condition.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_condition.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.trade_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Date: Current Trade Date

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_date = {}

-- Size: Trade Date
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_date.size = 4

-- Parse: Trade Date
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_date.parse = TvbRange.le_uint

-- Display: Trade Date
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Trade Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Trade Date
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_date.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_date.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trading_status = {}

-- Size: Trading Status
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trading_status.size = 1

-- Parse: Trading Status
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trading_status.parse = TvbRange.string

-- Display: Trading Status
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trading_status.labels = {
  ["H"] = "Trading Status: Halted (H)",
  ["L"] = "Trading Status: Curb Trading (L)",
  ["Q"] = "Trading Status: Quote Only (Q)",
  ["R"] = "Trading Status: Opening Rotation (R)",
  ["T"] = "Trading Status: Rth Trading (T)",
}

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trading_status.display = function(value)
  return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trading_status.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trading_status.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying: Underlying right padded with spaces.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.underlying = {}

-- Size: Underlying
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.underlying.size = 8

-- Display: Underlying
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.underlying.display = function(value)
  return "Underlying: "..value
end

-- Dissect: Underlying
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.underlying.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.underlying.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.underlying.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.underlying, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.unit = {}

-- Size: Unit
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.unit.size = 1

-- Parse: Unit
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.unit.parse = TvbRange.uint

-- Display: Unit
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.unit.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.unit.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper Strike Price: SOQ upper strike price

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.upper_strike_price = {}

-- Size: Upper Strike Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.upper_strike_price.size = 8

-- Parse: Upper Strike Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.upper_strike_price.parse = TvbRange.le_uint64

-- Display: Upper Strike Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.upper_strike_price.display = function(value)
  return "Upper Strike Price: "..value
end

-- Translate: Upper Strike Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.upper_strike_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Upper Strike Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.upper_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.upper_strike_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.upper_strike_price.parse(range)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.upper_strike_price.translate(raw)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.upper_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.upper_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Width Type

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.width_type = {}

-- Size: Width Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.width_type.size = 1

-- Parse: Width Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.width_type.parse = TvbRange.string

-- Display: Width Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.width_type.labels = {
  ["R"] = "Width Type: Regular (R)",
  ["V"] = "Width Type: Volatility (V)",
}

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.width_type.display = function(value)
  return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.width_type.labels[value] or "Width Type: Unknown("..value..")"
end

-- Dissect: Width Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.width_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.width_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.width_type.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.width_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.width_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction End Time

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_time = {}

-- Translate: Auction End Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_time.translate = function(auction_end_offset, stored_midnight_reference, stored_time)
  return (UInt64.new(stored_midnight_reference) + stored_time) * 1000000000 + auction_end_offset
end

-- Display: Auction End Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_time.display = function(auction_end_offset, stored_midnight_reference, stored_time)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_midnight_reference + stored_time + math.floor(auction_end_offset / 1000000000)
  local fraction = auction_end_offset % 1000000000

  local format = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Auction End Time: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Auction End Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_time.composite = function(buffer, offset, stored_midnight_reference, stored_time, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_offset.size
  local range = buffer(offset, length)
  local auction_end_offset = range:le_uint()
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_time.translate(auction_end_offset, stored_midnight_reference, stored_time)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_time.display(auction_end_offset, stored_midnight_reference, stored_time)
  parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.auction_end_time, range, value, display)

  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.generated(stored_time, range, packet, parent)

  display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_offset.display(auction_end_offset)
  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.auction_end_offset, range, auction_end_offset, display)

  return offset + length, value
end

-- Dissect: Auction End Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_time.dissect = function(buffer, offset, packet, parent)
  local stored_midnight_reference = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.midnight_reference.current
  local stored_time = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.current

  if stored_midnight_reference ~= nil and stored_time ~= nil then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_time.composite(buffer, offset, stored_midnight_reference, stored_time, packet, parent)
  end

  return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_offset.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Timestamp

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp = {}

-- Translate: Timestamp
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.translate = function(time_offset, stored_midnight_reference, stored_time)
  return (UInt64.new(stored_midnight_reference) + stored_time) * 1000000000 + time_offset
end

-- Display: Timestamp
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.display = function(time_offset, stored_midnight_reference, stored_time)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_midnight_reference + stored_time + math.floor(time_offset / 1000000000)
  local fraction = time_offset % 1000000000

  local format = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.composite = function(buffer, offset, stored_midnight_reference, stored_time, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size
  local range = buffer(offset, length)
  local time_offset = range:le_uint()
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.translate(time_offset, stored_midnight_reference, stored_time)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.display(time_offset, stored_midnight_reference, stored_time)
  parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.timestamp, range, value, display)

  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.generated(stored_time, range, packet, parent)

  display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.display(time_offset)
  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.time_offset, range, time_offset, display)

  return offset + length, value
end

-- Dissect: Timestamp
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect = function(buffer, offset, packet, parent)
  local stored_midnight_reference = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.midnight_reference.current
  local stored_time = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.current

  if stored_midnight_reference ~= nil and stored_time ~= nil then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.composite(buffer, offset, stored_midnight_reference, stored_time, packet, parent)
  end

  return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Cboe C1Options MulticastDepthOfBook Pitch 2.41.64
-----------------------------------------------------------------------

-- ***********************************************************************
-- Ox Constituent Symbol Mapping Message: The Constituent Symbol Mapping message is only available
-- on the C1 Exchange. This message is used to communicate which options series are Constituent
-- Series in a Volatility Settlement Special Opening Quote (SOQ).

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_constituent_symbol_mapping_message = {}

-- Size: Ox Constituent Symbol Mapping Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_constituent_symbol_mapping_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.feed_symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.osi_symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol_condition.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.underlying.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.soq_identifier.size

-- Display: Ox Constituent Symbol Mapping Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_constituent_symbol_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Constituent Symbol Mapping Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_constituent_symbol_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Feed Symbol: Printable ASCII
  index, feed_symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.feed_symbol.dissect(buffer, index, packet, parent)

  -- Osi Symbol: Printable ASCII
  index, osi_symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.osi_symbol.dissect(buffer, index, packet, parent)

  -- Symbol Condition: Alphanumeric
  index, symbol_condition = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol_condition.dissect(buffer, index, packet, parent)

  -- Underlying: Printable ASCII
  index, underlying = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.underlying.dissect(buffer, index, packet, parent)

  -- Soq Identifier: Printable ASCII
  index, soq_identifier = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.soq_identifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Constituent Symbol Mapping Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_constituent_symbol_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_constituent_symbol_mapping_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_constituent_symbol_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_constituent_symbol_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_constituent_symbol_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Soq Strike Range Update Message: The SOQ Strike Range Update message is only available on the
-- C1 Exchange. This message disseminates the minimum and maximum strike prices of the strike price
-- range used to calculate the Special Opening Quote (SOQ) on a Volatility Settlement date.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_soq_strike_range_update_message = {}

-- Size: Ox Soq Strike Range Update Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_soq_strike_range_update_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.soq_identifier.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.lower_strike_price.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.upper_strike_price.size

-- Display: Ox Soq Strike Range Update Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_soq_strike_range_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Soq Strike Range Update Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_soq_strike_range_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Soq Identifier: Printable ASCII
  index, soq_identifier = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.soq_identifier.dissect(buffer, index, packet, parent)

  -- Lower Strike Price: Binary Long Price
  index, lower_strike_price = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.lower_strike_price.dissect(buffer, index, packet, parent)

  -- Upper Strike Price: Binary Long Price
  index, upper_strike_price = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.upper_strike_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Soq Strike Range Update Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_soq_strike_range_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_soq_strike_range_update_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_soq_strike_range_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_soq_strike_range_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_soq_strike_range_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Auction Trade Message: Auction Trade messages are used to disseminate executions resulting
-- from an options auction.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_trade_message = {}

-- Size: Ox Auction Trade Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_trade_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.contracts.size

-- Display: Ox Auction Trade Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Auction Trade Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_id.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.dissect(buffer, index, packet, parent)

  -- Contracts: Binary
  index, contracts = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.contracts.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Auction Trade Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_auction_trade_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Auction Cancel Message: Auction Cancel messages are used to disseminate the cancelation of an
-- earlier Auction Notification message.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_cancel_message = {}

-- Size: Ox Auction Cancel Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_cancel_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_id.size

-- Display: Ox Auction Cancel Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Auction Cancel Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Auction Cancel Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_auction_cancel_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Auction Notification Message: Auction Notification messages are used to disseminate order
-- details of an auction. Auctions will be available for a defined period of time known as the
-- exposure period.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_notification_message = {}

-- Size: Ox Auction Notification Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_notification_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_type.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.contracts.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.customer_indicator.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.participant_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.client_id.size

-- Display: Ox Auction Notification Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Auction Notification Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_id.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_type.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.dissect(buffer, index, packet, parent)

  -- Contracts: Binary
  index, contracts = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.contracts.dissect(buffer, index, packet, parent)

  -- Customer Indicator: Alphanumeric
  index, customer_indicator = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.customer_indicator.dissect(buffer, index, packet, parent)

  -- Participant Id: Alphanumeric
  index, participant_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.participant_id.dissect(buffer, index, packet, parent)

  -- Auction End Offset: Binary
  index, auction_end_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_end_time.dissect(buffer, index, packet, parent)

  -- Client Id: Alphanumeric
  index, client_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.client_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Auction Notification Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_auction_notification_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Auction Summary Message: Auction Summary messages are used to disseminate the results of an
-- auction, including Opening and Re-Opening on the Cboe Options Exchange

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_summary_message = {}

-- Size: Ox Auction Summary Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_summary_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.stock_symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_type.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.shares_contracts.size

-- Display: Ox Auction Summary Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Auction Summary Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Stock Symbol: Printable ASCII
  index, stock_symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.stock_symbol.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_type.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.dissect(buffer, index, packet, parent)

  -- Shares Contracts: Binary
  index, shares_contracts = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.shares_contracts.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Auction Summary Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_auction_summary_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Options Auction Update Message: Options Auction Update messages are used to disseminate price
-- and size information and Composite Market bid and offer prices during Opening and Re-Opening
-- (halt) auctions on the Cboe Options Exchange.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_options_auction_update_message = {}

-- Size: Ox Options Auction Update Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_options_auction_update_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.expanded_symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_type.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reference_price.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.buy_contracts.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.sell_contracts.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.indicative_price.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_only_price.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.opening_condition.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_bid_price.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_offer_price.size

-- Display: Ox Options Auction Update Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_options_auction_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Options Auction Update Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_options_auction_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Expanded Symbol: Printable ASCII
  index, expanded_symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.expanded_symbol.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_type.dissect(buffer, index, packet, parent)

  -- Reference Price: Binary Long Price
  index, reference_price = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reference_price.dissect(buffer, index, packet, parent)

  -- Buy Contracts: Binary
  index, buy_contracts = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.buy_contracts.dissect(buffer, index, packet, parent)

  -- Sell Contracts: Binary
  index, sell_contracts = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.sell_contracts.dissect(buffer, index, packet, parent)

  -- Indicative Price: Binary Long Price
  index, indicative_price = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.indicative_price.dissect(buffer, index, packet, parent)

  -- Auction Only Price: Binary Long Price
  index, auction_only_price = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.auction_only_price.dissect(buffer, index, packet, parent)

  -- Opening Condition: Alphanumeric
  index, opening_condition = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.opening_condition.dissect(buffer, index, packet, parent)

  -- Composite Market Bid Price: Binary Long Price
  index, composite_market_bid_price = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_bid_price.dissect(buffer, index, packet, parent)

  -- Composite Market Offer Price: Binary Long Price
  index, composite_market_offer_price = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.composite_market_offer_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Options Auction Update Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_options_auction_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_options_auction_update_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_options_auction_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_options_auction_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_options_auction_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Width Update Message: The Width Update message is used to communicate opening quote width
-- multiplier. This message will be sent in the event that the exchange decides to change the quote
-- width multiplier on a per underlying basis.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_width_update_message = {}

-- Size: Ox Width Update Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_width_update_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.underlying.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.width_type.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.multiplier.size

-- Display: Ox Width Update Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_width_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Width Update Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_width_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Underlying: Printable ASCII
  index, underlying = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.underlying.dissect(buffer, index, packet, parent)

  -- Width Type: Alphanumeric
  index, width_type = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.width_type.dissect(buffer, index, packet, parent)

  -- Multiplier: Multiplier
  index, multiplier = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.multiplier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Width Update Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_width_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_width_update_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_width_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_width_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_width_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Trading Status Message: The Trading Status message is used to indicate the current trading
-- status of a security

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trading_status_message = {}

-- Size: Ox Trading Status Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trading_status_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_2.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trading_status.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_1.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.gth_trading_status.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.second_reserved_1.size

-- Display: Ox Trading Status Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Trading Status Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol.dissect(buffer, index, packet, parent)

  -- Reserved 2: Reserved
  if show.padding then
    index, reserved_2 = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_2.size
  end

  -- Trading Status: Alpha
  index, trading_status = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trading_status.dissect(buffer, index, packet, parent)

  -- Reserved 1: Reserved
  if show.padding then
    index, reserved_1 = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_1.size
  end

  -- Gth Trading Status: Alpha
  index, gth_trading_status = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.gth_trading_status.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: Reserved
  if show.padding then
    index, second_reserved_1 = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_multicastdepthofbook_pitch_v2_41_64.second_reserved_1.size
  end

  return index
end

-- Dissect: Ox Trading Status Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_trading_status_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Symbol Mapping Message: A Symbol Mapping message is used to map the 6 character multicast feed
-- symbol field to an OSI symbol and Underlying. These messages are not sequenced and are sent
-- continuously through the day at variable rates as bandwidth allows.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_symbol_mapping_message = {}

-- Size: Ox Symbol Mapping Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_symbol_mapping_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.feed_symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.osi_symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol_condition.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.underlying.size

-- Display: Ox Symbol Mapping Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_symbol_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Symbol Mapping Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_symbol_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Feed Symbol: Printable ASCII
  index, feed_symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.feed_symbol.dissect(buffer, index, packet, parent)

  -- Osi Symbol: Printable ASCII
  index, osi_symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.osi_symbol.dissect(buffer, index, packet, parent)

  -- Symbol Condition: Alphanumeric
  index, symbol_condition = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol_condition.dissect(buffer, index, packet, parent)

  -- Underlying: Printable ASCII
  index, underlying = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.underlying.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Symbol Mapping Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_symbol_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_symbol_mapping_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_symbol_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_symbol_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_symbol_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox End Of Session: The End of Session message is sent for each unit when the unit shuts down

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_end_of_session = {}

-- Size: Ox End Of Session
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_end_of_session.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size

-- Display: Ox End Of Session
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_end_of_session.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox End Of Session
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_end_of_session.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox End Of Session
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_end_of_session.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_end_of_session, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_end_of_session.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_end_of_session.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_end_of_session.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Trade Break Message: The Trade Break message is sent whenever an execution on Cboe is broken

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_break_message = {}

-- Size: Ox Trade Break Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_break_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.size

-- Display: Ox Trade Break Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_break_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Trade Break Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_break_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Trade Break Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_break_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_trade_break_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_break_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_break_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_break_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Trade Expanded Message: The Trade message provides information about executions of
-- non-displayed orders on the Cboe book and routed executions to other trading centers. Expanded
-- version accommodates larger symbol sizes possible through the ISRA plan.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_expanded_message = {}

-- Size: Ox Trade Expanded Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_expanded_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_long.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.expanded_symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_condition.size

-- Display: Ox Trade Expanded Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_expanded_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Trade Expanded Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_expanded_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Long: Binary
  index, quantity_long = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_long.dissect(buffer, index, packet, parent)

  -- Expanded Symbol: Printable ASCII
  index, expanded_symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.expanded_symbol.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Trade Expanded Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_expanded_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_trade_expanded_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_expanded_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_expanded_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_expanded_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Trade Short Message: The Trade message provides information about executions of non-displayed
-- orders on the Cboe book and routed executions to other trading centers

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_short_message = {}

-- Size: Ox Trade Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_short_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_short.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_short.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_condition.size

-- Display: Ox Trade Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Trade Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_short.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_short.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Trade Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_trade_short_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Trade Long Message: The Trade message provides information about executions of non-displayed
-- orders on the Cboe book and routed executions to other trading centers

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_long_message = {}

-- Size: Ox Trade Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_long_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_long.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_condition.size

-- Display: Ox Trade Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Trade Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Long: Binary
  index, quantity_long = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_long.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Trade Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_trade_long_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Delete Order Message: The Delete Order message is sent whenever a booked order is cancelled or
-- leaves the order book

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_delete_order_message = {}

-- Size: Ox Delete Order Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_delete_order_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.size

-- Display: Ox Delete Order Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_delete_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Delete Order Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_delete_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Delete Order Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_delete_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_delete_order_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_delete_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_delete_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_delete_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Flags

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.modify_flags = {}

-- Size: Modify Flags
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.modify_flags.size = 1

-- Parse: Modify Flags
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.modify_flags.parse = TvbRange.le_uint

-- Display: Modify Flags
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.modify_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Display flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Display"
  end
  -- Is Priority flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Priority"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Modify Flags
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.modify_flags.bits = function(range, value, packet, parent)

  -- Display: 1 Bit
  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.display, range, value)

  -- Priority: 1 Bit
  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.priority, range, value)

  -- Reserved Flags: 6 Bit
  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.reserved_flags, range, value)
end

-- Dissect: Modify Flags
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.modify_flags.dissect = function(buffer, offset, packet, parent)
  local size = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.modify_flags.size
  local range = buffer(offset, size)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.modify_flags.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.modify_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.modify_flags, range, display)

  if show.structs then
    cboe_c1options_multicastdepthofbook_pitch_v2_41_64.modify_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Ox Modify Order Short Message: The Modify Order message is sent whenever an open order is visibly
-- modified. The Order Id refers to the Order Id of the original Add Order message.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_modify_order_short_message = {}

-- Size: Ox Modify Order Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_modify_order_short_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_short.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_short.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.modify_flags.size

-- Display: Ox Modify Order Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_modify_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Modify Order Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_modify_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_short.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_short.dissect(buffer, index, packet, parent)

  -- Modify Flags: Struct of 3 fields
  index, modify_flags = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.modify_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Modify Order Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_modify_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_modify_order_short_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_modify_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_modify_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_modify_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Modify Order Long Message: The Modify Order message is sent whenever an open order is visibly
-- modified. The Order Id refers to the Order Id of the original Add Order message.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_modify_order_long_message = {}

-- Size: Ox Modify Order Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_modify_order_long_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_long.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.modify_flags.size

-- Display: Ox Modify Order Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_modify_order_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Modify Order Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_modify_order_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.dissect(buffer, index, packet, parent)

  -- Quantity Long: Binary
  index, quantity_long = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_long.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.dissect(buffer, index, packet, parent)

  -- Modify Flags: Struct of 3 fields
  index, modify_flags = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.modify_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Modify Order Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_modify_order_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_modify_order_long_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_modify_order_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_modify_order_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_modify_order_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Reduce Size Short Message: Reduce Size messages are sent when a visible order on the Cboe book
-- is partially reduced

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_reduce_size_short_message = {}

-- Size: Ox Reduce Size Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_reduce_size_short_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.canceled_quantity_short.size

-- Display: Ox Reduce Size Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_reduce_size_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Reduce Size Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_reduce_size_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.dissect(buffer, index, packet, parent)

  -- Canceled Quantity Short: Binary
  index, canceled_quantity_short = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.canceled_quantity_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Reduce Size Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_reduce_size_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_reduce_size_short_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_reduce_size_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_reduce_size_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_reduce_size_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Reduce Size Long Message: Reduce Size messages are sent when a visible order on the Cboe book
-- is partially reduced

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_reduce_size_long_message = {}

-- Size: Ox Reduce Size Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_reduce_size_long_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.canceled_quantity_long.size

-- Display: Ox Reduce Size Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_reduce_size_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Reduce Size Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_reduce_size_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.dissect(buffer, index, packet, parent)

  -- Canceled Quantity Long: Binary
  index, canceled_quantity_long = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.canceled_quantity_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Reduce Size Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_reduce_size_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_reduce_size_long_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_reduce_size_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_reduce_size_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_reduce_size_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Order Executed At Price Size Message: Order Executed at Price/Size messages are sent when a
-- visible order on the Cboe book is executed in whole or in part at a different price than the
-- limit price on the original Add Order message or the limit order price in the latest Modify Order
-- message referencing the Order Id

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_order_executed_at_price_size_message = {}

-- Size: Ox Order Executed At Price Size Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_order_executed_at_price_size_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.executed_quantity.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.remaining_quantity.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_condition.size

-- Display: Ox Order Executed At Price Size Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_order_executed_at_price_size_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Order Executed At Price Size Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_order_executed_at_price_size_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Binary
  index, executed_quantity = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.executed_quantity.dissect(buffer, index, packet, parent)

  -- Remaining Quantity: Binary
  index, remaining_quantity = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.remaining_quantity.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Order Executed At Price Size Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_order_executed_at_price_size_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_order_executed_at_price_size_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_order_executed_at_price_size_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_order_executed_at_price_size_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_order_executed_at_price_size_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Order Executed Message: Order Executed messages are sent when a visible order on the Cboe book
-- is executed in whole or in part

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_order_executed_message = {}

-- Size: Ox Order Executed Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_order_executed_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.executed_quantity.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_condition.size

-- Display: Ox Order Executed Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Order Executed Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Binary
  index, executed_quantity = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.executed_quantity.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Order Executed Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_order_executed_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Flags

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.add_flags = {}

-- Size: Add Flags
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.add_flags.size = 1

-- Parse: Add Flags
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.add_flags.parse = TvbRange.le_uint

-- Display: Add Flags
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.add_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Aon flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Aon"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Add Flags
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.add_flags.bits = function(range, value, packet, parent)

  -- Reserved 3: 3 Bit
  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.reserved_3, range, value)

  -- Aon: 1 Bit
  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.aon, range, value)

  -- Reserved 4: 4 Bit
  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.reserved_4, range, value)
end

-- Dissect: Add Flags
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.add_flags.dissect = function(buffer, offset, packet, parent)
  local size = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.add_flags.size
  local range = buffer(offset, size)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.add_flags.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.add_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.add_flags, range, display)

  if show.structs then
    cboe_c1options_multicastdepthofbook_pitch_v2_41_64.add_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Ox Add Order Expanded Message: An Add Order message represents a newly accepted visible order on
-- the Cboe book. Expanded version accommodates larger symbol sizes possible through the ISRA plan.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_expanded_message = {}

-- Size: Ox Add Order Expanded Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_expanded_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_long.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.expanded_symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.add_flags.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.participant_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.customer_indicator.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.client_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_5.size

-- Display: Ox Add Order Expanded Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_expanded_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Add Order Expanded Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_expanded_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Long: Binary
  index, quantity_long = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_long.dissect(buffer, index, packet, parent)

  -- Expanded Symbol: Printable ASCII
  index, expanded_symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.expanded_symbol.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.dissect(buffer, index, packet, parent)

  -- Add Flags: Struct of 3 fields
  index, add_flags = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.add_flags.dissect(buffer, index, packet, parent)

  -- Participant Id: Alphanumeric
  index, participant_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.participant_id.dissect(buffer, index, packet, parent)

  -- Customer Indicator: Alphanumeric
  index, customer_indicator = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.customer_indicator.dissect(buffer, index, packet, parent)

  -- Client Id: Alphanumeric
  index, client_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.client_id.dissect(buffer, index, packet, parent)

  -- Reserved 5: Reserved
  if show.padding then
    index, reserved_5 = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_5.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_multicastdepthofbook_pitch_v2_41_64.reserved_5.size
  end

  return index
end

-- Dissect: Ox Add Order Expanded Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_expanded_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_add_order_expanded_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_expanded_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_expanded_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_expanded_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Add Order Short Message: An Add Order message represents a newly accepted visible order on the
-- Cboe book

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_short_message = {}

-- Size: Ox Add Order Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_short_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_short.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_short.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.add_flags.size

-- Display: Ox Add Order Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Add Order Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_short.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_short.dissect(buffer, index, packet, parent)

  -- Add Flags: Struct of 3 fields
  index, add_flags = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.add_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Add Order Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_add_order_short_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Add Order Long Message: An Add Order message represents a newly accepted visible order on the
-- Cboe book

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_long_message = {}

-- Size: Ox Add Order Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_long_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_long.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.add_flags.size

-- Display: Ox Add Order Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Add Order Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Long: Binary
  index, quantity_long = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.quantity_long.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.symbol.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.price_long.dissect(buffer, index, packet, parent)

  -- Add Flags: Struct of 3 fields
  index, add_flags = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.add_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Add Order Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_add_order_long_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Transaction End Message: The Transaction End message indicates that a transaction indicated by
-- a previous Transaction Begin message has completed.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_transaction_end_message = {}

-- Size: Ox Transaction End Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_transaction_end_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size

-- Display: Ox Transaction End Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_transaction_end_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Transaction End Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_transaction_end_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Transaction End Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_transaction_end_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_transaction_end_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_transaction_end_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_transaction_end_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_transaction_end_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Transaction Begin Message: The Transaction Begin message indicates any subsequent messages, up
-- to the accompanying Transaction End message, are all part of the same transaction block.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_transaction_begin_message = {}

-- Size: Ox Transaction Begin Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_transaction_begin_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size

-- Display: Ox Transaction Begin Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_transaction_begin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Transaction Begin Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_transaction_begin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Transaction Begin Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_transaction_begin_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_transaction_begin_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_transaction_begin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_transaction_begin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_transaction_begin_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Unit Clear Message: The Unit Clear message instructs feed recipients to clear all orders for
-- the Cboe book in the unit specified in the Sequenced Unit Header

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_unit_clear_message = {}

-- Size: Ox Unit Clear Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_unit_clear_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size

-- Display: Ox Unit Clear Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_unit_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Unit Clear Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_unit_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Unit Clear Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_unit_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_unit_clear_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_unit_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_unit_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_unit_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Time Message: A Time message is immediately generated and sent when there is a PITCH event for
-- a given clock second

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_time_message = {}

-- Size: Ox Time Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_time_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.epoch_time.size

-- Display: Ox Time Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Time Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary
  index, time = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.dissect(buffer, index, packet, parent)

  -- Store Time Value
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.current = time

  if not packet.visited then
    cboe_c1options_multicastdepthofbook_pitch_v2_41_64.conversation.current.time.last = time
  end

  -- Epoch Time: Binary
  index, epoch_time = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.epoch_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Time Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_time_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ox Time Reference Message: The Time Reference message is used to provide a midnight reference
-- point for recipients of the feed. It is sent whenever the system starts up and when the system
-- crosses a midnight boundary.

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_time_reference_message = {}

-- Size: Ox Time Reference Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_time_reference_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.midnight_reference.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_date.size

-- Display: Ox Time Reference Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_time_reference_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ox Time Reference Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_time_reference_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Midnight Reference: Binary
  index, midnight_reference = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.midnight_reference.dissect(buffer, index, packet, parent)

  -- Store Midnight Reference Value
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.midnight_reference.current = midnight_reference

  if not packet.visited then
    cboe_c1options_multicastdepthofbook_pitch_v2_41_64.conversation.current.midnight_reference.last = midnight_reference
  end

  -- Time: Binary
  index, time = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.dissect(buffer, index, packet, parent)

  -- Store Time Value
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.current = time

  if not packet.visited then
    cboe_c1options_multicastdepthofbook_pitch_v2_41_64.conversation.current.time.last = time
  end

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Binary Date
  index, trade_date = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.trade_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ox Time Reference Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_time_reference_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.ox_time_reference_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_time_reference_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_time_reference_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_time_reference_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.payload = {}

-- Dissect: Payload
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Ox Time Reference Message
  if message_type == 0xB1 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_time_reference_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Time Message
  if message_type == 0x20 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_time_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Unit Clear Message
  if message_type == 0x97 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_unit_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Transaction Begin Message
  if message_type == 0xBC then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_transaction_begin_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Transaction End Message
  if message_type == 0xBD then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_transaction_end_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Add Order Long Message
  if message_type == 0x21 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Add Order Short Message
  if message_type == 0x22 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Add Order Expanded Message
  if message_type == 0x2F then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_add_order_expanded_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Order Executed Message
  if message_type == 0x23 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_order_executed_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Order Executed At Price Size Message
  if message_type == 0x24 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_order_executed_at_price_size_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Reduce Size Long Message
  if message_type == 0x25 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_reduce_size_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Reduce Size Short Message
  if message_type == 0x26 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_reduce_size_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Modify Order Long Message
  if message_type == 0x27 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_modify_order_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Modify Order Short Message
  if message_type == 0x28 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_modify_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Delete Order Message
  if message_type == 0x29 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_delete_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Trade Long Message
  if message_type == 0x2A then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Trade Short Message
  if message_type == 0x2B then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Trade Expanded Message
  if message_type == 0x30 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_expanded_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Trade Break Message
  if message_type == 0x2C then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trade_break_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox End Of Session
  if message_type == 0x2D then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_end_of_session.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Symbol Mapping Message
  if message_type == 0x2E then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_symbol_mapping_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Trading Status Message
  if message_type == 0x31 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_trading_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Width Update Message
  if message_type == 0xD2 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_width_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Options Auction Update Message
  if message_type == 0xD1 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_options_auction_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Auction Summary Message
  if message_type == 0x96 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_summary_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Auction Notification Message
  if message_type == 0xAD then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_notification_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Auction Cancel Message
  if message_type == 0xAE then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_cancel_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Auction Trade Message
  if message_type == 0xAF then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_auction_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Soq Strike Range Update Message
  if message_type == 0x9D then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_soq_strike_range_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Ox Constituent Symbol Mapping Message
  if message_type == 0x9E then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.ox_constituent_symbol_mapping_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_header = {}

-- Size: Message Header
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_header.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_length.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_type.size

-- Display: Message Header
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 30 values
  index, message_type = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.message_header, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message = {}

-- Read runtime size of: Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and cboe_c1options_multicastdepthofbook_pitch_v2_41_64.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.message_sequence_number, UInt64.new(cboe_c1options_multicastdepthofbook_pitch_v2_41_64.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 30 branches
  index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.message, buffer(offset, 0))
    local current = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.heartbeat = {}

-- Display: Heartbeat
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.messages = {}

-- Dispatch: Messages
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.messages.dispatch = {
  [0] = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.heartbeat.dissect,
}

-- Dissect: Messages
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.packet_header = {}

-- Size: Packet Header
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.packet_header.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.length.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_count.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.unit.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.sequence.size

-- Display: Packet Header
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.unit.dissect(buffer, index, packet, parent)

  -- Sequence: 4 Byte Unsigned Fixed Width Integer
  index, sequence = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.sequence.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.packet_sequence = sequence

  return index
end

-- Dissect: Packet Header
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.fields.packet_header, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Udp Packet

cboe_c1options_multicastdepthofbook_pitch_v2_41_64.packet = {}

-- Verify required size of Udp packet
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_c1options_multicastdepthofbook_pitch_v2_41_64.packet_header.size
end

-- Dissect Packet
cboe_c1options_multicastdepthofbook_pitch_v2_41_64.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.conversation.data(packet)
  if not packet.visited then
    data.midnight_reference.frames[packet.number] = data.midnight_reference.last
    data.time.frames[packet.number] = data.time.last
    data.time.frames[packet.number] = data.time.last
  end
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.midnight_reference.current = data.midnight_reference.frames[packet.number]
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.current = data.time.frames[packet.number]
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.current = data.time.frames[packet.number]
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_c1options_multicastdepthofbook_pitch_v2_41_64.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.init()
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.midnight_reference.current = nil
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.time.current = nil
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.conversation.current = nil
  cboe_c1options_multicastdepthofbook_pitch_v2_41_64.conversation.flows = {}
end

-- Dissector for Cboe C1Options MulticastDepthOfBook Pitch 2.41.64
function omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64, buffer(), omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.description, "("..buffer:len().." Bytes)")
  return cboe_c1options_multicastdepthofbook_pitch_v2_41_64.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe C1Options MulticastDepthOfBook Pitch 2.41.64 (Udp)
local function omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_c1options_multicastdepthofbook_pitch_v2_41_64.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64
  omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe C1Options MulticastDepthOfBook Pitch 2.41.64
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64:register_heuristic("udp", omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64_udp_heuristic)

-- Register Cboe C1Options MulticastDepthOfBook Pitch 2.41.64 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_64)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 2.41.64
--   Date: Monday, January 12, 2026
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
