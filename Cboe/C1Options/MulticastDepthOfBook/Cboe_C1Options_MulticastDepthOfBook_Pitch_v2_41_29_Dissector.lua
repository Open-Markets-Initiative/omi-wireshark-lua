-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe C1Options MulticastDepthOfBook Pitch 2.41.29 Protocol
local omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29 = Proto("Omi.Cboe.C1Options.MulticastDepthOfBook.Pitch.v2.41.29", "Cboe C1Options MulticastDepthOfBook Pitch 2.41.29")

-- Protocol table
local cboe_c1options_multicastdepthofbook_pitch_v2_41_29 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe C1Options MulticastDepthOfBook Pitch 2.41.29 Fields
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.add_flags = ProtoField.new("Add Flags", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.addflags", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.aon = ProtoField.new("Aon", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.aon", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "All or none")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_end_offset = ProtoField.new("Auction End Offset", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.auctionendoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last timestamp")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_id = ProtoField.new("Auction Id", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.auctionid", ftypes.UINT64, nil, nil, nil, "Day specific identifier assigned to this auction.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_notification_type = ProtoField.new("Auction Notification Type", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.auctionnotificationtype", ftypes.STRING, nil, nil, nil, "Auction Type")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_only_price = ProtoField.new("Auction Only Price", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.auctiononlyprice", ftypes.DOUBLE, nil, nil, nil, "Uncollared VMIM price computed on the queuing book only")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_opening_type = ProtoField.new("Auction Opening Type", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.auctionopeningtype", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_type = ProtoField.new("Auction Type", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.auctiontype", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.buy_contracts = ProtoField.new("Buy Contracts", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.buycontracts", ftypes.UINT32, nil, nil, nil, "Cumulative Buy contracts at the Reference Price and above")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.canceled_quantity = ProtoField.new("Canceled Quantity", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.canceledquantity", ftypes.UINT32, nil, nil, nil, "Instrument quantity canceled")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.canceled_quantity_short = ProtoField.new("Canceled Quantity Short", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.canceledquantityshort", ftypes.UINT16, nil, nil, nil, "Instrument quantity canceled")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.client_id = ProtoField.new("Client Id", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.clientid", ftypes.STRING, nil, nil, nil, "Optional user specified value attributed to this quote. Space filled otherwise.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.composite_market_bid_price = ProtoField.new("Composite Market Bid Price", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.compositemarketbidprice", ftypes.DOUBLE, nil, nil, nil, "Bid Price of the prevailing Composite Market")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.composite_market_offer_price = ProtoField.new("Composite Market Offer Price", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.compositemarketofferprice", ftypes.DOUBLE, nil, nil, nil, "Offer Price of the prevailing Composite Market")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.contracts = ProtoField.new("Contracts", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.contracts", ftypes.UINT32, nil, nil, nil, "Number of contracts available in the auction.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.customer_indicator = ProtoField.new("Customer Indicator", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.customerindicator", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.display = ProtoField.new("Display", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.display", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Order is displayed in the Cboe SIP quote")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.epoch_time_utc = ProtoField.new("Epoch Time", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.epochtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Number of whole seconds since the Epoch")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.epoch_time = ProtoField.new("Epoch Time", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.epochtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Number of whole seconds since the Epoch")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.executed_quantity = ProtoField.new("Executed Quantity", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.executedquantity", ftypes.UINT32, nil, nil, nil, "Number of shares/contracts executed")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.execution_id = ProtoField.new("Execution Id", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.executionid", ftypes.UINT64, nil, nil, nil, "Cboe generated day-unique execution identifier of this execution. Execution Id is also referenced in the Trade Break message")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.feed_symbol = ProtoField.new("Feed Symbol", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.feedsymbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.gth_trading_status = ProtoField.new("Gth Trading Status", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.gthtradingstatus", ftypes.STRING, nil, nil, nil, "GTH Trading Status Values")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.indicative_price = ProtoField.new("Indicative Price", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.indicativeprice", ftypes.DOUBLE, nil, nil, nil, "Collared VMIM price computed on the combined queueing book and the continuous book. Equal to Reference Price for options that do not have a GTH trading session")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.length = ProtoField.new("Length", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.lower_strike_price = ProtoField.new("Lower Strike Price", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.lowerstrikeprice", ftypes.DOUBLE, nil, nil, nil, "SOQ lower strike price")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.message_count = ProtoField.new("Message Count", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.message_length = ProtoField.new("Message Length", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.message_type = ProtoField.new("Message Type", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.midnight_reference_utc = ProtoField.new("Midnight Reference", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.midnightreference.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Midnight Eastern Time reference time for subsequent Time messages, expressed as number of whole seconds since the Epoch")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.midnight_reference = ProtoField.new("Midnight Reference", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.midnightreference", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Midnight Eastern Time reference time for subsequent Time messages, expressed as number of whole seconds since the Epoch")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.modify_flags = ProtoField.new("Modify Flags", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.modifyflags", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.modify_reserved_flags = ProtoField.new("Modify Reserved Flags", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.modifyreservedflags", ftypes.UINT8, nil, base.DEC, 0xFC, "Reserved 2-7 Bits")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.multiplier = ProtoField.new("Multiplier", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.multiplier", ftypes.DOUBLE, nil, nil, nil, "Width multiplier")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.opening_condition = ProtoField.new("Opening Condition", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.openingcondition", ftypes.STRING, nil, nil, nil, "Opening Condition Values")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.order_id = ProtoField.new("Order Id", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.orderid", ftypes.UINT64, nil, nil, nil, "Day-specific identifier assigned to this order")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.osi_symbol = ProtoField.new("Osi Symbol", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.osisymbol", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.padding = ProtoField.new("Padding", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.padding", ftypes.STRING, nil, nil, nil, "Reserved")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.participant_id = ProtoField.new("Participant Id", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.participantid", ftypes.STRING, nil, nil, nil, "Optionally specified. If specified the Executing Broker of firm attributed to this quote.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.price = ProtoField.new("Price", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.price", ftypes.DOUBLE, nil, nil, nil, "The limit order price")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.price_short = ProtoField.new("Price Short", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.priceshort", ftypes.DOUBLE, nil, nil, nil, "The limit order price")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.priority = ProtoField.new("Priority", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.priority", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Maintain Priority")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.quantity = ProtoField.new("Quantity", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.quantity", ftypes.UINT32, nil, nil, nil, "Instrument quantity added to the complex book (may be less than the number entered).")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.quantity_short = ProtoField.new("Quantity Short", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.quantityshort", ftypes.UINT16, nil, nil, nil, "Instrument quantity being added to the complex book (may be less than the number entered).")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.reference_price = ProtoField.new("Reference Price", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.referenceprice", ftypes.UINT64, nil, nil, nil, "Collared price at which the periodic auction would trade")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.remaining_quantity = ProtoField.new("Remaining Quantity", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.remainingquantity", ftypes.UINT32, nil, nil, nil, "Number of shares/contracts remaining after the execution")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.reserved_1 = ProtoField.new("Reserved 1", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.reserved_2 = ProtoField.new("Reserved 2", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.reserved_bit_1 = ProtoField.new("Reserved Bit 1", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.reservedbit1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Reserved 1 Bit")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.reserved_bit_2 = ProtoField.new("Reserved Bit 2", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.reservedbit2", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Reserved 1 Bit")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.reserved_flags = ProtoField.new("Reserved Flags", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.reservedflags", ftypes.UINT8, nil, base.DEC, 0xF0, "Reserved 4-7 Bits")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.sell_contracts = ProtoField.new("Sell Contracts", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.sellcontracts", ftypes.UINT32, nil, nil, nil, "Cumulative Sell contracts at the Reference Price and below")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.sequence = ProtoField.new("Sequence", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.sequence", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.shares_contracts = ProtoField.new("Shares Contracts", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.sharescontracts", ftypes.UINT32, nil, nil, nil, "Cumulative number of shares/contracts executed during the auction or CMC match")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.side = ProtoField.new("Side", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.side", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.side_indicator = ProtoField.new("Side Indicator", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.sideindicator", ftypes.STRING, nil, nil, nil, "Order Side")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.soq_identifier = ProtoField.new("Soq Identifier", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.soqidentifier", ftypes.STRING, nil, nil, nil, "Dissemination symbol of the final SOQ right padded with spaces")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.symbol = ProtoField.new("Symbol", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.symbol", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.symbol_condition = ProtoField.new("Symbol Condition", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.symbolcondition", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.symbol_extended = ProtoField.new("Symbol Extended", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.symbolextended", ftypes.STRING, nil, nil, nil, "Symbol")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.time = ProtoField.new("Time", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.time", ftypes.UINT32, nil, nil, nil, "Number of whole seconds from midnight Eastern Time")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.time_offset = ProtoField.new("Time Offset", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.timeoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last unit timestamp")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.trade_condition = ProtoField.new("Trade Condition", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.tradecondition", ftypes.STRING, nil, nil, nil, "Options Trade Condition Codes")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.trade_date = ProtoField.new("Trade Date", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.tradedate", ftypes.UINT32, nil, nil, nil, "Current Trade Date")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.trading_status = ProtoField.new("Trading Status", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.tradingstatus", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.underlying = ProtoField.new("Underlying", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.underlying", ftypes.STRING, nil, nil, nil, "Underlying right padded with spaces")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.unit = ProtoField.new("Unit", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.upper_strike_price = ProtoField.new("Upper Strike Price", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.upperstrikeprice", ftypes.DOUBLE, nil, nil, nil, "SOQ upper strike price")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.width_type = ProtoField.new("Width Type", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.widthtype", ftypes.STRING, nil, nil, nil, "Underlying right padded with spaces")

-- Cboe C1Options MulticastDepthOfBook Pitch 2.41.29 Framing
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.message = ProtoField.new("Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.message", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.message_header = ProtoField.new("Message Header", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.messageheader", ftypes.STRING)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.packet = ProtoField.new("Packet", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.packet", ftypes.STRING, nil, nil, nil, "Pitch Udp Packet")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.packet_header = ProtoField.new("Packet Header", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.packetheader", ftypes.STRING)

-- Cboe C1Options MulticastDepthOfBook 2.41.29 Application Messages
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.add_order_expanded_message = ProtoField.new("Add Order Expanded Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.addorderexpandedmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe book. Expanded version accommodates larger symbol sizes possible through the ISRA plan.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.add_order_long_message = ProtoField.new("Add Order Long Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.addorderlongmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe book")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.add_order_short_message = ProtoField.new("Add Order Short Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.addordershortmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe book.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_cancel_message = ProtoField.new("Auction Cancel Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.auctioncancelmessage", ftypes.STRING, nil, nil, nil, "Auction Cancel messages are used to disseminate the cancellation of an earlier Auction Notification message as a result of a user cancelation of the original order, a user modification request to change the price or increase the original order quantity, or a fading of the NBBO.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_notification_message = ProtoField.new("Auction Notification Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.auctionnotificationmessage", ftypes.STRING, nil, nil, nil, "Auction Notification messages are used to disseminate order details of an auction. Auctions will be available for a defined period of time known as the exposure period.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_summary_message = ProtoField.new("Auction Summary Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.auctionsummarymessage", ftypes.STRING, nil, nil, nil, "Auction Summary messages are used to disseminate the results of an auction of a complex instrument. An Opening or Re-Opening Auction Summary message for each complex instrument is sent at the conclusion of its Opening or Re-Opening auction and represents Cboe opening price.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_trade_message = ProtoField.new("Auction Trade Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.auctiontrademessage", ftypes.STRING, nil, nil, nil, "Auction Cancel messages are used to disseminate the cancellation of an earlier Auction Notification message as a result of a user cancelation of the original order, a user modification request to change the price or increase the original order quantity, or a fading of the NBBO.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_update_message = ProtoField.new("Auction Update Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.auctionupdatemessage", ftypes.STRING, nil, nil, nil, "On the BYX Exchange, Auction Update messages will be sent out at a randomized time between the start of an auction period and the end of the auction period minus 1 millisecond to inform participants that a Periodic Auction is taking place")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.constituent_symbol_mapping_message = ProtoField.new("Constituent Symbol Mapping Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.constituentsymbolmappingmessage", ftypes.STRING, nil, nil, nil, "This message disseminates the minimum and maximum strike prices of the strike price range used to calculate the Special Opening Quote (“SOQ”) on a Volatility Settlement date")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.delete_order_message = ProtoField.new("Delete Order Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.deleteordermessage", ftypes.STRING, nil, nil, nil, "The Delete Order message is sent whenever an open order is completely canceled. The Order Id refers to the Order Id of the original Add Order message.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.end_of_session = ProtoField.new("End Of Session", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.endofsession", ftypes.STRING, nil, nil, nil, "The End of Session message is sent for each unit when the unit shuts down")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.modify_order_long_message = ProtoField.new("Modify Order Long Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.modifyorderlongmessage", ftypes.STRING, nil, nil, nil, "The Modify Order message is sent whenever an open order is visibly modified. The Order Id refers to the Order Id of the original Add Order message.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.modify_order_short_message = ProtoField.new("Modify Order Short Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.modifyordershortmessage", ftypes.STRING, nil, nil, nil, "The Modify Order message is sent whenever an open order is visibly modified. The Order Id refers to the Order Id of the original Add Order message.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.order_executed_at_price_size_message = ProtoField.new("Order Executed At Price Size Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.orderexecutedatpricesizemessage", ftypes.STRING, nil, nil, nil, "Order Executed at Price/Size messages are sent when a visible order on the Cboe book is executed in whole or in part at a different price than the limit price on the original Add Order message or the limit order price in the latest Modify Order message referencing the Order Id.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.order_executed_message = ProtoField.new("Order Executed Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "Order Executed messages are sent when a visible order on the Cboe book is executed in whole or in part")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.reduce_size_long_message = ProtoField.new("Reduce Size Long Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.reducesizelongmessage", ftypes.STRING, nil, nil, nil, "Reduce Size messages are sent when a visible order on the Cboe book is partially reduced.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.reduce_size_short_message = ProtoField.new("Reduce Size Short Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.reducesizeshortmessage", ftypes.STRING, nil, nil, nil, "Reduce Size messages are sent when a visible order on the Cboe book is partially reduced")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.soq_strike_range_update_message = ProtoField.new("Soq Strike Range Update Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.soqstrikerangeupdatemessage", ftypes.STRING, nil, nil, nil, "This message disseminates the minimum and maximum strike prices of the strike price range used to calculate the Special Opening Quote (“SOQ”) on a Volatility Settlement date")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.symbol_mapping_message = ProtoField.new("Symbol Mapping Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.symbolmappingmessage", ftypes.STRING, nil, nil, nil, "A symbol mapping message is used to map the 6 character multicast feed symbol field to an OSI symbol.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.time_message = ProtoField.new("Time Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.timemessage", ftypes.STRING, nil, nil, nil, "A Time message is immediately generated and sent when there is a PITCH event for a given clock second")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.time_reference_message = ProtoField.new("Time Reference Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.timereferencemessage", ftypes.STRING, nil, nil, nil, "The Time Reference message is used to provide a midnight reference point for recipients of the feed.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.trade_break_message = ProtoField.new("Trade Break Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.tradebreakmessage", ftypes.STRING, nil, nil, nil, "The Trade Break message is sent whenever an execution on Cboe is broken.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.trade_expanded_message = ProtoField.new("Trade Expanded Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.tradeexpandedmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions of complex order auctions on the Cboe complex book.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.trade_long_message = ProtoField.new("Trade Long Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.tradelongmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions of complex order auctions on the Cboe complex book.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.trade_short_message = ProtoField.new("Trade Short Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.tradeshortmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions of non-displayed orders on the Cboe book and routed executions to other trading centers.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.trading_status_message = ProtoField.new("Trading Status Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "The Trading Status message is used to indicate the current trading status of a complex instrument.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.transaction_begin = ProtoField.new("Transaction Begin", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.transactionbegin", ftypes.STRING, nil, nil, nil, "The Transaction Begin message indicates any subsequent messages, up to the accompanying Transaction End message, are all part of the same transaction block.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.transaction_end = ProtoField.new("Transaction End", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.transactionend", ftypes.STRING, nil, nil, nil, "The Transaction End message indicates that a transaction indicated by a previous Transaction Begin message has completed.")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.unit_clear_message = ProtoField.new("Unit Clear Message", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.unitclearmessage", ftypes.STRING, nil, nil, nil, "The Unit Clear message instructs feed recipients to clear all orders for the Cboe book in the unit specified in the Sequenced Unit Header")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.width_update = ProtoField.new("Width Update", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.widthupdate", ftypes.STRING, nil, nil, nil, "The Width Update message is used to communicate opening quote width multiplier")

-- Cboe C1Options MulticastDepthOfBook Pitch 2.41.29 Generated Fields
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.message_index = ProtoField.new("Message Index", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.messageindex", ftypes.UINT16)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.messagesequencenumber", ftypes.UINT64)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_end_time = ProtoField.new("Auction End Time", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.auctionendtime", ftypes.UINT64)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.timestamp = ProtoField.new("Timestamp", "cboe.c1options.multicastdepthofbook.pitch.v2.41.29.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Cboe C1Options MulticastDepthOfBook Pitch 2.41.29 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 },
  { 4, "DateTime America/New York", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp_format = 3

-- Offset of the source's zone from utc in seconds, as the reader states it
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.zone_offset = 0


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe C1Options MulticastDepthOfBook Pitch 2.41.29 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Cboe C1Options MulticastDepthOfBook Pitch 2.41.29 Show Options
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.zone_offset = Pref.string("America/New York Utc Offset", "", "Offset of America/New York from Utc, as +HH:MM. This protocol names that zone and not its offset: stated here, a time kept on its clock reads as an instant, and an instant reads on its clock")

-- Handle changed preferences
function omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.show_application_messages then
    show.application_messages = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.show_headers then
    show.headers = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.show_headers
  end
  if show.padding ~= omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.show_padding then
    show.padding = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.show_padding
  end
  if show.structs ~= omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.show_structs then
    show.structs = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.show_indexes then
    show.indexes = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.show_indexes
  end
  if show.sequences ~= omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.show_sequences then
    show.sequences = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.show_sequences
  end
  if cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp_format ~= omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.timestamp_format then
    cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp_format = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.timestamp_format
  end
  local sign, hours, minutes = string.match(omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.prefs.zone_offset, "^%s*([+-]?)(%d%d?):?(%d?%d?)%s*$")

  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.zone_offset = 0

  if hours then
    cboe_c1options_multicastdepthofbook_pitch_v2_41_29.zone_offset = tonumber(hours) * 3600 + (tonumber(minutes) or 0) * 60
  end

  if sign == "-" then
    cboe_c1options_multicastdepthofbook_pitch_v2_41_29.zone_offset = -cboe_c1options_multicastdepthofbook_pitch_v2_41_29.zone_offset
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
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.conversation = {}
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.conversation.data = function(packet)
  local key = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.conversation.key(packet)
  local data = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.conversation.flows[key]
  if data == nil then
    data = { midnight_reference = { last = nil, frames = {} }, time = { last = nil, frames = {} } }
    cboe_c1options_multicastdepthofbook_pitch_v2_41_29.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.conversation.current = nil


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
-- Cboe C1Options MulticastDepthOfBook Pitch 2.41.29 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction End Offset: Nanosecond offset from last timestamp

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_offset = {}

-- Size: Auction End Offset
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_offset.size = 4

-- Parse: Auction End Offset
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_offset.parse = TvbRange.le_uint

-- Display: Auction End Offset
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_offset.display = function(value)
  return "Auction End Offset: "..value
end

-- Dissect: Auction End Offset
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_offset.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_offset.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_end_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Id: Day specific identifier assigned to this auction.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_id = {}

-- Size: Auction Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_id.size = 8

-- Parse: Auction Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_id.parse = TvbRange.le_uint64

-- Display: Auction Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_id.display = function(value)
  return "Auction Id: "..value
end

-- Dissect: Auction Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_id.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Notification Type: Auction Type

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_type = {}

-- Size: Auction Notification Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_type.size = 1

-- Parse: Auction Notification Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_type.parse = TvbRange.string

-- Display: Auction Notification Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_type.labels = {
  ["B"] = "Auction Notification Type: Aim (B)",
  ["S"] = "Auction Notification Type: Solicitation Auction Mechanism (S)",
  ["T"] = "Auction Notification Type: Step Up Mechanism (T)",
  ["A"] = "Auction Notification Type: Sum All Or None (A)",
}

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_type.display = function(value)
  return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_type.labels[value] or "Auction Notification Type: Unknown("..value..")"
end

-- Dissect: Auction Notification Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_type.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_notification_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Only Price: Uncollared VMIM price computed on the queuing book only

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_only_price = {}

-- Size: Auction Only Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_only_price.size = 8

-- Parse: Auction Only Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_only_price.parse = TvbRange.le_uint64

-- Display: Auction Only Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_only_price.display = function(value)
  return "Auction Only Price: "..value
end

-- Translate: Auction Only Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_only_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Auction Only Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_only_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_only_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_only_price.parse(range)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_only_price.translate(raw)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_only_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_only_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Opening Type

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_opening_type = {}

-- Size: Auction Opening Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_opening_type.size = 1

-- Parse: Auction Opening Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_opening_type.parse = TvbRange.string

-- Display: Auction Opening Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_opening_type.display = function(value)
  return "Auction Opening Type: "..value
end

-- Dissect: Auction Opening Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_opening_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_opening_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_opening_type.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_opening_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_opening_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_type = {}

-- Size: Auction Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_type.size = 1

-- Parse: Auction Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_type.parse = TvbRange.string

-- Display: Auction Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_type.labels = {
  ["G"] = "Auction Type: Gth Opening (G)",
  ["O"] = "Auction Type: Rth Opening Auction (O)",
  ["H"] = "Auction Type: Halt Re Opening (H)",
  ["V"] = "Auction Type: Volatility Opening (V)",
}

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_type.display = function(value)
  return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_type.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Contracts: Cumulative Buy contracts at the Reference Price and above

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.buy_contracts = {}

-- Size: Buy Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.buy_contracts.size = 4

-- Parse: Buy Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.buy_contracts.parse = TvbRange.le_uint

-- Display: Buy Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.buy_contracts.display = function(value)
  return "Buy Contracts: "..value
end

-- Dissect: Buy Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.buy_contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.buy_contracts.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.buy_contracts.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.buy_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.buy_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Canceled Quantity: Instrument quantity canceled

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.canceled_quantity = {}

-- Size: Canceled Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.canceled_quantity.size = 4

-- Parse: Canceled Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.canceled_quantity.parse = TvbRange.le_uint

-- Display: Canceled Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.canceled_quantity.display = function(value)
  return "Canceled Quantity: "..value
end

-- Dissect: Canceled Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.canceled_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.canceled_quantity.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.canceled_quantity.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.canceled_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.canceled_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Canceled Quantity Short: Instrument quantity canceled

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.canceled_quantity_short = {}

-- Size: Canceled Quantity Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.canceled_quantity_short.size = 2

-- Parse: Canceled Quantity Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.canceled_quantity_short.parse = TvbRange.le_uint

-- Display: Canceled Quantity Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.canceled_quantity_short.display = function(value)
  return "Canceled Quantity Short: "..value
end

-- Dissect: Canceled Quantity Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.canceled_quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.canceled_quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.canceled_quantity_short.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.canceled_quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.canceled_quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Id: Optional user specified value attributed to this quote. Space filled otherwise.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.client_id = {}

-- Size: Client Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.client_id.size = 4

-- Display: Client Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.client_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Client Id: No Value"
  end

  return "Client Id: "..value
end

-- Dissect: Client Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.client_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.client_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.client_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Client Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.client_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Composite Market Bid Price: Bid Price of the prevailing Composite Market

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_bid_price = {}

-- Size: Composite Market Bid Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_bid_price.size = 8

-- Parse: Composite Market Bid Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_bid_price.parse = TvbRange.le_uint64

-- Display: Composite Market Bid Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_bid_price.display = function(value)
  return "Composite Market Bid Price: "..value
end

-- Translate: Composite Market Bid Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_bid_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Composite Market Bid Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_bid_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_bid_price.parse(range)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_bid_price.translate(raw)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.composite_market_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Composite Market Offer Price: Offer Price of the prevailing Composite Market

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_offer_price = {}

-- Size: Composite Market Offer Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_offer_price.size = 8

-- Parse: Composite Market Offer Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_offer_price.parse = TvbRange.le_uint64

-- Display: Composite Market Offer Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_offer_price.display = function(value)
  return "Composite Market Offer Price: "..value
end

-- Translate: Composite Market Offer Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_offer_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Composite Market Offer Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_offer_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_offer_price.parse(range)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_offer_price.translate(raw)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.composite_market_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contracts: Number of contracts available in the auction.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.contracts = {}

-- Size: Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.contracts.size = 4

-- Parse: Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.contracts.parse = TvbRange.le_uint

-- Display: Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.contracts.display = function(value)
  return "Contracts: "..value
end

-- Dissect: Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.contracts.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.contracts.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Indicator

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.customer_indicator = {}

-- Size: Customer Indicator
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.customer_indicator.size = 1

-- Display: Customer Indicator
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.customer_indicator.labels = {
  ["N"] = "Customer Indicator: Non Customer (N)",
  ["C"] = "Customer Indicator: Customer (C)",
}

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.customer_indicator.display = function(value)
  return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.customer_indicator.labels[value] or "Customer Indicator: Unknown("..value..")"
end

-- Dissect: Customer Indicator
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.customer_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.customer_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.customer_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Customer Indicator: No Value"
  end

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.customer_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Epoch Time: Number of whole seconds since the Epoch

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.epoch_time = {}

-- Size: Epoch Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.epoch_time.size = 4

-- Parse: Epoch Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.epoch_time.parse = TvbRange.le_uint

-- Dissect: Epoch Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.epoch_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.epoch_time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.epoch_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.epoch_time
  if cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp_format == 3 then field = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.epoch_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Executed Quantity: Number of shares/contracts executed

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.executed_quantity = {}

-- Size: Executed Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.executed_quantity.size = 4

-- Parse: Executed Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.executed_quantity.parse = TvbRange.le_uint

-- Display: Executed Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.executed_quantity.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.executed_quantity.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Id: Cboe generated day-unique execution identifier of this execution. Execution Id is
-- also referenced in the Trade Break message

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id = {}

-- Size: Execution Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.size = 8

-- Parse: Execution Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.parse = TvbRange.le_uint64

-- Display: Execution Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Feed Symbol: Symbol right padded with spaces

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.feed_symbol = {}

-- Size: Feed Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.feed_symbol.size = 6

-- Display: Feed Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.feed_symbol.display = function(value)
  return "Feed Symbol: "..value
end

-- Dissect: Feed Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.feed_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.feed_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.feed_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.feed_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gth Trading Status: GTH Trading Status Values

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.gth_trading_status = {}

-- Size: Gth Trading Status
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.gth_trading_status.size = 1

-- Parse: Gth Trading Status
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.gth_trading_status.parse = TvbRange.string

-- Display: Gth Trading Status
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.gth_trading_status.labels = {
  ["H"] = "Gth Trading Status: Halted (H)",
  ["Q"] = "Gth Trading Status: Quote Only (Q)",
  ["R"] = "Gth Trading Status: Opening Rotation (R)",
  ["T"] = "Gth Trading Status: Trading (T)",
}

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.gth_trading_status.display = function(value)
  return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.gth_trading_status.labels[value] or "Gth Trading Status: Unknown("..value..")"
end

-- Dissect: Gth Trading Status
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.gth_trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.gth_trading_status.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.gth_trading_status.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.gth_trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.gth_trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Price: Collared VMIM price computed on the combined queueing book and the continuous
-- book. Equal to Reference Price for options that do not have a GTH trading session

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.indicative_price = {}

-- Size: Indicative Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.indicative_price.size = 8

-- Parse: Indicative Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.indicative_price.parse = TvbRange.le_uint64

-- Display: Indicative Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.indicative_price.display = function(value)
  return "Indicative Price: "..value
end

-- Translate: Indicative Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.indicative_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Indicative Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.indicative_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.indicative_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.indicative_price.parse(range)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.indicative_price.translate(raw)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.indicative_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.indicative_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.length = {}

-- Size: Length
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.length.size = 2

-- Parse: Length
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.length.parse = TvbRange.le_uint

-- Display: Length
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.length.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Strike Price: SOQ lower strike price

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.lower_strike_price = {}

-- Size: Lower Strike Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.lower_strike_price.size = 8

-- Parse: Lower Strike Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.lower_strike_price.parse = TvbRange.le_uint64

-- Display: Lower Strike Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.lower_strike_price.display = function(value)
  return "Lower Strike Price: "..value
end

-- Translate: Lower Strike Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.lower_strike_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Lower Strike Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.lower_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.lower_strike_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.lower_strike_price.parse(range)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.lower_strike_price.translate(raw)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.lower_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.lower_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_count = {}

-- Size: Message Count
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_count.size = 1

-- Parse: Message Count
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_count.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_count.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_length = {}

-- Size: Message Length
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_length.size = 1

-- Parse: Message Length
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_length.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_type = {}

-- Size: Message Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_type.size = 1

-- Parse: Message Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_type.display = function(value)
  if value == 0xB1 then
    return "Message Type: Time Reference Message (0xB1)"
  end
  if value == 0x20 then
    return "Message Type: Time Message (0x20)"
  end
  if value == 0x97 then
    return "Message Type: Unit Clear Message (0x97)"
  end
  if value == 0xBC then
    return "Message Type: Transaction Begin (0xBC)"
  end
  if value == 0xBD then
    return "Message Type: Transaction End (0xBD)"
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
    return "Message Type: End Of Session (0x2D)"
  end
  if value == 0x2E then
    return "Message Type: Symbol Mapping Message (0x2E)"
  end
  if value == 0x31 then
    return "Message Type: Trading Status Message (0x31)"
  end
  if value == 0xD2 then
    return "Message Type: Width Update (0xD2)"
  end
  if value == 0xD1 then
    return "Message Type: Auction Update Message (0xD1)"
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
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_type.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Midnight Reference: Midnight Eastern Time reference time for subsequent Time messages, expressed
-- as number of whole seconds since the Epoch

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.midnight_reference = {}

-- Size: Midnight Reference
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.midnight_reference.size = 4

-- Parse: Midnight Reference
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.midnight_reference.parse = TvbRange.le_uint

-- Store: Midnight Reference
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.midnight_reference.current = nil

-- Generated: Midnight Reference
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.midnight_reference.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.midnight_reference
  if cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp_format == 3 then field = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.midnight_reference_utc end
  local midnight_reference = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(midnight_reference)
end

-- Dissect: Midnight Reference
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.midnight_reference.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.midnight_reference.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.midnight_reference.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.midnight_reference
  if cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp_format == 3 then field = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.midnight_reference_utc end

  local seconds = value

  -- Read on America/New York's clock: the instant moved by the offset the reader states for it
  if cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp_format == 4 and cboe_c1options_multicastdepthofbook_pitch_v2_41_29.zone_offset ~= 0 then
    local clock = seconds + cboe_c1options_multicastdepthofbook_pitch_v2_41_29.zone_offset
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Midnight Reference: "..os.date("!%Y-%m-%d %H:%M:%S", clock).." America/New York")
    return offset + length, value
  end

  tree.add(parent, field, range, NSTime.new(seconds, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Multiplier: Width multiplier

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.multiplier = {}

-- Size: Multiplier
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.multiplier.size = 4

-- Parse: Multiplier
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.multiplier.parse = TvbRange.le_uint

-- Display: Multiplier
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.multiplier.display = function(value)
  return "Multiplier: "..value
end

-- Translate: Multiplier
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.multiplier.translate = function(raw)
  return raw/10
end

-- Dissect: Multiplier
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.multiplier.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.multiplier.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.multiplier.parse(range)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.multiplier.translate(raw)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Condition: Opening Condition Values

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.opening_condition = {}

-- Size: Opening Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.opening_condition.size = 1

-- Parse: Opening Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.opening_condition.parse = TvbRange.string

-- Display: Opening Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.opening_condition.display = function(value)
  return "Opening Condition: "..value
end

-- Dissect: Opening Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.opening_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.opening_condition.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.opening_condition.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.opening_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.opening_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Day-specific identifier assigned to this order

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id = {}

-- Size: Order Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.size = 8

-- Parse: Order Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Osi Symbol

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.osi_symbol = {}

-- Size: Osi Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.osi_symbol.size = 21

-- Display: Osi Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.osi_symbol.display = function(value)
  return "Osi Symbol: "..value
end

-- Dissect: Osi Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.osi_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.osi_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.osi_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.osi_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Padding: Reserved

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.padding = {}

-- Size: Padding
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.padding.size = 1

-- Parse: Padding
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.padding.parse = TvbRange.string

-- Display: Padding
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.padding.display = function(value)
  return "Padding: "..value
end

-- Dissect: Padding
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.padding.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.padding.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.padding.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.padding.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.padding, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Optionally specified. If specified the Executing Broker of firm attributed to
-- this quote.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.participant_id = {}

-- Size: Participant Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.participant_id.size = 4

-- Display: Participant Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.participant_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Participant Id: No Value"
  end

  return "Participant Id: "..value
end

-- Dissect: Participant Id
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.participant_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Participant Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: The limit order price

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price = {}

-- Size: Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.size = 8

-- Parse: Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.parse = TvbRange.le_uint64

-- Display: Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.parse(range)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.translate(raw)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Short: The limit order price

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price_short = {}

-- Size: Price Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price_short.size = 2

-- Parse: Price Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price_short.parse = TvbRange.le_uint

-- Display: Price Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price_short.display = function(value)
  return "Price Short: "..value
end

-- Translate: Price Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Price Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price_short.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price_short.parse(range)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price_short.translate(raw)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Instrument quantity added to the complex book (may be less than the number entered).

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity = {}

-- Size: Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity.size = 4

-- Parse: Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity.parse = TvbRange.le_uint

-- Display: Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Short: Instrument quantity being added to the complex book (may be less than the number
-- entered).

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity_short = {}

-- Size: Quantity Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity_short.size = 2

-- Parse: Quantity Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity_short.parse = TvbRange.le_uint

-- Display: Quantity Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity_short.display = function(value)
  return "Quantity Short: "..value
end

-- Dissect: Quantity Short
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity_short.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price: Collared price at which the periodic auction would trade

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reference_price = {}

-- Size: Reference Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reference_price.size = 8

-- Parse: Reference Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reference_price.parse = TvbRange.le_uint64

-- Display: Reference Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Dissect: Reference Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reference_price.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reference_price.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Remaining Quantity: Number of shares/contracts remaining after the execution

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.remaining_quantity = {}

-- Size: Remaining Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.remaining_quantity.size = 4

-- Parse: Remaining Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.remaining_quantity.parse = TvbRange.le_uint

-- Display: Remaining Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.remaining_quantity.display = function(value)
  return "Remaining Quantity: "..value
end

-- Dissect: Remaining Quantity
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.remaining_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.remaining_quantity.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.remaining_quantity.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.remaining_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.remaining_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_1 = {}

-- Size: Reserved 1
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_1.size = 1

-- Parse: Reserved 1
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_1.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_1.parse(range):tohex(false, " ")
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 2: Reserved

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_2 = {}

-- Size: Reserved 2
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_2.size = 2

-- Parse: Reserved 2
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_2.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_2.parse(range):tohex(false, " ")
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Contracts: Cumulative Sell contracts at the Reference Price and below

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.sell_contracts = {}

-- Size: Sell Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.sell_contracts.size = 4

-- Parse: Sell Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.sell_contracts.parse = TvbRange.le_uint

-- Display: Sell Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.sell_contracts.display = function(value)
  return "Sell Contracts: "..value
end

-- Dissect: Sell Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.sell_contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.sell_contracts.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.sell_contracts.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.sell_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.sell_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Sequence Number of the first message to follow this header

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.sequence = {}

-- Size: Sequence
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.sequence.size = 4

-- Parse: Sequence
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.sequence.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.sequence.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares Contracts: Cumulative number of shares/contracts executed during the auction or CMC match

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.shares_contracts = {}

-- Size: Shares Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.shares_contracts.size = 4

-- Parse: Shares Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.shares_contracts.parse = TvbRange.le_uint

-- Display: Shares Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.shares_contracts.display = function(value)
  return "Shares Contracts: "..value
end

-- Dissect: Shares Contracts
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.shares_contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.shares_contracts.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.shares_contracts.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.shares_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.shares_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side = {}

-- Size: Side
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side.size = 1

-- Parse: Side
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side.parse = TvbRange.string

-- Display: Side
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side.display = function(value)
  return "Side: "..value
end

-- Dissect: Side
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side Indicator: Order Side

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator = {}

-- Size: Side Indicator
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.size = 1

-- Parse: Side Indicator
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.parse = TvbRange.string

-- Display: Side Indicator
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.labels = {
  ["B"] = "Side Indicator: Buy Order (B)",
  ["S"] = "Side Indicator: Sell Order (S)",
}

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.display = function(value)
  return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.labels[value] or "Side Indicator: Unknown("..value..")"
end

-- Dissect: Side Indicator
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.side_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Soq Identifier: Dissemination symbol of the final SOQ right padded with spaces

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.soq_identifier = {}

-- Size: Soq Identifier
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.soq_identifier.size = 20

-- Display: Soq Identifier
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.soq_identifier.display = function(value)
  return "Soq Identifier: "..value
end

-- Dissect: Soq Identifier
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.soq_identifier.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.soq_identifier.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.soq_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.soq_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol = {}

-- Size: Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol.size = 6

-- Display: Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Condition

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_condition = {}

-- Size: Symbol Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_condition.size = 1

-- Parse: Symbol Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_condition.parse = TvbRange.string

-- Display: Symbol Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_condition.labels = {
  ["N"] = "Symbol Condition: Normal (N)",
  ["C"] = "Symbol Condition: Closing Only (C)",
}

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_condition.display = function(value)
  return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_condition.labels[value] or "Symbol Condition: Unknown("..value..")"
end

-- Dissect: Symbol Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_condition.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_condition.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.symbol_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Extended: Symbol

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_extended = {}

-- Size: Symbol Extended
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_extended.size = 8

-- Display: Symbol Extended
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_extended.display = function(value)
  return "Symbol Extended: "..value
end

-- Dissect: Symbol Extended
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_extended.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_extended.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_extended.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.symbol_extended, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time: Number of whole seconds from midnight Eastern Time

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time = {}

-- Size: Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.size = 4

-- Parse: Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.parse = TvbRange.le_uint

-- Store: Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.current = nil

-- Generated: Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.generated = function(value, range, packet, parent)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.display(value)
  local time = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.time, range, value, display)
  tree.set_generated(time)
end

-- Display: Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.display = function(value)
  return "Time: "..value
end

-- Dissect: Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Offset: Nanosecond offset from last unit timestamp

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset = {}

-- Size: Time Offset
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size = 4

-- Parse: Time Offset
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.parse = TvbRange.le_uint

-- Display: Time Offset
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.display = function(value)
  return "Time Offset: "..value
end

-- Dissect: Time Offset
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.time_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Condition: Options Trade Condition Codes

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_condition = {}

-- Size: Trade Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_condition.size = 1

-- Parse: Trade Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_condition.parse = TvbRange.string

-- Display: Trade Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_condition.labels = {
  ["a"] = "Trade Condition: Single Leg Auction Non Iso (a)",
  ["b"] = "Trade Condition: Single Leg Auction Iso (b)",
  ["c"] = "Trade Condition: Single Leg Cross Non Iso (c)",
  ["d"] = "Trade Condition: Single Leg Cross Iso (d)",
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

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_condition.display = function(value)
  return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_condition.labels[value] or "Trade Condition: Unknown("..value..")"
end

-- Dissect: Trade Condition
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_condition.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_condition.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.trade_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Date: Current Trade Date

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_date = {}

-- Size: Trade Date
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_date.size = 4

-- Parse: Trade Date
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_date.parse = TvbRange.le_uint

-- Display: Trade Date
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Trade Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Trade Date
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_date.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_date.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status = {}

-- Size: Trading Status
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status.size = 1

-- Parse: Trading Status
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status.parse = TvbRange.string

-- Display: Trading Status
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status.labels = {
  ["H"] = "Trading Status: Halted (H)",
  ["L"] = "Trading Status: Curb Trading (L)",
  ["Q"] = "Trading Status: Quote Only (Q)",
  ["R"] = "Trading Status: Opening Rotation (R)",
  ["T"] = "Trading Status: Rth Trading (T)",
}

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status.display = function(value)
  return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying: Underlying right padded with spaces

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.underlying = {}

-- Size: Underlying
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.underlying.size = 8

-- Display: Underlying
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.underlying.display = function(value)
  return "Underlying: "..value
end

-- Dissect: Underlying
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.underlying.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.underlying.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.underlying.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.underlying, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.unit = {}

-- Size: Unit
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.unit.size = 1

-- Parse: Unit
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.unit.parse = TvbRange.uint

-- Display: Unit
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.unit.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.unit.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper Strike Price: SOQ upper strike price

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.upper_strike_price = {}

-- Size: Upper Strike Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.upper_strike_price.size = 8

-- Parse: Upper Strike Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.upper_strike_price.parse = TvbRange.le_uint64

-- Display: Upper Strike Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.upper_strike_price.display = function(value)
  return "Upper Strike Price: "..value
end

-- Translate: Upper Strike Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.upper_strike_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Upper Strike Price
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.upper_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.upper_strike_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.upper_strike_price.parse(range)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.upper_strike_price.translate(raw)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.upper_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.upper_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Width Type: Underlying right padded with spaces

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.width_type = {}

-- Size: Width Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.width_type.size = 1

-- Parse: Width Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.width_type.parse = TvbRange.string

-- Display: Width Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.width_type.display = function(value)
  return "Width Type: "..value
end

-- Dissect: Width Type
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.width_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.width_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.width_type.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.width_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.width_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction End Time

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_time = {}

-- Translate: Auction End Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_time.translate = function(auction_end_offset, stored_midnight_reference, stored_time)
  return (UInt64.new(stored_midnight_reference) + stored_time) * 1000000000 + auction_end_offset
end

-- Display: Auction End Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_time.display = function(auction_end_offset, stored_midnight_reference, stored_time)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_midnight_reference + stored_time + math.floor(auction_end_offset / 1000000000)
  local fraction = auction_end_offset % 1000000000

  local format = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Auction End Time: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Auction End Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_time.composite = function(buffer, offset, stored_midnight_reference, stored_time, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_offset.size
  local range = buffer(offset, length)
  local auction_end_offset = range:le_uint()
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_time.translate(auction_end_offset, stored_midnight_reference, stored_time)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_time.display(auction_end_offset, stored_midnight_reference, stored_time)
  parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_end_time, range, value, display)

  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.generated(stored_time, range, packet, parent)

  display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_offset.display(auction_end_offset)
  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_end_offset, range, auction_end_offset, display)

  return offset + length, value
end

-- Dissect: Auction End Time
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_time.dissect = function(buffer, offset, packet, parent)
  local stored_midnight_reference = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.midnight_reference.current
  local stored_time = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.current

  if stored_midnight_reference ~= nil and stored_time ~= nil then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_time.composite(buffer, offset, stored_midnight_reference, stored_time, packet, parent)
  end

  return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_offset.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Timestamp

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp = {}

-- Translate: Timestamp
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.translate = function(time_offset, stored_midnight_reference, stored_time)
  return (UInt64.new(stored_midnight_reference) + stored_time) * 1000000000 + time_offset
end

-- Display: Timestamp
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.display = function(time_offset, stored_midnight_reference, stored_time)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_midnight_reference + stored_time + math.floor(time_offset / 1000000000)
  local fraction = time_offset % 1000000000

  local format = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.composite = function(buffer, offset, stored_midnight_reference, stored_time, packet, parent)
  local length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size
  local range = buffer(offset, length)
  local time_offset = range:le_uint()
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.translate(time_offset, stored_midnight_reference, stored_time)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.display(time_offset, stored_midnight_reference, stored_time)
  parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.timestamp, range, value, display)

  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.generated(stored_time, range, packet, parent)

  display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.display(time_offset)
  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.time_offset, range, time_offset, display)

  return offset + length, value
end

-- Dissect: Timestamp
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect = function(buffer, offset, packet, parent)
  local stored_midnight_reference = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.midnight_reference.current
  local stored_time = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.current

  if stored_midnight_reference ~= nil and stored_time ~= nil then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.composite(buffer, offset, stored_midnight_reference, stored_time, packet, parent)
  end

  return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Cboe C1Options MulticastDepthOfBook Pitch 2.41.29
-----------------------------------------------------------------------

-- ***********************************************************************
-- Constituent Symbol Mapping Message: This message disseminates the minimum and maximum strike
-- prices of the strike price range used to calculate the Special Opening Quote (“SOQ”) on a
-- Volatility Settlement date

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.constituent_symbol_mapping_message = {}

-- Size: Constituent Symbol Mapping Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.constituent_symbol_mapping_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.feed_symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.osi_symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_condition.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.underlying.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.soq_identifier.size

-- Display: Constituent Symbol Mapping Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.constituent_symbol_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Constituent Symbol Mapping Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.constituent_symbol_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Feed Symbol: Printable ASCII
  index, feed_symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.feed_symbol.dissect(buffer, index, packet, parent)

  -- Osi Symbol: Printable ASCII
  index, osi_symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.osi_symbol.dissect(buffer, index, packet, parent)

  -- Symbol Condition: Alphanumeric
  index, symbol_condition = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_condition.dissect(buffer, index, packet, parent)

  -- Underlying: Printable ASCII
  index, underlying = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.underlying.dissect(buffer, index, packet, parent)

  -- Soq Identifier: Printable ASCII
  index, soq_identifier = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.soq_identifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Constituent Symbol Mapping Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.constituent_symbol_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.constituent_symbol_mapping_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.constituent_symbol_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.constituent_symbol_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.constituent_symbol_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Soq Strike Range Update Message: This message disseminates the minimum and maximum strike prices
-- of the strike price range used to calculate the Special Opening Quote (“SOQ”) on a Volatility
-- Settlement date

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.soq_strike_range_update_message = {}

-- Size: Soq Strike Range Update Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.soq_strike_range_update_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.soq_identifier.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.lower_strike_price.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.upper_strike_price.size

-- Display: Soq Strike Range Update Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.soq_strike_range_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Soq Strike Range Update Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.soq_strike_range_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Soq Identifier: Printable ASCII
  index, soq_identifier = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.soq_identifier.dissect(buffer, index, packet, parent)

  -- Lower Strike Price: Binary Long Price
  index, lower_strike_price = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.lower_strike_price.dissect(buffer, index, packet, parent)

  -- Upper Strike Price: Binary Long Price
  index, upper_strike_price = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.upper_strike_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Soq Strike Range Update Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.soq_strike_range_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.soq_strike_range_update_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.soq_strike_range_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.soq_strike_range_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.soq_strike_range_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Trade Message: Auction Cancel messages are used to disseminate the cancellation of an
-- earlier Auction Notification message as a result of a user cancelation of the original order, a
-- user modification request to change the price or increase the original order quantity, or a
-- fading of the NBBO.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_trade_message = {}

-- Size: Auction Trade Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_trade_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.contracts.size

-- Display: Auction Trade Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Trade Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_id.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.dissect(buffer, index, packet, parent)

  -- Contracts: Binary
  index, contracts = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.contracts.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Trade Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_trade_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Cancel Message: Auction Cancel messages are used to disseminate the cancellation of an
-- earlier Auction Notification message as a result of a user cancelation of the original order, a
-- user modification request to change the price or increase the original order quantity, or a
-- fading of the NBBO.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_cancel_message = {}

-- Size: Auction Cancel Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_cancel_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_id.size

-- Display: Auction Cancel Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Cancel Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Cancel Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_cancel_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Notification Message: Auction Notification messages are used to disseminate order details
-- of an auction. Auctions will be available for a defined period of time known as the exposure
-- period.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_message = {}

-- Size: Auction Notification Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_type.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.contracts.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.customer_indicator.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.participant_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.client_id.size

-- Display: Auction Notification Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Notification Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_id.dissect(buffer, index, packet, parent)

  -- Auction Notification Type: Alphanumeric
  index, auction_notification_type = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_type.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.dissect(buffer, index, packet, parent)

  -- Contracts: Binary
  index, contracts = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.contracts.dissect(buffer, index, packet, parent)

  -- Customer Indicator: Alphanumeric
  index, customer_indicator = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.customer_indicator.dissect(buffer, index, packet, parent)

  -- Participant Id: Alphanumeric
  index, participant_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.participant_id.dissect(buffer, index, packet, parent)

  -- Auction End Offset: Binary
  index, auction_end_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_end_time.dissect(buffer, index, packet, parent)

  -- Client Id: Alphanumeric
  index, client_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.client_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Notification Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_notification_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Summary Message: Auction Summary messages are used to disseminate the results of an
-- auction of a complex instrument. An Opening or Re-Opening Auction Summary message for each
-- complex instrument is sent at the conclusion of its Opening or Re-Opening auction and represents
-- Cboe opening price.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_summary_message = {}

-- Size: Auction Summary Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_summary_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_extended.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_opening_type.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.shares_contracts.size

-- Display: Auction Summary Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Summary Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Extended: Printable ASCII
  index, symbol_extended = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_extended.dissect(buffer, index, packet, parent)

  -- Auction Opening Type: Alphanumeric
  index, auction_opening_type = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_opening_type.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.dissect(buffer, index, packet, parent)

  -- Shares Contracts: Binary
  index, shares_contracts = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.shares_contracts.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Summary Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_summary_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Update Message: On the BYX Exchange, Auction Update messages will be sent out at a
-- randomized time between the start of an auction period and the end of the auction period minus 1
-- millisecond to inform participants that a Periodic Auction is taking place

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_update_message = {}

-- Size: Auction Update Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_update_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_extended.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_type.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reference_price.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.buy_contracts.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.sell_contracts.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.indicative_price.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_only_price.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.opening_condition.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_bid_price.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_offer_price.size

-- Display: Auction Update Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Update Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Extended: Printable ASCII
  index, symbol_extended = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_extended.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_type.dissect(buffer, index, packet, parent)

  -- Reference Price: Binary
  index, reference_price = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reference_price.dissect(buffer, index, packet, parent)

  -- Buy Contracts: Binary
  index, buy_contracts = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.buy_contracts.dissect(buffer, index, packet, parent)

  -- Sell Contracts: Binary
  index, sell_contracts = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.sell_contracts.dissect(buffer, index, packet, parent)

  -- Indicative Price: Binary Long Price
  index, indicative_price = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.indicative_price.dissect(buffer, index, packet, parent)

  -- Auction Only Price: Binary Long Price
  index, auction_only_price = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_only_price.dissect(buffer, index, packet, parent)

  -- Opening Condition: Alphanumeric
  index, opening_condition = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.opening_condition.dissect(buffer, index, packet, parent)

  -- Composite Market Bid Price: Binary Long Price
  index, composite_market_bid_price = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_bid_price.dissect(buffer, index, packet, parent)

  -- Composite Market Offer Price: Binary Long Price
  index, composite_market_offer_price = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.composite_market_offer_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Update Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.auction_update_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Width Update: The Width Update message is used to communicate opening quote width multiplier

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.width_update = {}

-- Size: Width Update
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.width_update.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.underlying.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.width_type.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.multiplier.size

-- Display: Width Update
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.width_update.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Width Update
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.width_update.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Underlying: Printable ASCII
  index, underlying = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.underlying.dissect(buffer, index, packet, parent)

  -- Width Type: Alphanumeric
  index, width_type = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.width_type.dissect(buffer, index, packet, parent)

  -- Multiplier: Multiplier
  index, multiplier = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.multiplier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Width Update
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.width_update.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.width_update, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.width_update.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.width_update.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.width_update.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Message: The Trading Status message is used to indicate the current trading status
-- of a complex instrument.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status_message = {}

-- Size: Trading Status Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_2.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_1.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.gth_trading_status.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.padding.size

-- Display: Trading Status Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol.dissect(buffer, index, packet, parent)

  -- Reserved 2: Reserved
  if show.padding then
    index, reserved_2 = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_2.size
  end

  -- Trading Status: Alphanumeric
  index, trading_status = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status.dissect(buffer, index, packet, parent)

  -- Reserved 1: Reserved
  if show.padding then
    index, reserved_1 = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reserved_1.size
  end

  -- Gth Trading Status: Alphanumeric
  index, gth_trading_status = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.gth_trading_status.dissect(buffer, index, packet, parent)

  -- Padding: Alphanumeric
  index, padding = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.padding.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Status Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.trading_status_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Mapping Message: A symbol mapping message is used to map the 6 character multicast feed
-- symbol field to an OSI symbol.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_mapping_message = {}

-- Size: Symbol Mapping Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_mapping_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.feed_symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.osi_symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_condition.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.underlying.size

-- Display: Symbol Mapping Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Mapping Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Feed Symbol: Printable ASCII
  index, feed_symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.feed_symbol.dissect(buffer, index, packet, parent)

  -- Osi Symbol: Printable ASCII
  index, osi_symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.osi_symbol.dissect(buffer, index, packet, parent)

  -- Symbol Condition: Alphanumeric
  index, symbol_condition = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_condition.dissect(buffer, index, packet, parent)

  -- Underlying: Printable ASCII
  index, underlying = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.underlying.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Mapping Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.symbol_mapping_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Session: The End of Session message is sent for each unit when the unit shuts down

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.end_of_session = {}

-- Size: End Of Session
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.end_of_session.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size

-- Display: End Of Session
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.end_of_session.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Session
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.end_of_session.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Session
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.end_of_session.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.end_of_session, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.end_of_session.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.end_of_session.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.end_of_session.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Break Message: The Trade Break message is sent whenever an execution on Cboe is broken.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_break_message = {}

-- Size: Trade Break Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_break_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.size

-- Display: Trade Break Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_break_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Break Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_break_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Break Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_break_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.trade_break_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_break_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_break_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_break_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Expanded Message: The Trade message provides information about executions of complex order
-- auctions on the Cboe complex book.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_expanded_message = {}

-- Size: Trade Expanded Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_expanded_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_extended.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_condition.size

-- Display: Trade Expanded Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_expanded_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Expanded Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_expanded_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity.dissect(buffer, index, packet, parent)

  -- Symbol Extended: Printable ASCII
  index, symbol_extended = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_extended.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Expanded Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_expanded_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.trade_expanded_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_expanded_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_expanded_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_expanded_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Short Message: The Trade message provides information about executions of non-displayed
-- orders on the Cboe book and routed executions to other trading centers.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_short_message = {}

-- Size: Trade Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_short_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity_short.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price_short.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_condition.size

-- Display: Trade Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity_short.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price_short.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.trade_short_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Long Message: The Trade message provides information about executions of complex order
-- auctions on the Cboe complex book.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_long_message = {}

-- Size: Trade Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_long_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_condition.size

-- Display: Trade Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.trade_long_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Delete Order Message: The Delete Order message is sent whenever an open order is completely
-- canceled. The Order Id refers to the Order Id of the original Add Order message.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.delete_order_message = {}

-- Size: Delete Order Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.delete_order_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.size

-- Display: Delete Order Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.delete_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.delete_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Order Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.delete_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.delete_order_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.delete_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.delete_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.delete_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Flags

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_flags = {}

-- Size: Modify Flags
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_flags.size = 1

-- Parse: Modify Flags
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_flags.parse = TvbRange.le_uint

-- Display: Modify Flags
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_flags.display = function(range, value, packet, parent)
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
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_flags.bits = function(range, value, packet, parent)

  -- Display: 1 Bit
  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.display, range, value)

  -- Priority: 1 Bit
  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.priority, range, value)

  -- Modify Reserved Flags: 6 Bit
  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.modify_reserved_flags, range, value)
end

-- Dissect: Modify Flags
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_flags.dissect = function(buffer, offset, packet, parent)
  local size = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_flags.size
  local range = buffer(offset, size)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_flags.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.modify_flags, range, display)

  if show.structs then
    cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Modify Order Short Message: The Modify Order message is sent whenever an open order is visibly
-- modified. The Order Id refers to the Order Id of the original Add Order message.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_order_short_message = {}

-- Size: Modify Order Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_order_short_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity_short.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price_short.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_flags.size

-- Display: Modify Order Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity_short.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price_short.dissect(buffer, index, packet, parent)

  -- Modify Flags: Struct of 3 fields
  index, modify_flags = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.modify_order_short_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Order Long Message: The Modify Order message is sent whenever an open order is visibly
-- modified. The Order Id refers to the Order Id of the original Add Order message.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_order_long_message = {}

-- Size: Modify Order Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_order_long_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_flags.size

-- Display: Modify Order Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_order_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_order_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.dissect(buffer, index, packet, parent)

  -- Modify Flags: Struct of 3 fields
  index, modify_flags = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_order_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.modify_order_long_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_order_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_order_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_order_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reduce Size Short Message: Reduce Size messages are sent when a visible order on the Cboe book is
-- partially reduced

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reduce_size_short_message = {}

-- Size: Reduce Size Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reduce_size_short_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.canceled_quantity_short.size

-- Display: Reduce Size Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reduce_size_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reduce Size Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reduce_size_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Canceled Quantity Short: Binary
  index, canceled_quantity_short = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.canceled_quantity_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reduce Size Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reduce_size_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.reduce_size_short_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reduce_size_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reduce_size_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reduce_size_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reduce Size Long Message: Reduce Size messages are sent when a visible order on the Cboe book is
-- partially reduced.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reduce_size_long_message = {}

-- Size: Reduce Size Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reduce_size_long_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.canceled_quantity.size

-- Display: Reduce Size Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reduce_size_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reduce Size Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reduce_size_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Canceled Quantity: Binary
  index, canceled_quantity = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.canceled_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reduce Size Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reduce_size_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.reduce_size_long_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reduce_size_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reduce_size_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reduce_size_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed At Price Size Message: Order Executed at Price/Size messages are sent when a
-- visible order on the Cboe book is executed in whole or in part at a different price than the
-- limit price on the original Add Order message or the limit order price in the latest Modify Order
-- message referencing the Order Id.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_executed_at_price_size_message = {}

-- Size: Order Executed At Price Size Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_executed_at_price_size_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.executed_quantity.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.remaining_quantity.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_condition.size

-- Display: Order Executed At Price Size Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_executed_at_price_size_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed At Price Size Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_executed_at_price_size_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Binary
  index, executed_quantity = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.executed_quantity.dissect(buffer, index, packet, parent)

  -- Remaining Quantity: Binary
  index, remaining_quantity = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.remaining_quantity.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed At Price Size Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_executed_at_price_size_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.order_executed_at_price_size_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_executed_at_price_size_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_executed_at_price_size_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_executed_at_price_size_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: Order Executed messages are sent when a visible order on the Cboe book is
-- executed in whole or in part

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_executed_message = {}

-- Size: Order Executed Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_executed_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.executed_quantity.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_condition.size

-- Display: Order Executed Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Binary
  index, executed_quantity = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.executed_quantity.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.order_executed_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Flags

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_flags = {}

-- Size: Add Flags
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_flags.size = 1

-- Parse: Add Flags
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_flags.parse = TvbRange.le_uint

-- Display: Add Flags
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Display flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Display"
  end
  -- Is Aon flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Aon"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Add Flags
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_flags.bits = function(range, value, packet, parent)

  -- Display: 1 Bit
  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.display, range, value)

  -- Reserved Bit 1: 1 Bit
  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.reserved_bit_1, range, value)

  -- Reserved Bit 2: 1 Bit
  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.reserved_bit_2, range, value)

  -- Aon: 1 Bit
  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.aon, range, value)

  -- Reserved Flags: 4 Bit
  tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.reserved_flags, range, value)
end

-- Dissect: Add Flags
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_flags.dissect = function(buffer, offset, packet, parent)
  local size = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_flags.size
  local range = buffer(offset, size)
  local value = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_flags.parse(range)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.add_flags, range, display)

  if show.structs then
    cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Add Order Expanded Message: An Add Order message represents a newly accepted visible order on the
-- Cboe book. Expanded version accommodates larger symbol sizes possible through the ISRA plan.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_expanded_message = {}

-- Size: Add Order Expanded Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_expanded_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_extended.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_flags.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.participant_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.customer_indicator.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.client_id.size

-- Display: Add Order Expanded Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_expanded_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Expanded Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_expanded_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity.dissect(buffer, index, packet, parent)

  -- Symbol Extended: Printable ASCII
  index, symbol_extended = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_extended.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.dissect(buffer, index, packet, parent)

  -- Add Flags: Struct of 5 fields
  index, add_flags = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_flags.dissect(buffer, index, packet, parent)

  -- Participant Id: Alphanumeric
  index, participant_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.participant_id.dissect(buffer, index, packet, parent)

  -- Customer Indicator: Alphanumeric
  index, customer_indicator = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.customer_indicator.dissect(buffer, index, packet, parent)

  -- Client Id: Alphanumeric
  index, client_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.client_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Expanded Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_expanded_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.add_order_expanded_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_expanded_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_expanded_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_expanded_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Short Message: An Add Order message represents a newly accepted visible order on the
-- Cboe book.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_short_message = {}

-- Size: Add Order Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_short_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity_short.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price_short.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_flags.size

-- Display: Add Order Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity_short.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price_short.dissect(buffer, index, packet, parent)

  -- Add Flags: Struct of 5 fields
  index, add_flags = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Short Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.add_order_short_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Long Message: An Add Order message represents a newly accepted visible order on the
-- Cboe book

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_long_message = {}

-- Size: Add Order Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_long_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_flags.size

-- Display: Add Order Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.quantity.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.price.dissect(buffer, index, packet, parent)

  -- Add Flags: Struct of 5 fields
  index, add_flags = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Long Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.add_order_long_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Transaction End: The Transaction End message indicates that a transaction indicated by a previous
-- Transaction Begin message has completed.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.transaction_end = {}

-- Size: Transaction End
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.transaction_end.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size

-- Display: Transaction End
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.transaction_end.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Transaction End
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.transaction_end.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Transaction End
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.transaction_end.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.transaction_end, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.transaction_end.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.transaction_end.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.transaction_end.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Transaction Begin: The Transaction Begin message indicates any subsequent messages, up to the
-- accompanying Transaction End message, are all part of the same transaction block.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.transaction_begin = {}

-- Size: Transaction Begin
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.transaction_begin.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size

-- Display: Transaction Begin
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.transaction_begin.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Transaction Begin
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.transaction_begin.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Transaction Begin
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.transaction_begin.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.transaction_begin, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.transaction_begin.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.transaction_begin.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.transaction_begin.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unit Clear Message: The Unit Clear message instructs feed recipients to clear all orders for the
-- Cboe book in the unit specified in the Sequenced Unit Header

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.unit_clear_message = {}

-- Size: Unit Clear Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.unit_clear_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size

-- Display: Unit Clear Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.unit_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Clear Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.unit_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Clear Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.unit_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.unit_clear_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.unit_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.unit_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.unit_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Message: A Time message is immediately generated and sent when there is a PITCH event for a
-- given clock second

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_message = {}

-- Size: Time Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.epoch_time.size

-- Display: Time Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary
  index, time = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.dissect(buffer, index, packet, parent)

  -- Store Time Value
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.current = time

  if not packet.visited then
    cboe_c1options_multicastdepthofbook_pitch_v2_41_29.conversation.current.time.last = time
  end

  -- Epoch Time: Binary
  index, epoch_time = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.epoch_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Time Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.time_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Reference Message: The Time Reference message is used to provide a midnight reference point
-- for recipients of the feed.

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_reference_message = {}

-- Size: Time Reference Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_reference_message.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.midnight_reference.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_offset.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_date.size

-- Display: Time Reference Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_reference_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Reference Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_reference_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Midnight Reference: Binary
  index, midnight_reference = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.midnight_reference.dissect(buffer, index, packet, parent)

  -- Store Midnight Reference Value
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.midnight_reference.current = midnight_reference

  if not packet.visited then
    cboe_c1options_multicastdepthofbook_pitch_v2_41_29.conversation.current.midnight_reference.last = midnight_reference
  end

  -- Time: Binary
  index, time = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.dissect(buffer, index, packet, parent)

  -- Store Time Value
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.current = time

  if not packet.visited then
    cboe_c1options_multicastdepthofbook_pitch_v2_41_29.conversation.current.time.last = time
  end

  -- Time Offset: Binary
  index, time_offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Binary Date
  index, trade_date = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Time Reference Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_reference_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.time_reference_message, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_reference_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_reference_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_reference_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.payload = {}

-- Dissect: Payload
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Time Reference Message
  if message_type == 0xB1 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_reference_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Time Message
  if message_type == 0x20 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Unit Clear Message
  if message_type == 0x97 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.unit_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Transaction Begin
  if message_type == 0xBC then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.transaction_begin.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Transaction End
  if message_type == 0xBD then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.transaction_end.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Long Message
  if message_type == 0x21 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Short Message
  if message_type == 0x22 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Expanded Message
  if message_type == 0x2F then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.add_order_expanded_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Executed Message
  if message_type == 0x23 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_executed_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Executed At Price Size Message
  if message_type == 0x24 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.order_executed_at_price_size_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reduce Size Long Message
  if message_type == 0x25 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reduce_size_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reduce Size Short Message
  if message_type == 0x26 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.reduce_size_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Order Long Message
  if message_type == 0x27 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_order_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Order Short Message
  if message_type == 0x28 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.modify_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Delete Order Message
  if message_type == 0x29 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.delete_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Long Message
  if message_type == 0x2A then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Short Message
  if message_type == 0x2B then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Expanded Message
  if message_type == 0x30 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_expanded_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Break Message
  if message_type == 0x2C then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trade_break_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect End Of Session
  if message_type == 0x2D then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.end_of_session.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Symbol Mapping Message
  if message_type == 0x2E then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.symbol_mapping_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trading Status Message
  if message_type == 0x31 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.trading_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Width Update
  if message_type == 0xD2 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.width_update.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Update Message
  if message_type == 0xD1 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Summary Message
  if message_type == 0x96 then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_summary_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Notification Message
  if message_type == 0xAD then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_notification_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Cancel Message
  if message_type == 0xAE then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_cancel_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Trade Message
  if message_type == 0xAF then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.auction_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Soq Strike Range Update Message
  if message_type == 0x9D then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.soq_strike_range_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Constituent Symbol Mapping Message
  if message_type == 0x9E then
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.constituent_symbol_mapping_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_header = {}

-- Size: Message Header
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_header.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_length.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_type.size

-- Display: Message Header
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 30 values
  index, message_type = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.message_header, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message = {}

-- Read runtime size of: Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and cboe_c1options_multicastdepthofbook_pitch_v2_41_29.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.message_sequence_number, UInt64.new(cboe_c1options_multicastdepthofbook_pitch_v2_41_29.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 30 branches
  index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.message, buffer(offset, 0))
    local current = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.heartbeat = {}

-- Display: Heartbeat
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.messages = {}

-- Dispatch: Messages
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.messages.dispatch = {
  [0] = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.heartbeat.dissect,
}

-- Dissect: Messages
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.packet_header = {}

-- Size: Packet Header
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.packet_header.size =
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.length.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_count.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.unit.size + 
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.sequence.size

-- Display: Packet Header
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.unit.dissect(buffer, index, packet, parent)

  -- Sequence: 4 Byte Unsigned Fixed Width Integer
  index, sequence = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.sequence.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.packet_sequence = sequence

  return index
end

-- Dissect: Packet Header
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.fields.packet_header, buffer(offset, 0))
    local index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Udp Packet

cboe_c1options_multicastdepthofbook_pitch_v2_41_29.packet = {}

-- Verify required size of Udp packet
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_c1options_multicastdepthofbook_pitch_v2_41_29.packet_header.size
end

-- Dissect Packet
cboe_c1options_multicastdepthofbook_pitch_v2_41_29.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.conversation.data(packet)
  if not packet.visited then
    data.midnight_reference.frames[packet.number] = data.midnight_reference.last
    data.time.frames[packet.number] = data.time.last
    data.time.frames[packet.number] = data.time.last
  end
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.midnight_reference.current = data.midnight_reference.frames[packet.number]
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.current = data.time.frames[packet.number]
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.current = data.time.frames[packet.number]
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_c1options_multicastdepthofbook_pitch_v2_41_29.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.init()
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.midnight_reference.current = nil
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.time.current = nil
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.conversation.current = nil
  cboe_c1options_multicastdepthofbook_pitch_v2_41_29.conversation.flows = {}
end

-- Dissector for Cboe C1Options MulticastDepthOfBook Pitch 2.41.29
function omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29, buffer(), omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.description, "("..buffer:len().." Bytes)")
  return cboe_c1options_multicastdepthofbook_pitch_v2_41_29.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe C1Options MulticastDepthOfBook Pitch 2.41.29 (Udp)
local function omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_c1options_multicastdepthofbook_pitch_v2_41_29.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29
  omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe C1Options MulticastDepthOfBook Pitch 2.41.29
omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29:register_heuristic("udp", omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29_udp_heuristic)

-- Register Cboe C1Options MulticastDepthOfBook Pitch 2.41.29 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cboe_c1options_multicastdepthofbook_pitch_v2_41_29)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 2.41.29
--   Date: Wednesday, April 20, 2022
--   Specification: US Equities Options Multicast PITCH Specification.pdf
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
