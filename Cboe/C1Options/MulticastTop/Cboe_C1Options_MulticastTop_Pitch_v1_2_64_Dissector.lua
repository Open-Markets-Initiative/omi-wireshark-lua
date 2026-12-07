-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe C1Options MulticastTop Pitch 1.2.64 Protocol
local omi_cboe_c1options_multicasttop_pitch_v1_2_64 = Proto("Omi.Cboe.C1Options.MulticastTop.Pitch.v1.2.64", "Cboe C1Options MulticastTop Pitch 1.2.64")

-- Protocol table
local cboe_c1options_multicasttop_pitch_v1_2_64 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe C1Options MulticastTop Pitch 1.2.64 Fields
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.aon = ProtoField.new("Aon", "cboe.c1options.multicasttop.pitch.v1.2.64.aon", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "0 = Price level is a firm quote, 1 = Price Level is AON (All or None).")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.ask_customer_quantity_long = ProtoField.new("Ask Customer Quantity Long", "cboe.c1options.multicasttop.pitch.v1.2.64.askcustomerquantitylong", ftypes.UINT32, nil, nil, nil, "Number of customer contracts on the inside ask. A zero value denotes there are no customer contracts at the inside price. If Customer bit is set, this will be the number of customer contracts on the inside ask considering only customer firm quotes. Will always be zero for C2.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.ask_customer_quantity_short = ProtoField.new("Ask Customer Quantity Short", "cboe.c1options.multicasttop.pitch.v1.2.64.askcustomerquantityshort", ftypes.UINT16, nil, nil, nil, "Number of customer contracts on the inside ask. A zero value denotes there are no customer contracts at the inside price. If Customer bit is set, this will be the number of customer contracts on the inside ask considering only customer firm quotes. Will always be zero for C2.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.ask_price_long = ProtoField.new("Ask Price Long", "cboe.c1options.multicasttop.pitch.v1.2.64.askpricelong", ftypes.DOUBLE, nil, nil, nil, "Ask Price.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.ask_price_short = ProtoField.new("Ask Price Short", "cboe.c1options.multicasttop.pitch.v1.2.64.askpriceshort", ftypes.DOUBLE, nil, nil, nil, "Ask Price.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.ask_quantity_long = ProtoField.new("Ask Quantity Long", "cboe.c1options.multicasttop.pitch.v1.2.64.askquantitylong", ftypes.UINT32, nil, nil, nil, "Total number of contracts on the inside ask (customer and non-customer). A zero value indicates there is no ask. If Customer bit is set, this will be zero.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.ask_quantity_short = ProtoField.new("Ask Quantity Short", "cboe.c1options.multicasttop.pitch.v1.2.64.askquantityshort", ftypes.UINT16, nil, nil, nil, "Total number of contracts on the inside ask (customer and non-customer). A zero value indicates there is no ask. If Customer bit is set, this will be zero.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.auction_only_price = ProtoField.new("Auction Only Price", "cboe.c1options.multicasttop.pitch.v1.2.64.auctiononlyprice", ftypes.DOUBLE, nil, nil, nil, "Uncollared VMIM price computed on the queuing book only.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.auction_type = ProtoField.new("Auction Type", "cboe.c1options.multicasttop.pitch.v1.2.64.auctiontype", ftypes.STRING, nil, nil, nil, "G = GTH Opening (C1 Only), O = RTH Opening (C1 Only), H = Halt Re-Opening, V = Volatility Opening.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.bid_customer_quantity_long = ProtoField.new("Bid Customer Quantity Long", "cboe.c1options.multicasttop.pitch.v1.2.64.bidcustomerquantitylong", ftypes.UINT32, nil, nil, nil, "Number of customer contracts on the inside bid. A zero value denotes there are no customer contracts at the inside price. If Customer bit is set, this will be the number of customer contracts on the inside bid considering only customer firm quotes. Will always be zero for C2.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.bid_customer_quantity_short = ProtoField.new("Bid Customer Quantity Short", "cboe.c1options.multicasttop.pitch.v1.2.64.bidcustomerquantityshort", ftypes.UINT16, nil, nil, nil, "Number of customer contracts on the inside bid. A zero value denotes there are no customer contracts at the inside price. If Customer bit is set, this will be the number of customer contracts on the inside bid considering only customer firm quotes. Will always be zero for C2.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.bid_price_long = ProtoField.new("Bid Price Long", "cboe.c1options.multicasttop.pitch.v1.2.64.bidpricelong", ftypes.DOUBLE, nil, nil, nil, "Bid Price.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.bid_price_short = ProtoField.new("Bid Price Short", "cboe.c1options.multicasttop.pitch.v1.2.64.bidpriceshort", ftypes.DOUBLE, nil, nil, nil, "Bid Price.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.bid_quantity_long = ProtoField.new("Bid Quantity Long", "cboe.c1options.multicasttop.pitch.v1.2.64.bidquantitylong", ftypes.UINT32, nil, nil, nil, "Total number of contracts on the inside bid (customer and non-customer). A zero value indicates there is no bid. If Customer bit is set, this will be zero.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.bid_quantity_short = ProtoField.new("Bid Quantity Short", "cboe.c1options.multicasttop.pitch.v1.2.64.bidquantityshort", ftypes.UINT16, nil, nil, nil, "Total number of contracts on the inside bid (customer and non-customer). A zero value indicates there is no bid. If Customer bit is set, this will be zero.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.bit_fields = ProtoField.new("Bit Fields", "cboe.c1options.multicasttop.pitch.v1.2.64.bitfields", ftypes.STRING, nil, nil, nil, "Bit field used in Single Side Update Expanded and Two Side Update Expanded messages. Bit 3 indicates AON (All or None) price level; Bit 4 (C1 Only) indicates the price level is specifically for firm customer quotes.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.buy_contracts = ProtoField.new("Buy Contracts", "cboe.c1options.multicasttop.pitch.v1.2.64.buycontracts", ftypes.UINT32, nil, nil, nil, "Cumulative Buy contracts at the Reference Price and above.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.composite_market_bid_price = ProtoField.new("Composite Market Bid Price", "cboe.c1options.multicasttop.pitch.v1.2.64.compositemarketbidprice", ftypes.DOUBLE, nil, nil, nil, "Bid Price of the prevailing Composite Market.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.composite_market_offer_price = ProtoField.new("Composite Market Offer Price", "cboe.c1options.multicasttop.pitch.v1.2.64.compositemarketofferprice", ftypes.DOUBLE, nil, nil, nil, "Offer Price of the prevailing Composite Market.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.customer = ProtoField.new("Customer", "cboe.c1options.multicasttop.pitch.v1.2.64.customer", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "C1 Only. 0 = Not customer specific, 1 = Price Level is specifically for firm customer quotes.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.customer_quantity_long = ProtoField.new("Customer Quantity Long", "cboe.c1options.multicasttop.pitch.v1.2.64.customerquantitylong", ftypes.UINT32, nil, nil, nil, "Number of customer contracts on the inside book. A zero value denotes that there are no customer contracts at the inside price. If Customer bit is set, this will be the number of customer contracts on the inside book considering only customer firm quotes. Will always be zero for C2.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.customer_quantity_short = ProtoField.new("Customer Quantity Short", "cboe.c1options.multicasttop.pitch.v1.2.64.customerquantityshort", ftypes.UINT16, nil, nil, nil, "Number of customer contracts on the inside book. A zero value denotes that there are no customer contracts at the inside price. If Customer bit is set, this will be the number of customer contracts on the inside book considering only customer firm quotes. Will always be zero for C2.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.epoch_time_utc = ProtoField.new("Epoch Time", "cboe.c1options.multicasttop.pitch.v1.2.64.epochtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "C1 Options Only. Number of whole seconds since the Epoch (midnight January 1, 1970 UTC).")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.epoch_time = ProtoField.new("Epoch Time", "cboe.c1options.multicasttop.pitch.v1.2.64.epochtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "C1 Options Only. Number of whole seconds since the Epoch (midnight January 1, 1970 UTC).")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.execution_id = ProtoField.new("Execution Id", "cboe.c1options.multicasttop.pitch.v1.2.64.executionid", ftypes.UINT64, nil, nil, nil, "Cboe generated day-unique execution identifier of this trade. Execution Id is also referenced in the Trade Break message.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.expanded_symbol = ProtoField.new("Expanded Symbol", "cboe.c1options.multicasttop.pitch.v1.2.64.expandedsymbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.feed_symbol = ProtoField.new("Feed Symbol", "cboe.c1options.multicasttop.pitch.v1.2.64.feedsymbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.gth_trading_status = ProtoField.new("Gth Trading Status", "cboe.c1options.multicasttop.pitch.v1.2.64.gthtradingstatus", ftypes.STRING, nil, nil, nil, "C1 Only. H = Halted, Q = Quote-Only, R = Opening Rotation, T = Trading.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.indicative_price = ProtoField.new("Indicative Price", "cboe.c1options.multicasttop.pitch.v1.2.64.indicativeprice", ftypes.DOUBLE, nil, nil, nil, "Collared VMIM price computed on the combined queueing book and the continuous book. Equal to Reference Price for options that do not have a GTH trading session.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.length = ProtoField.new("Length", "cboe.c1options.multicasttop.pitch.v1.2.64.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.lower_strike_price = ProtoField.new("Lower Strike Price", "cboe.c1options.multicasttop.pitch.v1.2.64.lowerstrikeprice", ftypes.DOUBLE, nil, nil, nil, "SOQ lower strike price.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.message_count = ProtoField.new("Message Count", "cboe.c1options.multicasttop.pitch.v1.2.64.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.message_length = ProtoField.new("Message Length", "cboe.c1options.multicasttop.pitch.v1.2.64.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.message_type = ProtoField.new("Message Type", "cboe.c1options.multicasttop.pitch.v1.2.64.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.midnight_reference_utc = ProtoField.new("Midnight Reference", "cboe.c1options.multicasttop.pitch.v1.2.64.midnightreference.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Midnight Eastern time reference time for subsequent Time messages, expressed as number of whole seconds since the Epoch (midnight January 1, 1970 UTC).")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.midnight_reference = ProtoField.new("Midnight Reference", "cboe.c1options.multicasttop.pitch.v1.2.64.midnightreference", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Midnight Eastern time reference time for subsequent Time messages, expressed as number of whole seconds since the Epoch (midnight January 1, 1970 UTC).")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.multiplier = ProtoField.new("Multiplier", "cboe.c1options.multicasttop.pitch.v1.2.64.multiplier", ftypes.DOUBLE, nil, nil, nil, "Width multiplier.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.opening_condition = ProtoField.new("Opening Condition", "cboe.c1options.multicasttop.pitch.v1.2.64.openingcondition", ftypes.STRING, nil, nil, nil, "O = Would open, Q = Need quote to open, B = Need more buyers (C1 Only), S = Need more sellers (C1 Only), C = Crossed Composite Market.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.osi_symbol = ProtoField.new("Osi Symbol", "cboe.c1options.multicasttop.pitch.v1.2.64.osisymbol", ftypes.STRING, nil, nil, nil, "OSI Symbol.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.price_long = ProtoField.new("Price Long", "cboe.c1options.multicasttop.pitch.v1.2.64.pricelong", ftypes.DOUBLE, nil, nil, nil, "Price.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.price_short = ProtoField.new("Price Short", "cboe.c1options.multicasttop.pitch.v1.2.64.priceshort", ftypes.DOUBLE, nil, nil, nil, "Price.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.quantity_long = ProtoField.new("Quantity Long", "cboe.c1options.multicasttop.pitch.v1.2.64.quantitylong", ftypes.UINT32, nil, nil, nil, "Total number of contracts on the inside book (customer and non-customer). If Customer bit is set, this will be zero.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.quantity_short = ProtoField.new("Quantity Short", "cboe.c1options.multicasttop.pitch.v1.2.64.quantityshort", ftypes.UINT16, nil, nil, nil, "Total number of contracts on the inside book (customer and non-customer). If Customer bit is set, this will be zero.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.reference_price = ProtoField.new("Reference Price", "cboe.c1options.multicasttop.pitch.v1.2.64.referenceprice", ftypes.DOUBLE, nil, nil, nil, "Collared VMIM price computed on the queuing book only.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.reserved_1 = ProtoField.new("Reserved 1", "cboe.c1options.multicasttop.pitch.v1.2.64.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.reserved_2 = ProtoField.new("Reserved 2", "cboe.c1options.multicasttop.pitch.v1.2.64.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.reserved_high = ProtoField.new("Reserved High", "cboe.c1options.multicasttop.pitch.v1.2.64.reservedhigh", ftypes.UINT8, nil, base.DEC, 0xE0, "Bits 5-7 Reserved.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.reserved_low = ProtoField.new("Reserved Low", "cboe.c1options.multicasttop.pitch.v1.2.64.reservedlow", ftypes.UINT8, nil, base.DEC, 0x07, "Bits 0-2 Reserved.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "cboe.c1options.multicasttop.pitch.v1.2.64.secondreserved1", ftypes.BYTES, nil, nil, nil, "Reserved.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.sell_contracts = ProtoField.new("Sell Contracts", "cboe.c1options.multicasttop.pitch.v1.2.64.sellcontracts", ftypes.UINT32, nil, nil, nil, "Cumulative Sell contracts at the Reference Price and below.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.sequence = ProtoField.new("Sequence", "cboe.c1options.multicasttop.pitch.v1.2.64.sequence", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.side = ProtoField.new("Side", "cboe.c1options.multicasttop.pitch.v1.2.64.side", ftypes.STRING, nil, nil, nil, "B = Bid Side, S = Ask Side.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.soq_identifier = ProtoField.new("Soq Identifier", "cboe.c1options.multicasttop.pitch.v1.2.64.soqidentifier", ftypes.STRING, nil, nil, nil, "Dissemination symbol of the final SOQ right padded with spaces.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.symbol = ProtoField.new("Symbol", "cboe.c1options.multicasttop.pitch.v1.2.64.symbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.symbol_condition = ProtoField.new("Symbol Condition", "cboe.c1options.multicasttop.pitch.v1.2.64.symbolcondition", ftypes.STRING, nil, nil, nil, "N = Normal, C = Closing Only.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.symbol_id = ProtoField.new("Symbol Id", "cboe.c1options.multicasttop.pitch.v1.2.64.symbolid", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.time = ProtoField.new("Time", "cboe.c1options.multicasttop.pitch.v1.2.64.time", ftypes.UINT32, nil, nil, nil, "Number of whole seconds elapsed since the start of the current Eastern Time calendar day, derived by converting the current Eastern wall clock time (HH:MM:SS) to seconds.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.time_offset = ProtoField.new("Time Offset", "cboe.c1options.multicasttop.pitch.v1.2.64.timeoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last unit timestamp.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.total_volume = ProtoField.new("Total Volume", "cboe.c1options.multicasttop.pitch.v1.2.64.totalvolume", ftypes.UINT32, nil, nil, nil, "Total number of contracts traded on the current trading session (may decrease if the Trade Condition field indicates a canceled trade).")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.trade_condition = ProtoField.new("Trade Condition", "cboe.c1options.multicasttop.pitch.v1.2.64.tradecondition", ftypes.STRING, nil, nil, nil, "See Options Trade Condition Codes for details.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.trade_date = ProtoField.new("Trade Date", "cboe.c1options.multicasttop.pitch.v1.2.64.tradedate", ftypes.UINT32, nil, nil, nil, "Current Trade Date.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.trading_status = ProtoField.new("Trading Status", "cboe.c1options.multicasttop.pitch.v1.2.64.tradingstatus", ftypes.STRING, nil, nil, nil, "H = Halted, L = Curb Trading (C1 Only), Q = Quote-Only, R = Opening Rotation, T = RTH Trading.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.underlying = ProtoField.new("Underlying", "cboe.c1options.multicasttop.pitch.v1.2.64.underlying", ftypes.STRING, nil, nil, nil, "Symbol of underlying equity right padded with spaces.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.unit = ProtoField.new("Unit", "cboe.c1options.multicasttop.pitch.v1.2.64.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.upper_strike_price = ProtoField.new("Upper Strike Price", "cboe.c1options.multicasttop.pitch.v1.2.64.upperstrikeprice", ftypes.DOUBLE, nil, nil, nil, "SOQ upper strike price.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.width_type = ProtoField.new("Width Type", "cboe.c1options.multicasttop.pitch.v1.2.64.widthtype", ftypes.STRING, nil, nil, nil, "Q = Max Quote Width (effective 12/07/26), R = Regular, V = Volatility.")

-- Cboe C1Options MulticastTop Pitch 1.2.64 Framing
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.message = ProtoField.new("Message", "cboe.c1options.multicasttop.pitch.v1.2.64.message", ftypes.STRING)
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.message_header = ProtoField.new("Message Header", "cboe.c1options.multicasttop.pitch.v1.2.64.messageheader", ftypes.STRING)
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.packet = ProtoField.new("Packet", "cboe.c1options.multicasttop.pitch.v1.2.64.packet", ftypes.STRING, nil, nil, nil, "Pitch Udp Packet")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.packet_header = ProtoField.new("Packet Header", "cboe.c1options.multicasttop.pitch.v1.2.64.packetheader", ftypes.STRING)

-- Cboe C1Options MulticastTop 1.2.64 Application Messages
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.auction_summary_message = ProtoField.new("Auction Summary Message", "cboe.c1options.multicasttop.pitch.v1.2.64.auctionsummarymessage", ftypes.STRING, nil, nil, nil, "Auction Summary messages are used to disseminate the results of an auction. An Opening or Re-Opening Auction Summary message for each symbol is sent at the conclusion of its Opening or Re-Opening auction and represents the Cboe opening price.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.constituent_symbol_mapping_message = ProtoField.new("Constituent Symbol Mapping Message", "cboe.c1options.multicasttop.pitch.v1.2.64.constituentsymbolmappingmessage", ftypes.STRING, nil, nil, nil, "C1 Options Only. The Constituent Symbol Mapping message is used to communicate which options series (if any) are Constituent Series in a Volatility Settlement Special Opening Quote (SOQ). The message is identical to the Symbol Mapping message with the addition of the SOQ Identifier field, which is set to the CSMi symbol on which the final settlement SOQ value is disseminated. The Constituent Symbol Mapping message is sent as an unsequenced message with one message sent for each Constituent Series in a continuous loop as bandwidth allows.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.end_of_session_message = ProtoField.new("End Of Session Message", "cboe.c1options.multicasttop.pitch.v1.2.64.endofsessionmessage", ftypes.STRING, nil, nil, nil, "The End of Session message is sent for each unit when the unit shuts down. No more sequenced messages will be delivered for this unit, but heartbeats from the unit may be received.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.options_auction_update_message = ProtoField.new("Options Auction Update Message", "cboe.c1options.multicasttop.pitch.v1.2.64.optionsauctionupdatemessage", ftypes.STRING, nil, nil, nil, "Options Auction Update messages are used to disseminate price and size information and Composite Market bid and offer prices during Opening and Re-Opening (halt) auctions. The Auction Update messages are sent every five seconds during an opening period.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.single_side_update_expanded_long_message = ProtoField.new("Single Side Update Expanded Long Message", "cboe.c1options.multicasttop.pitch.v1.2.64.singlesideupdateexpandedlongmessage", ftypes.STRING, nil, nil, nil, "Single Side Update Expanded (Long) message is used when the Price cannot be represented by a Binary Short Price or the Quantity cannot be represented by an unsigned 16-bit integer.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.single_side_update_expanded_short_message = ProtoField.new("Single Side Update Expanded Short Message", "cboe.c1options.multicasttop.pitch.v1.2.64.singlesideupdateexpandedshortmessage", ftypes.STRING, nil, nil, nil, "Single Side Update messages provide an updated price and size for a single side of a Symbol. The side is denoted by the Side field. One Single Side Update message may reflect one or more updates to the inside book that were processed at the same time, but will only be done so in a way that can be arbitrated between A/B feeds. The Single Side Update Expanded (Short) message is used whenever possible.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.soq_strike_range_update_message = ProtoField.new("Soq Strike Range Update Message", "cboe.c1options.multicasttop.pitch.v1.2.64.soqstrikerangeupdatemessage", ftypes.STRING, nil, nil, nil, "C1 Options Only. The SOQ Strike Range Update message is only available on the C1 Exchange. This message disseminates the minimum and maximum strike prices of the price range used to calculate the Special Opening Quote (SOQ) on a Volatility Settlement date. In the event that multiple distinct SOQ calculations occur on the same day, the applicable SOQ is differentiated by the SOQ Identifier field, which is set to the CSMi symbol on which the final settlement SOQ value is disseminated.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.symbol_mapping_message = ProtoField.new("Symbol Mapping Message", "cboe.c1options.multicasttop.pitch.v1.2.64.symbolmappingmessage", ftypes.STRING, nil, nil, nil, "A Symbol Mapping message is sent as an unsequenced message. One unsequenced Symbol Mapping message for each Symbol is sent in a continuous loop as bandwidth allows.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.time_message = ProtoField.new("Time Message", "cboe.c1options.multicasttop.pitch.v1.2.64.timemessage", ftypes.STRING, nil, nil, nil, "A Time message is immediately generated and sent when there is a Top event for a given clock second. If there is no Top event for a given clock second, then no Time message is sent for that second. All subsequent time offset fields for the same unit will use the new Time value as the base until another Time message is received for the same unit. The Time field is the number of seconds relative to midnight Eastern Time, which is provided in the Time Reference message. On C1 only, the Time message will also include the Epoch Time field, which is the current time represented as the number of whole seconds since the Epoch (midnight January 1, 1970).")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.time_reference_message = ProtoField.new("Time Reference Message", "cboe.c1options.multicasttop.pitch.v1.2.64.timereferencemessage", ftypes.STRING, nil, nil, nil, "C1 Options Only. The Time Reference message is used to provide a midnight reference point for recipients of the feed. It is sent whenever the system starts up and when the system crosses a midnight boundary. All subsequent Time messages for the same unit will use the last Midnight Reference until another Time Reference message is received for that unit. The Time Reference message includes the Trade Date, so most other sequenced messages will not include that information. Time Reference messages will be included in a spin response.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.top_trade_message = ProtoField.new("Top Trade Message", "cboe.c1options.multicasttop.pitch.v1.2.64.toptrademessage", ftypes.STRING, nil, nil, nil, "The Top Trade message provides information about executions of orders on the book. Top Trade messages are necessary to calculate execution-based data. Top Trade messages do not alter the book. One or more Single Side Update Expanded or Two Side Update Expanded messages will follow a Top Trade message to reflect the updated book. The Top Trade message sends the trade price, trade quantity, execution id, and trade condition of a trade as well as the cumulative volume for the trading session. The Trade Condition value of X (Trade Break) is sent whenever an execution is broken. Trade breaks will contain the Symbol, Quantity, Price, and Execution Id of the original trade.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.trading_status_message = ProtoField.new("Trading Status Message", "cboe.c1options.multicasttop.pitch.v1.2.64.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "The Trading Status message is used to indicate the current trading status of an options contract. A Trading Status message will be sent whenever a security's trading status changes. The Trading Status field will be used to represent the status of the RTH (9:30 a.m. ET - 4:15 p.m. ET) and Curb sessions. The GTH Trading Status field will be used to represent the status of series that trade during the GTH session. The GTH session runs from 8:15 p.m. to 9:25 a.m. ET for GTH-eligible Products (C1 only).")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.two_side_update_expanded_long_message = ProtoField.new("Two Side Update Expanded Long Message", "cboe.c1options.multicasttop.pitch.v1.2.64.twosideupdateexpandedlongmessage", ftypes.STRING, nil, nil, nil, "Two Side Update Expanded (Long) message is used when the Price cannot be represented by a Binary Short Price or the Quantity cannot be represented by an unsigned 16-bit integer.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.two_side_update_expanded_short_message = ProtoField.new("Two Side Update Expanded Short Message", "cboe.c1options.multicasttop.pitch.v1.2.64.twosideupdateexpandedshortmessage", ftypes.STRING, nil, nil, nil, "Two Side Update messages provide an updated price and size for both sides of a Symbol. One Two Side Update message may reflect one or more updates to the inside book that were processed at the same time, but will only be done so in a way that can be arbitrated between A/B feeds. The Two Side Update Expanded (Short) message is used whenever possible.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.unit_clear_message = ProtoField.new("Unit Clear Message", "cboe.c1options.multicasttop.pitch.v1.2.64.unitclearmessage", ftypes.STRING, nil, nil, nil, "The Unit Clear message instructs feed recipients to clear all market snapshots for the book in the unit specified in the Sequenced Unit Header. This message will be sent at startup each day. It would also be distributed in certain recovery events such as a data center fail-over.")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.width_update_message = ProtoField.new("Width Update Message", "cboe.c1options.multicasttop.pitch.v1.2.64.widthupdatemessage", ftypes.STRING, nil, nil, nil, "The Width Update message is used to communicate the quote width multiplier for opening collars and for maximum quote width requirements. This message is sent whenever the exchange changes the multiplier intraday on a per-underlying basis.")

-- Cboe C1Options MulticastTop Pitch 1.2.64 Generated Fields
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.message_index = ProtoField.new("Message Index", "cboe.c1options.multicasttop.pitch.v1.2.64.messageindex", ftypes.UINT16)
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cboe.c1options.multicasttop.pitch.v1.2.64.messagesequencenumber", ftypes.UINT64)
omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.timestamp = ProtoField.new("Timestamp", "cboe.c1options.multicasttop.pitch.v1.2.64.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Cboe C1Options MulticastTop Pitch 1.2.64 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 },
  { 4, "DateTime America/New York", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_c1options_multicasttop_pitch_v1_2_64.timestamp_format = 3

-- Offset of the source's zone from utc in seconds, as the reader states it
cboe_c1options_multicasttop_pitch_v1_2_64.zone_offset = 0


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe C1Options MulticastTop Pitch 1.2.64 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Cboe C1Options MulticastTop Pitch 1.2.64 Show Options
omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)
omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.zone_offset = Pref.string("America/New York Utc Offset", "", "Offset of America/New York from Utc, as +HH:MM. This protocol names that zone and not its offset: stated here, a time kept on its clock reads as an instant, and an instant reads on its clock")

-- Handle changed preferences
function omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.show_application_messages then
    show.application_messages = omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.show_headers then
    show.headers = omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.show_headers
  end
  if show.padding ~= omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.show_padding then
    show.padding = omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.show_padding
  end
  if show.structs ~= omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.show_structs then
    show.structs = omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.show_indexes then
    show.indexes = omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.show_indexes
  end
  if show.sequences ~= omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.show_sequences then
    show.sequences = omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.show_sequences
  end
  if cboe_c1options_multicasttop_pitch_v1_2_64.timestamp_format ~= omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.timestamp_format then
    cboe_c1options_multicasttop_pitch_v1_2_64.timestamp_format = omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.timestamp_format
  end
  local sign, hours, minutes = string.match(omi_cboe_c1options_multicasttop_pitch_v1_2_64.prefs.zone_offset, "^%s*([+-]?)(%d%d?):?(%d?%d?)%s*$")

  cboe_c1options_multicasttop_pitch_v1_2_64.zone_offset = 0

  if hours then
    cboe_c1options_multicasttop_pitch_v1_2_64.zone_offset = tonumber(hours) * 3600 + (tonumber(minutes) or 0) * 60
  end

  if sign == "-" then
    cboe_c1options_multicasttop_pitch_v1_2_64.zone_offset = -cboe_c1options_multicasttop_pitch_v1_2_64.zone_offset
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
cboe_c1options_multicasttop_pitch_v1_2_64.conversation = {}
cboe_c1options_multicasttop_pitch_v1_2_64.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
cboe_c1options_multicasttop_pitch_v1_2_64.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
cboe_c1options_multicasttop_pitch_v1_2_64.conversation.data = function(packet)
  local key = cboe_c1options_multicasttop_pitch_v1_2_64.conversation.key(packet)
  local data = cboe_c1options_multicasttop_pitch_v1_2_64.conversation.flows[key]
  if data == nil then
    data = { midnight_reference = { last = nil, frames = {} }, time = { last = nil, frames = {} } }
    cboe_c1options_multicasttop_pitch_v1_2_64.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
cboe_c1options_multicasttop_pitch_v1_2_64.conversation.current = nil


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
-- Cboe C1Options MulticastTop Pitch 1.2.64 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Ask Customer Quantity Long: Number of customer contracts on the inside ask. A zero value denotes
-- there are no customer contracts at the inside price. If Customer bit is set, this will be the
-- number of customer contracts on the inside ask considering only customer firm quotes. Will always
-- be zero for C2.

cboe_c1options_multicasttop_pitch_v1_2_64.ask_customer_quantity_long = {}

-- Size: Ask Customer Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.ask_customer_quantity_long.size = 4

-- Parse: Ask Customer Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.ask_customer_quantity_long.parse = TvbRange.le_uint

-- Display: Ask Customer Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.ask_customer_quantity_long.display = function(value)
  return "Ask Customer Quantity Long: "..value
end

-- Dissect: Ask Customer Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.ask_customer_quantity_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.ask_customer_quantity_long.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.ask_customer_quantity_long.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.ask_customer_quantity_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.ask_customer_quantity_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Customer Quantity Short: Number of customer contracts on the inside ask. A zero value denotes
-- there are no customer contracts at the inside price. If Customer bit is set, this will be the
-- number of customer contracts on the inside ask considering only customer firm quotes. Will always
-- be zero for C2.

cboe_c1options_multicasttop_pitch_v1_2_64.ask_customer_quantity_short = {}

-- Size: Ask Customer Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.ask_customer_quantity_short.size = 2

-- Parse: Ask Customer Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.ask_customer_quantity_short.parse = TvbRange.le_uint

-- Display: Ask Customer Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.ask_customer_quantity_short.display = function(value)
  return "Ask Customer Quantity Short: "..value
end

-- Dissect: Ask Customer Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.ask_customer_quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.ask_customer_quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.ask_customer_quantity_short.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.ask_customer_quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.ask_customer_quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Price Long: Ask Price.

cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_long = {}

-- Size: Ask Price Long
cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_long.size = 8

-- Parse: Ask Price Long
cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_long.parse = TvbRange.le_uint64

-- Display: Ask Price Long
cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_long.display = function(value)
  return "Ask Price Long: "..value
end

-- Translate: Ask Price Long
cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Ask Price Long
cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_long.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_long.parse(range)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_long.translate(raw)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.ask_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Price Short: Ask Price.

cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_short = {}

-- Size: Ask Price Short
cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_short.size = 2

-- Parse: Ask Price Short
cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_short.parse = TvbRange.le_uint

-- Display: Ask Price Short
cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_short.display = function(value)
  return "Ask Price Short: "..value
end

-- Translate: Ask Price Short
cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Ask Price Short
cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_short.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_short.parse(range)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_short.translate(raw)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.ask_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Quantity Long: Total number of contracts on the inside ask (customer and non-customer). A
-- zero value indicates there is no ask. If Customer bit is set, this will be zero.

cboe_c1options_multicasttop_pitch_v1_2_64.ask_quantity_long = {}

-- Size: Ask Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.ask_quantity_long.size = 4

-- Parse: Ask Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.ask_quantity_long.parse = TvbRange.le_uint

-- Display: Ask Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.ask_quantity_long.display = function(value)
  return "Ask Quantity Long: "..value
end

-- Dissect: Ask Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.ask_quantity_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.ask_quantity_long.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.ask_quantity_long.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.ask_quantity_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.ask_quantity_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Quantity Short: Total number of contracts on the inside ask (customer and non-customer). A
-- zero value indicates there is no ask. If Customer bit is set, this will be zero.

cboe_c1options_multicasttop_pitch_v1_2_64.ask_quantity_short = {}

-- Size: Ask Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.ask_quantity_short.size = 2

-- Parse: Ask Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.ask_quantity_short.parse = TvbRange.le_uint

-- Display: Ask Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.ask_quantity_short.display = function(value)
  return "Ask Quantity Short: "..value
end

-- Dissect: Ask Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.ask_quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.ask_quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.ask_quantity_short.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.ask_quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.ask_quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Only Price: Uncollared VMIM price computed on the queuing book only.

cboe_c1options_multicasttop_pitch_v1_2_64.auction_only_price = {}

-- Size: Auction Only Price
cboe_c1options_multicasttop_pitch_v1_2_64.auction_only_price.size = 8

-- Parse: Auction Only Price
cboe_c1options_multicasttop_pitch_v1_2_64.auction_only_price.parse = TvbRange.le_uint64

-- Display: Auction Only Price
cboe_c1options_multicasttop_pitch_v1_2_64.auction_only_price.display = function(value)
  return "Auction Only Price: "..value
end

-- Translate: Auction Only Price
cboe_c1options_multicasttop_pitch_v1_2_64.auction_only_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Auction Only Price
cboe_c1options_multicasttop_pitch_v1_2_64.auction_only_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.auction_only_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicasttop_pitch_v1_2_64.auction_only_price.parse(range)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.auction_only_price.translate(raw)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.auction_only_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.auction_only_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: G = GTH Opening (C1 Only), O = RTH Opening (C1 Only), H = Halt Re-Opening, V =
-- Volatility Opening.

cboe_c1options_multicasttop_pitch_v1_2_64.auction_type = {}

-- Size: Auction Type
cboe_c1options_multicasttop_pitch_v1_2_64.auction_type.size = 1

-- Parse: Auction Type
cboe_c1options_multicasttop_pitch_v1_2_64.auction_type.parse = TvbRange.string

-- Display: Auction Type
cboe_c1options_multicasttop_pitch_v1_2_64.auction_type.labels = {
  ["G"] = "Auction Type: Gth Opening (G)",
  ["O"] = "Auction Type: Rth Opening (O)",
  ["H"] = "Auction Type: Halt Re Opening (H)",
  ["V"] = "Auction Type: Volatility Opening (V)",
}

cboe_c1options_multicasttop_pitch_v1_2_64.auction_type.display = function(value)
  return cboe_c1options_multicasttop_pitch_v1_2_64.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
cboe_c1options_multicasttop_pitch_v1_2_64.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.auction_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.auction_type.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Customer Quantity Long: Number of customer contracts on the inside bid. A zero value denotes
-- there are no customer contracts at the inside price. If Customer bit is set, this will be the
-- number of customer contracts on the inside bid considering only customer firm quotes. Will always
-- be zero for C2.

cboe_c1options_multicasttop_pitch_v1_2_64.bid_customer_quantity_long = {}

-- Size: Bid Customer Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.bid_customer_quantity_long.size = 4

-- Parse: Bid Customer Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.bid_customer_quantity_long.parse = TvbRange.le_uint

-- Display: Bid Customer Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.bid_customer_quantity_long.display = function(value)
  return "Bid Customer Quantity Long: "..value
end

-- Dissect: Bid Customer Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.bid_customer_quantity_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.bid_customer_quantity_long.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.bid_customer_quantity_long.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.bid_customer_quantity_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.bid_customer_quantity_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Customer Quantity Short: Number of customer contracts on the inside bid. A zero value denotes
-- there are no customer contracts at the inside price. If Customer bit is set, this will be the
-- number of customer contracts on the inside bid considering only customer firm quotes. Will always
-- be zero for C2.

cboe_c1options_multicasttop_pitch_v1_2_64.bid_customer_quantity_short = {}

-- Size: Bid Customer Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.bid_customer_quantity_short.size = 2

-- Parse: Bid Customer Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.bid_customer_quantity_short.parse = TvbRange.le_uint

-- Display: Bid Customer Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.bid_customer_quantity_short.display = function(value)
  return "Bid Customer Quantity Short: "..value
end

-- Dissect: Bid Customer Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.bid_customer_quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.bid_customer_quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.bid_customer_quantity_short.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.bid_customer_quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.bid_customer_quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Long: Bid Price.

cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_long = {}

-- Size: Bid Price Long
cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_long.size = 8

-- Parse: Bid Price Long
cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_long.parse = TvbRange.le_uint64

-- Display: Bid Price Long
cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_long.display = function(value)
  return "Bid Price Long: "..value
end

-- Translate: Bid Price Long
cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Bid Price Long
cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_long.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_long.parse(range)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_long.translate(raw)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.bid_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Short: Bid Price.

cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_short = {}

-- Size: Bid Price Short
cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_short.size = 2

-- Parse: Bid Price Short
cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_short.parse = TvbRange.le_uint

-- Display: Bid Price Short
cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_short.display = function(value)
  return "Bid Price Short: "..value
end

-- Translate: Bid Price Short
cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Price Short
cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_short.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_short.parse(range)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_short.translate(raw)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.bid_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Quantity Long: Total number of contracts on the inside bid (customer and non-customer). A
-- zero value indicates there is no bid. If Customer bit is set, this will be zero.

cboe_c1options_multicasttop_pitch_v1_2_64.bid_quantity_long = {}

-- Size: Bid Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.bid_quantity_long.size = 4

-- Parse: Bid Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.bid_quantity_long.parse = TvbRange.le_uint

-- Display: Bid Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.bid_quantity_long.display = function(value)
  return "Bid Quantity Long: "..value
end

-- Dissect: Bid Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.bid_quantity_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.bid_quantity_long.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.bid_quantity_long.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.bid_quantity_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.bid_quantity_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Quantity Short: Total number of contracts on the inside bid (customer and non-customer). A
-- zero value indicates there is no bid. If Customer bit is set, this will be zero.

cboe_c1options_multicasttop_pitch_v1_2_64.bid_quantity_short = {}

-- Size: Bid Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.bid_quantity_short.size = 2

-- Parse: Bid Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.bid_quantity_short.parse = TvbRange.le_uint

-- Display: Bid Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.bid_quantity_short.display = function(value)
  return "Bid Quantity Short: "..value
end

-- Dissect: Bid Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.bid_quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.bid_quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.bid_quantity_short.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.bid_quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.bid_quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Contracts: Cumulative Buy contracts at the Reference Price and above.

cboe_c1options_multicasttop_pitch_v1_2_64.buy_contracts = {}

-- Size: Buy Contracts
cboe_c1options_multicasttop_pitch_v1_2_64.buy_contracts.size = 4

-- Parse: Buy Contracts
cboe_c1options_multicasttop_pitch_v1_2_64.buy_contracts.parse = TvbRange.le_uint

-- Display: Buy Contracts
cboe_c1options_multicasttop_pitch_v1_2_64.buy_contracts.display = function(value)
  return "Buy Contracts: "..value
end

-- Dissect: Buy Contracts
cboe_c1options_multicasttop_pitch_v1_2_64.buy_contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.buy_contracts.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.buy_contracts.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.buy_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.buy_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Composite Market Bid Price: Bid Price of the prevailing Composite Market.

cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_bid_price = {}

-- Size: Composite Market Bid Price
cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_bid_price.size = 8

-- Parse: Composite Market Bid Price
cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_bid_price.parse = TvbRange.le_uint64

-- Display: Composite Market Bid Price
cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_bid_price.display = function(value)
  return "Composite Market Bid Price: "..value
end

-- Translate: Composite Market Bid Price
cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_bid_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Composite Market Bid Price
cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_bid_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_bid_price.parse(range)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_bid_price.translate(raw)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.composite_market_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Composite Market Offer Price: Offer Price of the prevailing Composite Market.

cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_offer_price = {}

-- Size: Composite Market Offer Price
cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_offer_price.size = 8

-- Parse: Composite Market Offer Price
cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_offer_price.parse = TvbRange.le_uint64

-- Display: Composite Market Offer Price
cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_offer_price.display = function(value)
  return "Composite Market Offer Price: "..value
end

-- Translate: Composite Market Offer Price
cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_offer_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Composite Market Offer Price
cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_offer_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_offer_price.parse(range)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_offer_price.translate(raw)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.composite_market_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Quantity Long: Number of customer contracts on the inside book. A zero value denotes
-- that there are no customer contracts at the inside price. If Customer bit is set, this will be
-- the number of customer contracts on the inside book considering only customer firm quotes. Will
-- always be zero for C2.

cboe_c1options_multicasttop_pitch_v1_2_64.customer_quantity_long = {}

-- Size: Customer Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.customer_quantity_long.size = 4

-- Parse: Customer Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.customer_quantity_long.parse = TvbRange.le_uint

-- Display: Customer Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.customer_quantity_long.display = function(value)
  return "Customer Quantity Long: "..value
end

-- Dissect: Customer Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.customer_quantity_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.customer_quantity_long.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.customer_quantity_long.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.customer_quantity_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.customer_quantity_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Quantity Short: Number of customer contracts on the inside book. A zero value denotes
-- that there are no customer contracts at the inside price. If Customer bit is set, this will be
-- the number of customer contracts on the inside book considering only customer firm quotes. Will
-- always be zero for C2.

cboe_c1options_multicasttop_pitch_v1_2_64.customer_quantity_short = {}

-- Size: Customer Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.customer_quantity_short.size = 2

-- Parse: Customer Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.customer_quantity_short.parse = TvbRange.le_uint

-- Display: Customer Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.customer_quantity_short.display = function(value)
  return "Customer Quantity Short: "..value
end

-- Dissect: Customer Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.customer_quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.customer_quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.customer_quantity_short.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.customer_quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.customer_quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Epoch Time: C1 Options Only. Number of whole seconds since the Epoch (midnight January 1, 1970
-- UTC).

cboe_c1options_multicasttop_pitch_v1_2_64.epoch_time = {}

-- Size: Epoch Time
cboe_c1options_multicasttop_pitch_v1_2_64.epoch_time.size = 4

-- Parse: Epoch Time
cboe_c1options_multicasttop_pitch_v1_2_64.epoch_time.parse = TvbRange.le_uint

-- Dissect: Epoch Time
cboe_c1options_multicasttop_pitch_v1_2_64.epoch_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.epoch_time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.epoch_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.epoch_time
  if cboe_c1options_multicasttop_pitch_v1_2_64.timestamp_format == 3 then field = omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.epoch_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Execution Id: Cboe generated day-unique execution identifier of this trade. Execution Id is also
-- referenced in the Trade Break message.

cboe_c1options_multicasttop_pitch_v1_2_64.execution_id = {}

-- Size: Execution Id
cboe_c1options_multicasttop_pitch_v1_2_64.execution_id.size = 8

-- Parse: Execution Id
cboe_c1options_multicasttop_pitch_v1_2_64.execution_id.parse = TvbRange.le_uint64

-- Display: Execution Id
cboe_c1options_multicasttop_pitch_v1_2_64.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
cboe_c1options_multicasttop_pitch_v1_2_64.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.execution_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.execution_id.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expanded Symbol: Symbol right padded with spaces.

cboe_c1options_multicasttop_pitch_v1_2_64.expanded_symbol = {}

-- Size: Expanded Symbol
cboe_c1options_multicasttop_pitch_v1_2_64.expanded_symbol.size = 8

-- Display: Expanded Symbol
cboe_c1options_multicasttop_pitch_v1_2_64.expanded_symbol.display = function(value)
  return "Expanded Symbol: "..value
end

-- Dissect: Expanded Symbol
cboe_c1options_multicasttop_pitch_v1_2_64.expanded_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.expanded_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.expanded_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.expanded_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Feed Symbol: Symbol right padded with spaces.

cboe_c1options_multicasttop_pitch_v1_2_64.feed_symbol = {}

-- Size: Feed Symbol
cboe_c1options_multicasttop_pitch_v1_2_64.feed_symbol.size = 6

-- Display: Feed Symbol
cboe_c1options_multicasttop_pitch_v1_2_64.feed_symbol.display = function(value)
  return "Feed Symbol: "..value
end

-- Dissect: Feed Symbol
cboe_c1options_multicasttop_pitch_v1_2_64.feed_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.feed_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.feed_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.feed_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gth Trading Status: C1 Only. H = Halted, Q = Quote-Only, R = Opening Rotation, T = Trading.

cboe_c1options_multicasttop_pitch_v1_2_64.gth_trading_status = {}

-- Size: Gth Trading Status
cboe_c1options_multicasttop_pitch_v1_2_64.gth_trading_status.size = 1

-- Parse: Gth Trading Status
cboe_c1options_multicasttop_pitch_v1_2_64.gth_trading_status.parse = TvbRange.string

-- Display: Gth Trading Status
cboe_c1options_multicasttop_pitch_v1_2_64.gth_trading_status.labels = {
  ["H"] = "Gth Trading Status: Halted (H)",
  ["Q"] = "Gth Trading Status: Quote Only (Q)",
  ["R"] = "Gth Trading Status: Opening Rotation (R)",
  ["T"] = "Gth Trading Status: Trading (T)",
}

cboe_c1options_multicasttop_pitch_v1_2_64.gth_trading_status.display = function(value)
  return cboe_c1options_multicasttop_pitch_v1_2_64.gth_trading_status.labels[value] or "Gth Trading Status: Unknown("..value..")"
end

-- Dissect: Gth Trading Status
cboe_c1options_multicasttop_pitch_v1_2_64.gth_trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.gth_trading_status.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.gth_trading_status.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.gth_trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.gth_trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Price: Collared VMIM price computed on the combined queueing book and the continuous
-- book. Equal to Reference Price for options that do not have a GTH trading session.

cboe_c1options_multicasttop_pitch_v1_2_64.indicative_price = {}

-- Size: Indicative Price
cboe_c1options_multicasttop_pitch_v1_2_64.indicative_price.size = 8

-- Parse: Indicative Price
cboe_c1options_multicasttop_pitch_v1_2_64.indicative_price.parse = TvbRange.le_uint64

-- Display: Indicative Price
cboe_c1options_multicasttop_pitch_v1_2_64.indicative_price.display = function(value)
  return "Indicative Price: "..value
end

-- Translate: Indicative Price
cboe_c1options_multicasttop_pitch_v1_2_64.indicative_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Indicative Price
cboe_c1options_multicasttop_pitch_v1_2_64.indicative_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.indicative_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicasttop_pitch_v1_2_64.indicative_price.parse(range)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.indicative_price.translate(raw)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.indicative_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.indicative_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_c1options_multicasttop_pitch_v1_2_64.length = {}

-- Size: Length
cboe_c1options_multicasttop_pitch_v1_2_64.length.size = 2

-- Parse: Length
cboe_c1options_multicasttop_pitch_v1_2_64.length.parse = TvbRange.le_uint

-- Display: Length
cboe_c1options_multicasttop_pitch_v1_2_64.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_c1options_multicasttop_pitch_v1_2_64.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.length.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Strike Price: SOQ lower strike price.

cboe_c1options_multicasttop_pitch_v1_2_64.lower_strike_price = {}

-- Size: Lower Strike Price
cboe_c1options_multicasttop_pitch_v1_2_64.lower_strike_price.size = 8

-- Parse: Lower Strike Price
cboe_c1options_multicasttop_pitch_v1_2_64.lower_strike_price.parse = TvbRange.le_uint64

-- Display: Lower Strike Price
cboe_c1options_multicasttop_pitch_v1_2_64.lower_strike_price.display = function(value)
  return "Lower Strike Price: "..value
end

-- Translate: Lower Strike Price
cboe_c1options_multicasttop_pitch_v1_2_64.lower_strike_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Lower Strike Price
cboe_c1options_multicasttop_pitch_v1_2_64.lower_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.lower_strike_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicasttop_pitch_v1_2_64.lower_strike_price.parse(range)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.lower_strike_price.translate(raw)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.lower_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.lower_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_c1options_multicasttop_pitch_v1_2_64.message_count = {}

-- Size: Message Count
cboe_c1options_multicasttop_pitch_v1_2_64.message_count.size = 1

-- Parse: Message Count
cboe_c1options_multicasttop_pitch_v1_2_64.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_c1options_multicasttop_pitch_v1_2_64.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_c1options_multicasttop_pitch_v1_2_64.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.message_count.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.message_count.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_c1options_multicasttop_pitch_v1_2_64.message_length = {}

-- Size: Message Length
cboe_c1options_multicasttop_pitch_v1_2_64.message_length.size = 1

-- Parse: Message Length
cboe_c1options_multicasttop_pitch_v1_2_64.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_c1options_multicasttop_pitch_v1_2_64.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_c1options_multicasttop_pitch_v1_2_64.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.message_length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.message_length.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_c1options_multicasttop_pitch_v1_2_64.message_type = {}

-- Size: Message Type
cboe_c1options_multicasttop_pitch_v1_2_64.message_type.size = 1

-- Parse: Message Type
cboe_c1options_multicasttop_pitch_v1_2_64.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_c1options_multicasttop_pitch_v1_2_64.message_type.display = function(value)
  if value == 0xB1 then
    return "Message Type: Time Reference Message (0xB1)"
  end
  if value == 0x20 then
    return "Message Type: Time Message (0x20)"
  end
  if value == 0x97 then
    return "Message Type: Unit Clear Message (0x97)"
  end
  if value == 0x2E then
    return "Message Type: Symbol Mapping Message (0x2E)"
  end
  if value == 0xD4 then
    return "Message Type: Single Side Update Expanded Short Message (0xD4)"
  end
  if value == 0xD5 then
    return "Message Type: Single Side Update Expanded Long Message (0xD5)"
  end
  if value == 0xD6 then
    return "Message Type: Two Side Update Expanded Short Message (0xD6)"
  end
  if value == 0xD7 then
    return "Message Type: Two Side Update Expanded Long Message (0xD7)"
  end
  if value == 0xB8 then
    return "Message Type: Top Trade Message (0xB8)"
  end
  if value == 0xD1 then
    return "Message Type: Options Auction Update Message (0xD1)"
  end
  if value == 0x96 then
    return "Message Type: Auction Summary Message (0x96)"
  end
  if value == 0x31 then
    return "Message Type: Trading Status Message (0x31)"
  end
  if value == 0xD2 then
    return "Message Type: Width Update Message (0xD2)"
  end
  if value == 0x2D then
    return "Message Type: End Of Session Message (0x2D)"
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
cboe_c1options_multicasttop_pitch_v1_2_64.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.message_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.message_type.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Midnight Reference: Midnight Eastern time reference time for subsequent Time messages, expressed
-- as number of whole seconds since the Epoch (midnight January 1, 1970 UTC).

cboe_c1options_multicasttop_pitch_v1_2_64.midnight_reference = {}

-- Size: Midnight Reference
cboe_c1options_multicasttop_pitch_v1_2_64.midnight_reference.size = 4

-- Parse: Midnight Reference
cboe_c1options_multicasttop_pitch_v1_2_64.midnight_reference.parse = TvbRange.le_uint

-- Store: Midnight Reference
cboe_c1options_multicasttop_pitch_v1_2_64.midnight_reference.current = nil

-- Generated: Midnight Reference
cboe_c1options_multicasttop_pitch_v1_2_64.midnight_reference.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.midnight_reference
  if cboe_c1options_multicasttop_pitch_v1_2_64.timestamp_format == 3 then field = omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.midnight_reference_utc end
  local midnight_reference = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(midnight_reference)
end

-- Dissect: Midnight Reference
cboe_c1options_multicasttop_pitch_v1_2_64.midnight_reference.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.midnight_reference.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.midnight_reference.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.midnight_reference
  if cboe_c1options_multicasttop_pitch_v1_2_64.timestamp_format == 3 then field = omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.midnight_reference_utc end

  local seconds = value

  -- Read on America/New York's clock: the instant moved by the offset the reader states for it
  if cboe_c1options_multicasttop_pitch_v1_2_64.timestamp_format == 4 and cboe_c1options_multicasttop_pitch_v1_2_64.zone_offset ~= 0 then
    local clock = seconds + cboe_c1options_multicasttop_pitch_v1_2_64.zone_offset
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Midnight Reference: "..os.date("!%Y-%m-%d %H:%M:%S", clock).." America/New York")
    return offset + length, value
  end

  tree.add(parent, field, range, NSTime.new(seconds, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Multiplier: Width multiplier.

cboe_c1options_multicasttop_pitch_v1_2_64.multiplier = {}

-- Size: Multiplier
cboe_c1options_multicasttop_pitch_v1_2_64.multiplier.size = 4

-- Parse: Multiplier
cboe_c1options_multicasttop_pitch_v1_2_64.multiplier.parse = TvbRange.le_uint

-- Display: Multiplier
cboe_c1options_multicasttop_pitch_v1_2_64.multiplier.display = function(value)
  return "Multiplier: "..value
end

-- Translate: Multiplier
cboe_c1options_multicasttop_pitch_v1_2_64.multiplier.translate = function(raw)
  return raw/10
end

-- Dissect: Multiplier
cboe_c1options_multicasttop_pitch_v1_2_64.multiplier.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.multiplier.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicasttop_pitch_v1_2_64.multiplier.parse(range)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.multiplier.translate(raw)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Condition: O = Would open, Q = Need quote to open, B = Need more buyers (C1 Only), S =
-- Need more sellers (C1 Only), C = Crossed Composite Market.

cboe_c1options_multicasttop_pitch_v1_2_64.opening_condition = {}

-- Size: Opening Condition
cboe_c1options_multicasttop_pitch_v1_2_64.opening_condition.size = 1

-- Parse: Opening Condition
cboe_c1options_multicasttop_pitch_v1_2_64.opening_condition.parse = TvbRange.string

-- Display: Opening Condition
cboe_c1options_multicasttop_pitch_v1_2_64.opening_condition.labels = {
  ["O"] = "Opening Condition: Would Open (O)",
  ["Q"] = "Opening Condition: Need Quote To Open (Q)",
  ["B"] = "Opening Condition: Need More Buyers (B)",
  ["S"] = "Opening Condition: Need More Sellers (S)",
  ["C"] = "Opening Condition: Crossed Composite Market (C)",
}

cboe_c1options_multicasttop_pitch_v1_2_64.opening_condition.display = function(value)
  return cboe_c1options_multicasttop_pitch_v1_2_64.opening_condition.labels[value] or "Opening Condition: Unknown("..value..")"
end

-- Dissect: Opening Condition
cboe_c1options_multicasttop_pitch_v1_2_64.opening_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.opening_condition.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.opening_condition.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.opening_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.opening_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Osi Symbol: OSI Symbol.

cboe_c1options_multicasttop_pitch_v1_2_64.osi_symbol = {}

-- Size: Osi Symbol
cboe_c1options_multicasttop_pitch_v1_2_64.osi_symbol.size = 21

-- Display: Osi Symbol
cboe_c1options_multicasttop_pitch_v1_2_64.osi_symbol.display = function(value)
  return "Osi Symbol: "..value
end

-- Dissect: Osi Symbol
cboe_c1options_multicasttop_pitch_v1_2_64.osi_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.osi_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.osi_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.osi_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Long: Price.

cboe_c1options_multicasttop_pitch_v1_2_64.price_long = {}

-- Size: Price Long
cboe_c1options_multicasttop_pitch_v1_2_64.price_long.size = 8

-- Parse: Price Long
cboe_c1options_multicasttop_pitch_v1_2_64.price_long.parse = TvbRange.le_uint64

-- Display: Price Long
cboe_c1options_multicasttop_pitch_v1_2_64.price_long.display = function(value)
  return "Price Long: "..value
end

-- Translate: Price Long
cboe_c1options_multicasttop_pitch_v1_2_64.price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price Long
cboe_c1options_multicasttop_pitch_v1_2_64.price_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.price_long.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicasttop_pitch_v1_2_64.price_long.parse(range)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.price_long.translate(raw)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Short: Price.

cboe_c1options_multicasttop_pitch_v1_2_64.price_short = {}

-- Size: Price Short
cboe_c1options_multicasttop_pitch_v1_2_64.price_short.size = 2

-- Parse: Price Short
cboe_c1options_multicasttop_pitch_v1_2_64.price_short.parse = TvbRange.le_uint

-- Display: Price Short
cboe_c1options_multicasttop_pitch_v1_2_64.price_short.display = function(value)
  return "Price Short: "..value
end

-- Translate: Price Short
cboe_c1options_multicasttop_pitch_v1_2_64.price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Price Short
cboe_c1options_multicasttop_pitch_v1_2_64.price_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.price_short.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicasttop_pitch_v1_2_64.price_short.parse(range)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.price_short.translate(raw)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Long: Total number of contracts on the inside book (customer and non-customer). If
-- Customer bit is set, this will be zero.

cboe_c1options_multicasttop_pitch_v1_2_64.quantity_long = {}

-- Size: Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.quantity_long.size = 4

-- Parse: Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.quantity_long.parse = TvbRange.le_uint

-- Display: Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.quantity_long.display = function(value)
  return "Quantity Long: "..value
end

-- Dissect: Quantity Long
cboe_c1options_multicasttop_pitch_v1_2_64.quantity_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.quantity_long.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.quantity_long.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.quantity_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.quantity_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Short: Total number of contracts on the inside book (customer and non-customer). If
-- Customer bit is set, this will be zero.

cboe_c1options_multicasttop_pitch_v1_2_64.quantity_short = {}

-- Size: Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.quantity_short.size = 2

-- Parse: Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.quantity_short.parse = TvbRange.le_uint

-- Display: Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.quantity_short.display = function(value)
  return "Quantity Short: "..value
end

-- Dissect: Quantity Short
cboe_c1options_multicasttop_pitch_v1_2_64.quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.quantity_short.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price: Collared VMIM price computed on the queuing book only.

cboe_c1options_multicasttop_pitch_v1_2_64.reference_price = {}

-- Size: Reference Price
cboe_c1options_multicasttop_pitch_v1_2_64.reference_price.size = 8

-- Parse: Reference Price
cboe_c1options_multicasttop_pitch_v1_2_64.reference_price.parse = TvbRange.le_uint64

-- Display: Reference Price
cboe_c1options_multicasttop_pitch_v1_2_64.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Translate: Reference Price
cboe_c1options_multicasttop_pitch_v1_2_64.reference_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Reference Price
cboe_c1options_multicasttop_pitch_v1_2_64.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.reference_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicasttop_pitch_v1_2_64.reference_price.parse(range)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.reference_price.translate(raw)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved.

cboe_c1options_multicasttop_pitch_v1_2_64.reserved_1 = {}

-- Size: Reserved 1
cboe_c1options_multicasttop_pitch_v1_2_64.reserved_1.size = 1

-- Parse: Reserved 1
cboe_c1options_multicasttop_pitch_v1_2_64.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
cboe_c1options_multicasttop_pitch_v1_2_64.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
cboe_c1options_multicasttop_pitch_v1_2_64.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.reserved_1.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.reserved_1.parse(range):tohex(false, " ")
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 2: Reserved.

cboe_c1options_multicasttop_pitch_v1_2_64.reserved_2 = {}

-- Size: Reserved 2
cboe_c1options_multicasttop_pitch_v1_2_64.reserved_2.size = 2

-- Parse: Reserved 2
cboe_c1options_multicasttop_pitch_v1_2_64.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
cboe_c1options_multicasttop_pitch_v1_2_64.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
cboe_c1options_multicasttop_pitch_v1_2_64.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.reserved_2.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.reserved_2.parse(range):tohex(false, " ")
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 1: Reserved.

cboe_c1options_multicasttop_pitch_v1_2_64.second_reserved_1 = {}

-- Size: Second Reserved 1
cboe_c1options_multicasttop_pitch_v1_2_64.second_reserved_1.size = 1

-- Parse: Second Reserved 1
cboe_c1options_multicasttop_pitch_v1_2_64.second_reserved_1.parse = TvbRange.bytes

-- Display: Second Reserved 1
cboe_c1options_multicasttop_pitch_v1_2_64.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
cboe_c1options_multicasttop_pitch_v1_2_64.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.second_reserved_1.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.second_reserved_1.parse(range):tohex(false, " ")
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.second_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.second_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Contracts: Cumulative Sell contracts at the Reference Price and below.

cboe_c1options_multicasttop_pitch_v1_2_64.sell_contracts = {}

-- Size: Sell Contracts
cboe_c1options_multicasttop_pitch_v1_2_64.sell_contracts.size = 4

-- Parse: Sell Contracts
cboe_c1options_multicasttop_pitch_v1_2_64.sell_contracts.parse = TvbRange.le_uint

-- Display: Sell Contracts
cboe_c1options_multicasttop_pitch_v1_2_64.sell_contracts.display = function(value)
  return "Sell Contracts: "..value
end

-- Dissect: Sell Contracts
cboe_c1options_multicasttop_pitch_v1_2_64.sell_contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.sell_contracts.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.sell_contracts.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.sell_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.sell_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Sequence Number of the first message to follow this header

cboe_c1options_multicasttop_pitch_v1_2_64.sequence = {}

-- Size: Sequence
cboe_c1options_multicasttop_pitch_v1_2_64.sequence.size = 4

-- Parse: Sequence
cboe_c1options_multicasttop_pitch_v1_2_64.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_c1options_multicasttop_pitch_v1_2_64.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_c1options_multicasttop_pitch_v1_2_64.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.sequence.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.sequence.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: B = Bid Side, S = Ask Side.

cboe_c1options_multicasttop_pitch_v1_2_64.side = {}

-- Size: Side
cboe_c1options_multicasttop_pitch_v1_2_64.side.size = 1

-- Parse: Side
cboe_c1options_multicasttop_pitch_v1_2_64.side.parse = TvbRange.string

-- Display: Side
cboe_c1options_multicasttop_pitch_v1_2_64.side.labels = {
  ["B"] = "Side: Bid Side (B)",
  ["S"] = "Side: Ask Side (S)",
}

cboe_c1options_multicasttop_pitch_v1_2_64.side.display = function(value)
  return cboe_c1options_multicasttop_pitch_v1_2_64.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
cboe_c1options_multicasttop_pitch_v1_2_64.side.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.side.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.side.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Soq Identifier: Dissemination symbol of the final SOQ right padded with spaces.

cboe_c1options_multicasttop_pitch_v1_2_64.soq_identifier = {}

-- Size: Soq Identifier
cboe_c1options_multicasttop_pitch_v1_2_64.soq_identifier.size = 20

-- Display: Soq Identifier
cboe_c1options_multicasttop_pitch_v1_2_64.soq_identifier.display = function(value)
  return "Soq Identifier: "..value
end

-- Dissect: Soq Identifier
cboe_c1options_multicasttop_pitch_v1_2_64.soq_identifier.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.soq_identifier.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.soq_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.soq_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Symbol right padded with spaces.

cboe_c1options_multicasttop_pitch_v1_2_64.symbol = {}

-- Size: Symbol
cboe_c1options_multicasttop_pitch_v1_2_64.symbol.size = 6

-- Display: Symbol
cboe_c1options_multicasttop_pitch_v1_2_64.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
cboe_c1options_multicasttop_pitch_v1_2_64.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Condition: N = Normal, C = Closing Only.

cboe_c1options_multicasttop_pitch_v1_2_64.symbol_condition = {}

-- Size: Symbol Condition
cboe_c1options_multicasttop_pitch_v1_2_64.symbol_condition.size = 1

-- Parse: Symbol Condition
cboe_c1options_multicasttop_pitch_v1_2_64.symbol_condition.parse = TvbRange.string

-- Display: Symbol Condition
cboe_c1options_multicasttop_pitch_v1_2_64.symbol_condition.labels = {
  ["N"] = "Symbol Condition: Normal (N)",
  ["C"] = "Symbol Condition: Closing Only (C)",
}

cboe_c1options_multicasttop_pitch_v1_2_64.symbol_condition.display = function(value)
  return cboe_c1options_multicasttop_pitch_v1_2_64.symbol_condition.labels[value] or "Symbol Condition: Unknown("..value..")"
end

-- Dissect: Symbol Condition
cboe_c1options_multicasttop_pitch_v1_2_64.symbol_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.symbol_condition.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.symbol_condition.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.symbol_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.symbol_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Id: Symbol right padded with spaces.

cboe_c1options_multicasttop_pitch_v1_2_64.symbol_id = {}

-- Size: Symbol Id
cboe_c1options_multicasttop_pitch_v1_2_64.symbol_id.size = 8

-- Display: Symbol Id
cboe_c1options_multicasttop_pitch_v1_2_64.symbol_id.display = function(value)
  return "Symbol Id: "..value
end

-- Dissect: Symbol Id
cboe_c1options_multicasttop_pitch_v1_2_64.symbol_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.symbol_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.symbol_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.symbol_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time: Number of whole seconds elapsed since the start of the current Eastern Time calendar day,
-- derived by converting the current Eastern wall clock time (HH:MM:SS) to seconds.

cboe_c1options_multicasttop_pitch_v1_2_64.time = {}

-- Size: Time
cboe_c1options_multicasttop_pitch_v1_2_64.time.size = 4

-- Parse: Time
cboe_c1options_multicasttop_pitch_v1_2_64.time.parse = TvbRange.le_uint

-- Store: Time
cboe_c1options_multicasttop_pitch_v1_2_64.time.current = nil

-- Generated: Time
cboe_c1options_multicasttop_pitch_v1_2_64.time.generated = function(value, range, packet, parent)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.time.display(value)
  local time = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.time, range, value, display)
  tree.set_generated(time)
end

-- Display: Time
cboe_c1options_multicasttop_pitch_v1_2_64.time.display = function(value)
  return "Time: "..value
end

-- Dissect: Time
cboe_c1options_multicasttop_pitch_v1_2_64.time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.time.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Offset: Nanosecond offset from last unit timestamp.

cboe_c1options_multicasttop_pitch_v1_2_64.time_offset = {}

-- Size: Time Offset
cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.size = 4

-- Parse: Time Offset
cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.parse = TvbRange.le_uint

-- Display: Time Offset
cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.display = function(value)
  return "Time Offset: "..value
end

-- Dissect: Time Offset
cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.time_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Volume: Total number of contracts traded on the current trading session (may decrease if
-- the Trade Condition field indicates a canceled trade).

cboe_c1options_multicasttop_pitch_v1_2_64.total_volume = {}

-- Size: Total Volume
cboe_c1options_multicasttop_pitch_v1_2_64.total_volume.size = 4

-- Parse: Total Volume
cboe_c1options_multicasttop_pitch_v1_2_64.total_volume.parse = TvbRange.le_uint

-- Display: Total Volume
cboe_c1options_multicasttop_pitch_v1_2_64.total_volume.display = function(value)
  return "Total Volume: "..value
end

-- Dissect: Total Volume
cboe_c1options_multicasttop_pitch_v1_2_64.total_volume.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.total_volume.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.total_volume.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Condition: See Options Trade Condition Codes for details.

cboe_c1options_multicasttop_pitch_v1_2_64.trade_condition = {}

-- Size: Trade Condition
cboe_c1options_multicasttop_pitch_v1_2_64.trade_condition.size = 1

-- Parse: Trade Condition
cboe_c1options_multicasttop_pitch_v1_2_64.trade_condition.parse = TvbRange.string

-- Display: Trade Condition
cboe_c1options_multicasttop_pitch_v1_2_64.trade_condition.labels = {
  ["a"] = "Trade Condition: Single Leg Auction Non Iso Cboe Auction Types Include Aim Sam (a)",
  ["b"] = "Trade Condition: Single Leg Auction Iso Cboe Auction Types Include Aim Iso Sam Iso (b)",
  ["c"] = "Trade Condition: Single Leg Cross Non Iso Cboe Auction Types Include Cust To Cust Aim Qcc (c)",
  ["d"] = "Trade Condition: Single Leg Cross Iso Cboe Order Type Is Cust To Cust Aim Iso (d)",
  ["e"] = "Trade Condition: Single Leg Floor Trade (e)",
  ["f"] = "Trade Condition: Complex To Complex Electronic Trade Cboe Auction Type Is Coa (f)",
  ["g"] = "Trade Condition: Complex Auction Trade Cboe Order Types Include C Aim C Sam (g)",
  ["h"] = "Trade Condition: Complex Cross Cboe Auction Types Include Cust To Cust C Aim C Qcc (h)",
  ["i"] = "Trade Condition: Complex Floor Trade Deprecated All Complex Floor Executions Are Reported As Condition M (i)",
  ["j"] = "Trade Condition: Complex Electronic Trade Against Single Legs (j)",
  ["k"] = "Trade Condition: Complex With Stock Options Auction Trade Cboe Auction Types Include C Aim W Stock C Sam W Stock (k)",
  ["m"] = "Trade Condition: Complex Floor Trade Against Single Legs All Complex Floor Executions Are Reported As Condition M (m)",
  ["n"] = "Trade Condition: Complex With Stock Electronic Trade Includes Coa Auctions Done Electronically (n)",
  ["o"] = "Trade Condition: Complex With Stock Cross Cboe Auction Types Include C Qcc W Stock (o)",
  ["p"] = "Trade Condition: Complex With Stock Floor Trade (p)",
  ["t"] = "Trade Condition: Complex Floor Trade Of Proprietary Products Marked As Combo Order (t)",
  ["u"] = "Trade Condition: Multilateral Compression Trade Of Proprietary Products (u)",
  ["v"] = "Trade Condition: Extended Hours Trade Transaction Represents A Trade Executed During The Curb Session (v)",
  ["I"] = "Trade Condition: Electronic Trade (I)",
  ["K"] = "Trade Condition: Cabinet Order (K)",
  ["M"] = "Trade Condition: Future Options Auction Trade Electronic Execution Of A Multi Leg Futureoptions Order Traded In A Two Sided Auction (M)",
  ["N"] = "Trade Condition: Future Options Auto Electronic Trade Electronic Execution Of A Multi Leg Futureoptions Order Traded On The Complex Book Future Options Auto Electronic Trade Electronic Execution Of A Multi Leg Futureoptions Order Traded On The Complex Book Or In A Coa (N)",
  ["O"] = "Trade Condition: Opening Trade (O)",
  ["P"] = "Trade Condition: Future Options Cross Electronic Execution Of A Multi Leg Futureoptions Order Traded In A Two Sided Crossing Mechanism That Does Not Go Through An Exposure Period (P)",
  ["S"] = "Trade Condition: Iso (S)",
  ["X"] = "Trade Condition: Trade Break (X)",
}

cboe_c1options_multicasttop_pitch_v1_2_64.trade_condition.display = function(value)
  return cboe_c1options_multicasttop_pitch_v1_2_64.trade_condition.labels[value] or "Trade Condition: Unknown("..value..")"
end

-- Dissect: Trade Condition
cboe_c1options_multicasttop_pitch_v1_2_64.trade_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.trade_condition.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.trade_condition.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.trade_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.trade_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Date: Current Trade Date.

cboe_c1options_multicasttop_pitch_v1_2_64.trade_date = {}

-- Size: Trade Date
cboe_c1options_multicasttop_pitch_v1_2_64.trade_date.size = 4

-- Parse: Trade Date
cboe_c1options_multicasttop_pitch_v1_2_64.trade_date.parse = TvbRange.le_uint

-- Display: Trade Date
cboe_c1options_multicasttop_pitch_v1_2_64.trade_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Trade Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Trade Date
cboe_c1options_multicasttop_pitch_v1_2_64.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.trade_date.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.trade_date.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: H = Halted, L = Curb Trading (C1 Only), Q = Quote-Only, R = Opening Rotation, T =
-- RTH Trading.

cboe_c1options_multicasttop_pitch_v1_2_64.trading_status = {}

-- Size: Trading Status
cboe_c1options_multicasttop_pitch_v1_2_64.trading_status.size = 1

-- Parse: Trading Status
cboe_c1options_multicasttop_pitch_v1_2_64.trading_status.parse = TvbRange.string

-- Display: Trading Status
cboe_c1options_multicasttop_pitch_v1_2_64.trading_status.labels = {
  ["H"] = "Trading Status: Halted (H)",
  ["L"] = "Trading Status: Curb Trading (L)",
  ["Q"] = "Trading Status: Quote Only (Q)",
  ["R"] = "Trading Status: Opening Rotation (R)",
  ["T"] = "Trading Status: Rth Trading (T)",
}

cboe_c1options_multicasttop_pitch_v1_2_64.trading_status.display = function(value)
  return cboe_c1options_multicasttop_pitch_v1_2_64.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
cboe_c1options_multicasttop_pitch_v1_2_64.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.trading_status.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.trading_status.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying: Symbol of underlying equity right padded with spaces.

cboe_c1options_multicasttop_pitch_v1_2_64.underlying = {}

-- Size: Underlying
cboe_c1options_multicasttop_pitch_v1_2_64.underlying.size = 8

-- Display: Underlying
cboe_c1options_multicasttop_pitch_v1_2_64.underlying.display = function(value)
  return "Underlying: "..value
end

-- Dissect: Underlying
cboe_c1options_multicasttop_pitch_v1_2_64.underlying.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.underlying.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.underlying.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.underlying, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_c1options_multicasttop_pitch_v1_2_64.unit = {}

-- Size: Unit
cboe_c1options_multicasttop_pitch_v1_2_64.unit.size = 1

-- Parse: Unit
cboe_c1options_multicasttop_pitch_v1_2_64.unit.parse = TvbRange.uint

-- Display: Unit
cboe_c1options_multicasttop_pitch_v1_2_64.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_c1options_multicasttop_pitch_v1_2_64.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.unit.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.unit.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper Strike Price: SOQ upper strike price.

cboe_c1options_multicasttop_pitch_v1_2_64.upper_strike_price = {}

-- Size: Upper Strike Price
cboe_c1options_multicasttop_pitch_v1_2_64.upper_strike_price.size = 8

-- Parse: Upper Strike Price
cboe_c1options_multicasttop_pitch_v1_2_64.upper_strike_price.parse = TvbRange.le_uint64

-- Display: Upper Strike Price
cboe_c1options_multicasttop_pitch_v1_2_64.upper_strike_price.display = function(value)
  return "Upper Strike Price: "..value
end

-- Translate: Upper Strike Price
cboe_c1options_multicasttop_pitch_v1_2_64.upper_strike_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Upper Strike Price
cboe_c1options_multicasttop_pitch_v1_2_64.upper_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.upper_strike_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_multicasttop_pitch_v1_2_64.upper_strike_price.parse(range)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.upper_strike_price.translate(raw)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.upper_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.upper_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Width Type: Q = Max Quote Width (effective 12/07/26), R = Regular, V = Volatility.

cboe_c1options_multicasttop_pitch_v1_2_64.width_type = {}

-- Size: Width Type
cboe_c1options_multicasttop_pitch_v1_2_64.width_type.size = 1

-- Parse: Width Type
cboe_c1options_multicasttop_pitch_v1_2_64.width_type.parse = TvbRange.string

-- Display: Width Type
cboe_c1options_multicasttop_pitch_v1_2_64.width_type.labels = {
  ["Q"] = "Width Type: Max Quote Width (Q)",
  ["R"] = "Width Type: Regular (R)",
  ["V"] = "Width Type: Volatility (V)",
}

cboe_c1options_multicasttop_pitch_v1_2_64.width_type.display = function(value)
  return cboe_c1options_multicasttop_pitch_v1_2_64.width_type.labels[value] or "Width Type: Unknown("..value..")"
end

-- Dissect: Width Type
cboe_c1options_multicasttop_pitch_v1_2_64.width_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.width_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.width_type.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.width_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.width_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

cboe_c1options_multicasttop_pitch_v1_2_64.timestamp = {}

-- Translate: Timestamp
cboe_c1options_multicasttop_pitch_v1_2_64.timestamp.translate = function(time_offset, stored_midnight_reference, stored_time)
  return (UInt64.new(stored_midnight_reference) + stored_time) * 1000000000 + time_offset
end

-- Display: Timestamp
cboe_c1options_multicasttop_pitch_v1_2_64.timestamp.display = function(time_offset, stored_midnight_reference, stored_time)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_midnight_reference + stored_time + math.floor(time_offset / 1000000000)
  local fraction = time_offset % 1000000000

  local format = cboe_c1options_multicasttop_pitch_v1_2_64.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
cboe_c1options_multicasttop_pitch_v1_2_64.timestamp.composite = function(buffer, offset, stored_midnight_reference, stored_time, packet, parent)
  local length = cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.size
  local range = buffer(offset, length)
  local time_offset = range:le_uint()
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.timestamp.translate(time_offset, stored_midnight_reference, stored_time)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.timestamp.display(time_offset, stored_midnight_reference, stored_time)
  parent = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.timestamp, range, value, display)

  cboe_c1options_multicasttop_pitch_v1_2_64.time.generated(stored_time, range, packet, parent)

  display = cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.display(time_offset)
  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.time_offset, range, time_offset, display)

  return offset + length, value
end

-- Dissect: Timestamp
cboe_c1options_multicasttop_pitch_v1_2_64.timestamp.dissect = function(buffer, offset, packet, parent)
  local stored_midnight_reference = cboe_c1options_multicasttop_pitch_v1_2_64.midnight_reference.current
  local stored_time = cboe_c1options_multicasttop_pitch_v1_2_64.time.current

  if stored_midnight_reference ~= nil and stored_time ~= nil then
    return cboe_c1options_multicasttop_pitch_v1_2_64.timestamp.composite(buffer, offset, stored_midnight_reference, stored_time, packet, parent)
  end

  return cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Cboe C1Options MulticastTop Pitch 1.2.64
-----------------------------------------------------------------------

-- ***********************************************************************
-- Constituent Symbol Mapping Message: C1 Options Only. The Constituent Symbol Mapping message is
-- used to communicate which options series (if any) are Constituent Series in a Volatility
-- Settlement Special Opening Quote (SOQ). The message is identical to the Symbol Mapping message
-- with the addition of the SOQ Identifier field, which is set to the CSMi symbol on which the final
-- settlement SOQ value is disseminated. The Constituent Symbol Mapping message is sent as an
-- unsequenced message with one message sent for each Constituent Series in a continuous loop as
-- bandwidth allows.

cboe_c1options_multicasttop_pitch_v1_2_64.constituent_symbol_mapping_message = {}

-- Size: Constituent Symbol Mapping Message
cboe_c1options_multicasttop_pitch_v1_2_64.constituent_symbol_mapping_message.size =
  cboe_c1options_multicasttop_pitch_v1_2_64.feed_symbol.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.osi_symbol.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.symbol_condition.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.underlying.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.soq_identifier.size

-- Display: Constituent Symbol Mapping Message
cboe_c1options_multicasttop_pitch_v1_2_64.constituent_symbol_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Constituent Symbol Mapping Message
cboe_c1options_multicasttop_pitch_v1_2_64.constituent_symbol_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Feed Symbol: Printable ASCII
  index, feed_symbol = cboe_c1options_multicasttop_pitch_v1_2_64.feed_symbol.dissect(buffer, index, packet, parent)

  -- Osi Symbol: Printable ASCII
  index, osi_symbol = cboe_c1options_multicasttop_pitch_v1_2_64.osi_symbol.dissect(buffer, index, packet, parent)

  -- Symbol Condition: Alphanumeric
  index, symbol_condition = cboe_c1options_multicasttop_pitch_v1_2_64.symbol_condition.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = cboe_c1options_multicasttop_pitch_v1_2_64.underlying.dissect(buffer, index, packet, parent)

  -- Soq Identifier: Printable ASCII
  index, soq_identifier = cboe_c1options_multicasttop_pitch_v1_2_64.soq_identifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Constituent Symbol Mapping Message
cboe_c1options_multicasttop_pitch_v1_2_64.constituent_symbol_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.constituent_symbol_mapping_message, buffer(offset, 0))
    local index = cboe_c1options_multicasttop_pitch_v1_2_64.constituent_symbol_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicasttop_pitch_v1_2_64.constituent_symbol_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicasttop_pitch_v1_2_64.constituent_symbol_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Soq Strike Range Update Message: C1 Options Only. The SOQ Strike Range Update message is only
-- available on the C1 Exchange. This message disseminates the minimum and maximum strike prices of
-- the price range used to calculate the Special Opening Quote (SOQ) on a Volatility Settlement
-- date. In the event that multiple distinct SOQ calculations occur on the same day, the applicable
-- SOQ is differentiated by the SOQ Identifier field, which is set to the CSMi symbol on which the
-- final settlement SOQ value is disseminated.

cboe_c1options_multicasttop_pitch_v1_2_64.soq_strike_range_update_message = {}

-- Size: Soq Strike Range Update Message
cboe_c1options_multicasttop_pitch_v1_2_64.soq_strike_range_update_message.size =
  cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.soq_identifier.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.lower_strike_price.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.upper_strike_price.size

-- Display: Soq Strike Range Update Message
cboe_c1options_multicasttop_pitch_v1_2_64.soq_strike_range_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Soq Strike Range Update Message
cboe_c1options_multicasttop_pitch_v1_2_64.soq_strike_range_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicasttop_pitch_v1_2_64.timestamp.dissect(buffer, index, packet, parent)

  -- Soq Identifier: Printable ASCII
  index, soq_identifier = cboe_c1options_multicasttop_pitch_v1_2_64.soq_identifier.dissect(buffer, index, packet, parent)

  -- Lower Strike Price: Binary Long Price
  index, lower_strike_price = cboe_c1options_multicasttop_pitch_v1_2_64.lower_strike_price.dissect(buffer, index, packet, parent)

  -- Upper Strike Price: Binary Long Price
  index, upper_strike_price = cboe_c1options_multicasttop_pitch_v1_2_64.upper_strike_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Soq Strike Range Update Message
cboe_c1options_multicasttop_pitch_v1_2_64.soq_strike_range_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.soq_strike_range_update_message, buffer(offset, 0))
    local index = cboe_c1options_multicasttop_pitch_v1_2_64.soq_strike_range_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicasttop_pitch_v1_2_64.soq_strike_range_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicasttop_pitch_v1_2_64.soq_strike_range_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Session Message: The End of Session message is sent for each unit when the unit shuts
-- down. No more sequenced messages will be delivered for this unit, but heartbeats from the unit
-- may be received.

cboe_c1options_multicasttop_pitch_v1_2_64.end_of_session_message = {}

-- Size: End Of Session Message
cboe_c1options_multicasttop_pitch_v1_2_64.end_of_session_message.size =
  cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.size

-- Display: End Of Session Message
cboe_c1options_multicasttop_pitch_v1_2_64.end_of_session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Session Message
cboe_c1options_multicasttop_pitch_v1_2_64.end_of_session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicasttop_pitch_v1_2_64.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Session Message
cboe_c1options_multicasttop_pitch_v1_2_64.end_of_session_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.end_of_session_message, buffer(offset, 0))
    local index = cboe_c1options_multicasttop_pitch_v1_2_64.end_of_session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicasttop_pitch_v1_2_64.end_of_session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicasttop_pitch_v1_2_64.end_of_session_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Width Update Message: The Width Update message is used to communicate the quote width multiplier
-- for opening collars and for maximum quote width requirements. This message is sent whenever the
-- exchange changes the multiplier intraday on a per-underlying basis.

cboe_c1options_multicasttop_pitch_v1_2_64.width_update_message = {}

-- Size: Width Update Message
cboe_c1options_multicasttop_pitch_v1_2_64.width_update_message.size =
  cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.underlying.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.width_type.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.multiplier.size

-- Display: Width Update Message
cboe_c1options_multicasttop_pitch_v1_2_64.width_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Width Update Message
cboe_c1options_multicasttop_pitch_v1_2_64.width_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicasttop_pitch_v1_2_64.timestamp.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = cboe_c1options_multicasttop_pitch_v1_2_64.underlying.dissect(buffer, index, packet, parent)

  -- Width Type: Alphanumeric
  index, width_type = cboe_c1options_multicasttop_pitch_v1_2_64.width_type.dissect(buffer, index, packet, parent)

  -- Multiplier: Multiplier
  index, multiplier = cboe_c1options_multicasttop_pitch_v1_2_64.multiplier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Width Update Message
cboe_c1options_multicasttop_pitch_v1_2_64.width_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.width_update_message, buffer(offset, 0))
    local index = cboe_c1options_multicasttop_pitch_v1_2_64.width_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicasttop_pitch_v1_2_64.width_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicasttop_pitch_v1_2_64.width_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Message: The Trading Status message is used to indicate the current trading status
-- of an options contract. A Trading Status message will be sent whenever a security's trading
-- status changes. The Trading Status field will be used to represent the status of the RTH (9:30
-- a.m. ET - 4:15 p.m. ET) and Curb sessions. The GTH Trading Status field will be used to represent
-- the status of series that trade during the GTH session. The GTH session runs from 8:15 p.m. to
-- 9:25 a.m. ET for GTH-eligible Products (C1 only).

cboe_c1options_multicasttop_pitch_v1_2_64.trading_status_message = {}

-- Size: Trading Status Message
cboe_c1options_multicasttop_pitch_v1_2_64.trading_status_message.size =
  cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.symbol.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.reserved_2.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.trading_status.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.reserved_1.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.gth_trading_status.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.second_reserved_1.size

-- Display: Trading Status Message
cboe_c1options_multicasttop_pitch_v1_2_64.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
cboe_c1options_multicasttop_pitch_v1_2_64.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicasttop_pitch_v1_2_64.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_c1options_multicasttop_pitch_v1_2_64.symbol.dissect(buffer, index, packet, parent)

  -- Reserved 2: Reserved
  if show.padding then
    index, reserved_2 = cboe_c1options_multicasttop_pitch_v1_2_64.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_multicasttop_pitch_v1_2_64.reserved_2.size
  end

  -- Trading Status: Alpha
  index, trading_status = cboe_c1options_multicasttop_pitch_v1_2_64.trading_status.dissect(buffer, index, packet, parent)

  -- Reserved 1: Reserved
  if show.padding then
    index, reserved_1 = cboe_c1options_multicasttop_pitch_v1_2_64.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_multicasttop_pitch_v1_2_64.reserved_1.size
  end

  -- Gth Trading Status: Alpha
  index, gth_trading_status = cboe_c1options_multicasttop_pitch_v1_2_64.gth_trading_status.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: Reserved
  if show.padding then
    index, second_reserved_1 = cboe_c1options_multicasttop_pitch_v1_2_64.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_multicasttop_pitch_v1_2_64.second_reserved_1.size
  end

  return index
end

-- Dissect: Trading Status Message
cboe_c1options_multicasttop_pitch_v1_2_64.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.trading_status_message, buffer(offset, 0))
    local index = cboe_c1options_multicasttop_pitch_v1_2_64.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicasttop_pitch_v1_2_64.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicasttop_pitch_v1_2_64.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Summary Message: Auction Summary messages are used to disseminate the results of an
-- auction. An Opening or Re-Opening Auction Summary message for each symbol is sent at the
-- conclusion of its Opening or Re-Opening auction and represents the Cboe opening price.

cboe_c1options_multicasttop_pitch_v1_2_64.auction_summary_message = {}

-- Size: Auction Summary Message
cboe_c1options_multicasttop_pitch_v1_2_64.auction_summary_message.size =
  cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.symbol_id.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.auction_type.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.price_long.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.quantity_long.size

-- Display: Auction Summary Message
cboe_c1options_multicasttop_pitch_v1_2_64.auction_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Summary Message
cboe_c1options_multicasttop_pitch_v1_2_64.auction_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicasttop_pitch_v1_2_64.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Id: Printable ASCII
  index, symbol_id = cboe_c1options_multicasttop_pitch_v1_2_64.symbol_id.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_c1options_multicasttop_pitch_v1_2_64.auction_type.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_c1options_multicasttop_pitch_v1_2_64.price_long.dissect(buffer, index, packet, parent)

  -- Quantity Long: Binary
  index, quantity_long = cboe_c1options_multicasttop_pitch_v1_2_64.quantity_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Summary Message
cboe_c1options_multicasttop_pitch_v1_2_64.auction_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.auction_summary_message, buffer(offset, 0))
    local index = cboe_c1options_multicasttop_pitch_v1_2_64.auction_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicasttop_pitch_v1_2_64.auction_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicasttop_pitch_v1_2_64.auction_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Options Auction Update Message: Options Auction Update messages are used to disseminate price and
-- size information and Composite Market bid and offer prices during Opening and Re-Opening (halt)
-- auctions. The Auction Update messages are sent every five seconds during an opening period.

cboe_c1options_multicasttop_pitch_v1_2_64.options_auction_update_message = {}

-- Size: Options Auction Update Message
cboe_c1options_multicasttop_pitch_v1_2_64.options_auction_update_message.size =
  cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.expanded_symbol.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.auction_type.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.reference_price.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.buy_contracts.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.sell_contracts.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.indicative_price.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.auction_only_price.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.opening_condition.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_bid_price.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_offer_price.size

-- Display: Options Auction Update Message
cboe_c1options_multicasttop_pitch_v1_2_64.options_auction_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Auction Update Message
cboe_c1options_multicasttop_pitch_v1_2_64.options_auction_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicasttop_pitch_v1_2_64.timestamp.dissect(buffer, index, packet, parent)

  -- Expanded Symbol: Printable ASCII
  index, expanded_symbol = cboe_c1options_multicasttop_pitch_v1_2_64.expanded_symbol.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_c1options_multicasttop_pitch_v1_2_64.auction_type.dissect(buffer, index, packet, parent)

  -- Reference Price: Binary Long Price
  index, reference_price = cboe_c1options_multicasttop_pitch_v1_2_64.reference_price.dissect(buffer, index, packet, parent)

  -- Buy Contracts: Binary
  index, buy_contracts = cboe_c1options_multicasttop_pitch_v1_2_64.buy_contracts.dissect(buffer, index, packet, parent)

  -- Sell Contracts: Binary
  index, sell_contracts = cboe_c1options_multicasttop_pitch_v1_2_64.sell_contracts.dissect(buffer, index, packet, parent)

  -- Indicative Price: Binary Long Price
  index, indicative_price = cboe_c1options_multicasttop_pitch_v1_2_64.indicative_price.dissect(buffer, index, packet, parent)

  -- Auction Only Price: Binary Long Price
  index, auction_only_price = cboe_c1options_multicasttop_pitch_v1_2_64.auction_only_price.dissect(buffer, index, packet, parent)

  -- Opening Condition: Alphanumeric
  index, opening_condition = cboe_c1options_multicasttop_pitch_v1_2_64.opening_condition.dissect(buffer, index, packet, parent)

  -- Composite Market Bid Price: Binary Long Price
  index, composite_market_bid_price = cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_bid_price.dissect(buffer, index, packet, parent)

  -- Composite Market Offer Price: Binary Long Price
  index, composite_market_offer_price = cboe_c1options_multicasttop_pitch_v1_2_64.composite_market_offer_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Auction Update Message
cboe_c1options_multicasttop_pitch_v1_2_64.options_auction_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.options_auction_update_message, buffer(offset, 0))
    local index = cboe_c1options_multicasttop_pitch_v1_2_64.options_auction_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicasttop_pitch_v1_2_64.options_auction_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicasttop_pitch_v1_2_64.options_auction_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Top Trade Message: The Top Trade message provides information about executions of orders on the
-- book. Top Trade messages are necessary to calculate execution-based data. Top Trade messages do
-- not alter the book. One or more Single Side Update Expanded or Two Side Update Expanded messages
-- will follow a Top Trade message to reflect the updated book. The Top Trade message sends the
-- trade price, trade quantity, execution id, and trade condition of a trade as well as the
-- cumulative volume for the trading session. The Trade Condition value of X (Trade Break) is sent
-- whenever an execution is broken. Trade breaks will contain the Symbol, Quantity, Price, and
-- Execution Id of the original trade.

cboe_c1options_multicasttop_pitch_v1_2_64.top_trade_message = {}

-- Size: Top Trade Message
cboe_c1options_multicasttop_pitch_v1_2_64.top_trade_message.size =
  cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.symbol.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.quantity_long.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.price_long.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.execution_id.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.total_volume.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.trade_condition.size

-- Display: Top Trade Message
cboe_c1options_multicasttop_pitch_v1_2_64.top_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Top Trade Message
cboe_c1options_multicasttop_pitch_v1_2_64.top_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicasttop_pitch_v1_2_64.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_c1options_multicasttop_pitch_v1_2_64.symbol.dissect(buffer, index, packet, parent)

  -- Quantity Long: Binary
  index, quantity_long = cboe_c1options_multicasttop_pitch_v1_2_64.quantity_long.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_c1options_multicasttop_pitch_v1_2_64.price_long.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_c1options_multicasttop_pitch_v1_2_64.execution_id.dissect(buffer, index, packet, parent)

  -- Total Volume: Binary
  index, total_volume = cboe_c1options_multicasttop_pitch_v1_2_64.total_volume.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_c1options_multicasttop_pitch_v1_2_64.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Top Trade Message
cboe_c1options_multicasttop_pitch_v1_2_64.top_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.top_trade_message, buffer(offset, 0))
    local index = cboe_c1options_multicasttop_pitch_v1_2_64.top_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicasttop_pitch_v1_2_64.top_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicasttop_pitch_v1_2_64.top_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bit Fields: Bit field used in Single Side Update Expanded and Two Side Update Expanded messages.
-- Bit 3 indicates AON (All or None) price level; Bit 4 (C1 Only) indicates the price level is
-- specifically for firm customer quotes.

cboe_c1options_multicasttop_pitch_v1_2_64.bit_fields = {}

-- Size: Bit Fields
cboe_c1options_multicasttop_pitch_v1_2_64.bit_fields.size = 1

-- Parse: Bit Fields
cboe_c1options_multicasttop_pitch_v1_2_64.bit_fields.parse = TvbRange.le_uint

-- Display: Bit Fields
cboe_c1options_multicasttop_pitch_v1_2_64.bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Aon flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Aon"
  end
  -- Is Customer flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Customer"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Bit Fields
cboe_c1options_multicasttop_pitch_v1_2_64.bit_fields.bits = function(range, value, packet, parent)

  -- Reserved Low: 3 Bit
  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.reserved_low, range, value)

  -- Aon: 1 Bit
  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.aon, range, value)

  -- Customer: 1 Bit
  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.customer, range, value)

  -- Reserved High: 3 Bit
  tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.reserved_high, range, value)
end

-- Dissect: Bit Fields
cboe_c1options_multicasttop_pitch_v1_2_64.bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = cboe_c1options_multicasttop_pitch_v1_2_64.bit_fields.size
  local range = buffer(offset, size)
  local value = cboe_c1options_multicasttop_pitch_v1_2_64.bit_fields.parse(range)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.bit_fields.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.bit_fields, range, display)

  if show.structs then
    cboe_c1options_multicasttop_pitch_v1_2_64.bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Two Side Update Expanded Long Message: Two Side Update Expanded (Long) message is used when the
-- Price cannot be represented by a Binary Short Price or the Quantity cannot be represented by an
-- unsigned 16-bit integer.

cboe_c1options_multicasttop_pitch_v1_2_64.two_side_update_expanded_long_message = {}

-- Size: Two Side Update Expanded Long Message
cboe_c1options_multicasttop_pitch_v1_2_64.two_side_update_expanded_long_message.size =
  cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.symbol.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.bit_fields.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_long.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.bid_quantity_long.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.bid_customer_quantity_long.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_long.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.ask_quantity_long.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.ask_customer_quantity_long.size

-- Display: Two Side Update Expanded Long Message
cboe_c1options_multicasttop_pitch_v1_2_64.two_side_update_expanded_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Two Side Update Expanded Long Message
cboe_c1options_multicasttop_pitch_v1_2_64.two_side_update_expanded_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicasttop_pitch_v1_2_64.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_c1options_multicasttop_pitch_v1_2_64.symbol.dissect(buffer, index, packet, parent)

  -- Bit Fields: Struct of 4 fields
  index, bit_fields = cboe_c1options_multicasttop_pitch_v1_2_64.bit_fields.dissect(buffer, index, packet, parent)

  -- Bid Price Long: Binary Long Price
  index, bid_price_long = cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_long.dissect(buffer, index, packet, parent)

  -- Bid Quantity Long: Binary
  index, bid_quantity_long = cboe_c1options_multicasttop_pitch_v1_2_64.bid_quantity_long.dissect(buffer, index, packet, parent)

  -- Bid Customer Quantity Long: Binary
  index, bid_customer_quantity_long = cboe_c1options_multicasttop_pitch_v1_2_64.bid_customer_quantity_long.dissect(buffer, index, packet, parent)

  -- Ask Price Long: Binary Long Price
  index, ask_price_long = cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_long.dissect(buffer, index, packet, parent)

  -- Ask Quantity Long: Binary
  index, ask_quantity_long = cboe_c1options_multicasttop_pitch_v1_2_64.ask_quantity_long.dissect(buffer, index, packet, parent)

  -- Ask Customer Quantity Long: Binary
  index, ask_customer_quantity_long = cboe_c1options_multicasttop_pitch_v1_2_64.ask_customer_quantity_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Two Side Update Expanded Long Message
cboe_c1options_multicasttop_pitch_v1_2_64.two_side_update_expanded_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.two_side_update_expanded_long_message, buffer(offset, 0))
    local index = cboe_c1options_multicasttop_pitch_v1_2_64.two_side_update_expanded_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicasttop_pitch_v1_2_64.two_side_update_expanded_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicasttop_pitch_v1_2_64.two_side_update_expanded_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Two Side Update Expanded Short Message: Two Side Update messages provide an updated price and
-- size for both sides of a Symbol. One Two Side Update message may reflect one or more updates to
-- the inside book that were processed at the same time, but will only be done so in a way that can
-- be arbitrated between A/B feeds. The Two Side Update Expanded (Short) message is used whenever
-- possible.

cboe_c1options_multicasttop_pitch_v1_2_64.two_side_update_expanded_short_message = {}

-- Size: Two Side Update Expanded Short Message
cboe_c1options_multicasttop_pitch_v1_2_64.two_side_update_expanded_short_message.size =
  cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.symbol.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.bit_fields.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_short.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.bid_quantity_short.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.bid_customer_quantity_short.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_short.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.ask_quantity_short.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.ask_customer_quantity_short.size

-- Display: Two Side Update Expanded Short Message
cboe_c1options_multicasttop_pitch_v1_2_64.two_side_update_expanded_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Two Side Update Expanded Short Message
cboe_c1options_multicasttop_pitch_v1_2_64.two_side_update_expanded_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicasttop_pitch_v1_2_64.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_c1options_multicasttop_pitch_v1_2_64.symbol.dissect(buffer, index, packet, parent)

  -- Bit Fields: Struct of 4 fields
  index, bit_fields = cboe_c1options_multicasttop_pitch_v1_2_64.bit_fields.dissect(buffer, index, packet, parent)

  -- Bid Price Short: Binary Short Price
  index, bid_price_short = cboe_c1options_multicasttop_pitch_v1_2_64.bid_price_short.dissect(buffer, index, packet, parent)

  -- Bid Quantity Short: Binary
  index, bid_quantity_short = cboe_c1options_multicasttop_pitch_v1_2_64.bid_quantity_short.dissect(buffer, index, packet, parent)

  -- Bid Customer Quantity Short: Binary
  index, bid_customer_quantity_short = cboe_c1options_multicasttop_pitch_v1_2_64.bid_customer_quantity_short.dissect(buffer, index, packet, parent)

  -- Ask Price Short: Binary Short Price
  index, ask_price_short = cboe_c1options_multicasttop_pitch_v1_2_64.ask_price_short.dissect(buffer, index, packet, parent)

  -- Ask Quantity Short: Binary
  index, ask_quantity_short = cboe_c1options_multicasttop_pitch_v1_2_64.ask_quantity_short.dissect(buffer, index, packet, parent)

  -- Ask Customer Quantity Short: Binary
  index, ask_customer_quantity_short = cboe_c1options_multicasttop_pitch_v1_2_64.ask_customer_quantity_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Two Side Update Expanded Short Message
cboe_c1options_multicasttop_pitch_v1_2_64.two_side_update_expanded_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.two_side_update_expanded_short_message, buffer(offset, 0))
    local index = cboe_c1options_multicasttop_pitch_v1_2_64.two_side_update_expanded_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicasttop_pitch_v1_2_64.two_side_update_expanded_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicasttop_pitch_v1_2_64.two_side_update_expanded_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Update Expanded Long Message: Single Side Update Expanded (Long) message is used when
-- the Price cannot be represented by a Binary Short Price or the Quantity cannot be represented by
-- an unsigned 16-bit integer.

cboe_c1options_multicasttop_pitch_v1_2_64.single_side_update_expanded_long_message = {}

-- Size: Single Side Update Expanded Long Message
cboe_c1options_multicasttop_pitch_v1_2_64.single_side_update_expanded_long_message.size =
  cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.symbol.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.side.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.bit_fields.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.price_long.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.quantity_long.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.customer_quantity_long.size

-- Display: Single Side Update Expanded Long Message
cboe_c1options_multicasttop_pitch_v1_2_64.single_side_update_expanded_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Update Expanded Long Message
cboe_c1options_multicasttop_pitch_v1_2_64.single_side_update_expanded_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicasttop_pitch_v1_2_64.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_c1options_multicasttop_pitch_v1_2_64.symbol.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_multicasttop_pitch_v1_2_64.side.dissect(buffer, index, packet, parent)

  -- Bit Fields: Struct of 4 fields
  index, bit_fields = cboe_c1options_multicasttop_pitch_v1_2_64.bit_fields.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_c1options_multicasttop_pitch_v1_2_64.price_long.dissect(buffer, index, packet, parent)

  -- Quantity Long: Binary
  index, quantity_long = cboe_c1options_multicasttop_pitch_v1_2_64.quantity_long.dissect(buffer, index, packet, parent)

  -- Customer Quantity Long: Binary
  index, customer_quantity_long = cboe_c1options_multicasttop_pitch_v1_2_64.customer_quantity_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Update Expanded Long Message
cboe_c1options_multicasttop_pitch_v1_2_64.single_side_update_expanded_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.single_side_update_expanded_long_message, buffer(offset, 0))
    local index = cboe_c1options_multicasttop_pitch_v1_2_64.single_side_update_expanded_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicasttop_pitch_v1_2_64.single_side_update_expanded_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicasttop_pitch_v1_2_64.single_side_update_expanded_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Update Expanded Short Message: Single Side Update messages provide an updated price
-- and size for a single side of a Symbol. The side is denoted by the Side field. One Single Side
-- Update message may reflect one or more updates to the inside book that were processed at the same
-- time, but will only be done so in a way that can be arbitrated between A/B feeds. The Single Side
-- Update Expanded (Short) message is used whenever possible.

cboe_c1options_multicasttop_pitch_v1_2_64.single_side_update_expanded_short_message = {}

-- Size: Single Side Update Expanded Short Message
cboe_c1options_multicasttop_pitch_v1_2_64.single_side_update_expanded_short_message.size =
  cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.symbol.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.side.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.bit_fields.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.price_short.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.quantity_short.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.customer_quantity_short.size

-- Display: Single Side Update Expanded Short Message
cboe_c1options_multicasttop_pitch_v1_2_64.single_side_update_expanded_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Update Expanded Short Message
cboe_c1options_multicasttop_pitch_v1_2_64.single_side_update_expanded_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicasttop_pitch_v1_2_64.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_c1options_multicasttop_pitch_v1_2_64.symbol.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_multicasttop_pitch_v1_2_64.side.dissect(buffer, index, packet, parent)

  -- Bit Fields: Struct of 4 fields
  index, bit_fields = cboe_c1options_multicasttop_pitch_v1_2_64.bit_fields.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_c1options_multicasttop_pitch_v1_2_64.price_short.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_c1options_multicasttop_pitch_v1_2_64.quantity_short.dissect(buffer, index, packet, parent)

  -- Customer Quantity Short: Binary
  index, customer_quantity_short = cboe_c1options_multicasttop_pitch_v1_2_64.customer_quantity_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Update Expanded Short Message
cboe_c1options_multicasttop_pitch_v1_2_64.single_side_update_expanded_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.single_side_update_expanded_short_message, buffer(offset, 0))
    local index = cboe_c1options_multicasttop_pitch_v1_2_64.single_side_update_expanded_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicasttop_pitch_v1_2_64.single_side_update_expanded_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicasttop_pitch_v1_2_64.single_side_update_expanded_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Mapping Message: A Symbol Mapping message is sent as an unsequenced message. One
-- unsequenced Symbol Mapping message for each Symbol is sent in a continuous loop as bandwidth
-- allows.

cboe_c1options_multicasttop_pitch_v1_2_64.symbol_mapping_message = {}

-- Size: Symbol Mapping Message
cboe_c1options_multicasttop_pitch_v1_2_64.symbol_mapping_message.size =
  cboe_c1options_multicasttop_pitch_v1_2_64.feed_symbol.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.osi_symbol.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.symbol_condition.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.underlying.size

-- Display: Symbol Mapping Message
cboe_c1options_multicasttop_pitch_v1_2_64.symbol_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Mapping Message
cboe_c1options_multicasttop_pitch_v1_2_64.symbol_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Feed Symbol: Printable ASCII
  index, feed_symbol = cboe_c1options_multicasttop_pitch_v1_2_64.feed_symbol.dissect(buffer, index, packet, parent)

  -- Osi Symbol: Printable ASCII
  index, osi_symbol = cboe_c1options_multicasttop_pitch_v1_2_64.osi_symbol.dissect(buffer, index, packet, parent)

  -- Symbol Condition: Alphanumeric
  index, symbol_condition = cboe_c1options_multicasttop_pitch_v1_2_64.symbol_condition.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = cboe_c1options_multicasttop_pitch_v1_2_64.underlying.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Mapping Message
cboe_c1options_multicasttop_pitch_v1_2_64.symbol_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.symbol_mapping_message, buffer(offset, 0))
    local index = cboe_c1options_multicasttop_pitch_v1_2_64.symbol_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicasttop_pitch_v1_2_64.symbol_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicasttop_pitch_v1_2_64.symbol_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unit Clear Message: The Unit Clear message instructs feed recipients to clear all market
-- snapshots for the book in the unit specified in the Sequenced Unit Header. This message will be
-- sent at startup each day. It would also be distributed in certain recovery events such as a data
-- center fail-over.

cboe_c1options_multicasttop_pitch_v1_2_64.unit_clear_message = {}

-- Size: Unit Clear Message
cboe_c1options_multicasttop_pitch_v1_2_64.unit_clear_message.size =
  cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.size

-- Display: Unit Clear Message
cboe_c1options_multicasttop_pitch_v1_2_64.unit_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Clear Message
cboe_c1options_multicasttop_pitch_v1_2_64.unit_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicasttop_pitch_v1_2_64.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Clear Message
cboe_c1options_multicasttop_pitch_v1_2_64.unit_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.unit_clear_message, buffer(offset, 0))
    local index = cboe_c1options_multicasttop_pitch_v1_2_64.unit_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicasttop_pitch_v1_2_64.unit_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicasttop_pitch_v1_2_64.unit_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Message: A Time message is immediately generated and sent when there is a Top event for a
-- given clock second. If there is no Top event for a given clock second, then no Time message is
-- sent for that second. All subsequent time offset fields for the same unit will use the new Time
-- value as the base until another Time message is received for the same unit. The Time field is the
-- number of seconds relative to midnight Eastern Time, which is provided in the Time Reference
-- message. On C1 only, the Time message will also include the Epoch Time field, which is the
-- current time represented as the number of whole seconds since the Epoch (midnight January 1,
-- 1970).

cboe_c1options_multicasttop_pitch_v1_2_64.time_message = {}

-- Size: Time Message
cboe_c1options_multicasttop_pitch_v1_2_64.time_message.size =
  cboe_c1options_multicasttop_pitch_v1_2_64.time.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.epoch_time.size

-- Display: Time Message
cboe_c1options_multicasttop_pitch_v1_2_64.time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Message
cboe_c1options_multicasttop_pitch_v1_2_64.time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary
  index, time = cboe_c1options_multicasttop_pitch_v1_2_64.time.dissect(buffer, index, packet, parent)

  -- Store Time Value
  cboe_c1options_multicasttop_pitch_v1_2_64.time.current = time

  if not packet.visited then
    cboe_c1options_multicasttop_pitch_v1_2_64.conversation.current.time.last = time
  end

  -- Epoch Time: Binary
  index, epoch_time = cboe_c1options_multicasttop_pitch_v1_2_64.epoch_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Time Message
cboe_c1options_multicasttop_pitch_v1_2_64.time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.time_message, buffer(offset, 0))
    local index = cboe_c1options_multicasttop_pitch_v1_2_64.time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicasttop_pitch_v1_2_64.time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicasttop_pitch_v1_2_64.time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Reference Message: C1 Options Only. The Time Reference message is used to provide a midnight
-- reference point for recipients of the feed. It is sent whenever the system starts up and when the
-- system crosses a midnight boundary. All subsequent Time messages for the same unit will use the
-- last Midnight Reference until another Time Reference message is received for that unit. The Time
-- Reference message includes the Trade Date, so most other sequenced messages will not include that
-- information. Time Reference messages will be included in a spin response.

cboe_c1options_multicasttop_pitch_v1_2_64.time_reference_message = {}

-- Size: Time Reference Message
cboe_c1options_multicasttop_pitch_v1_2_64.time_reference_message.size =
  cboe_c1options_multicasttop_pitch_v1_2_64.midnight_reference.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.time.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.time_offset.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.trade_date.size

-- Display: Time Reference Message
cboe_c1options_multicasttop_pitch_v1_2_64.time_reference_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Reference Message
cboe_c1options_multicasttop_pitch_v1_2_64.time_reference_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Midnight Reference: Binary
  index, midnight_reference = cboe_c1options_multicasttop_pitch_v1_2_64.midnight_reference.dissect(buffer, index, packet, parent)

  -- Store Midnight Reference Value
  cboe_c1options_multicasttop_pitch_v1_2_64.midnight_reference.current = midnight_reference

  if not packet.visited then
    cboe_c1options_multicasttop_pitch_v1_2_64.conversation.current.midnight_reference.last = midnight_reference
  end

  -- Time: Binary
  index, time = cboe_c1options_multicasttop_pitch_v1_2_64.time.dissect(buffer, index, packet, parent)

  -- Store Time Value
  cboe_c1options_multicasttop_pitch_v1_2_64.time.current = time

  if not packet.visited then
    cboe_c1options_multicasttop_pitch_v1_2_64.conversation.current.time.last = time
  end

  -- Time Offset: Time Offset
  index, time_offset = cboe_c1options_multicasttop_pitch_v1_2_64.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Binary Date
  index, trade_date = cboe_c1options_multicasttop_pitch_v1_2_64.trade_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Time Reference Message
cboe_c1options_multicasttop_pitch_v1_2_64.time_reference_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.time_reference_message, buffer(offset, 0))
    local index = cboe_c1options_multicasttop_pitch_v1_2_64.time_reference_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicasttop_pitch_v1_2_64.time_reference_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicasttop_pitch_v1_2_64.time_reference_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_c1options_multicasttop_pitch_v1_2_64.payload = {}

-- Dissect: Payload
cboe_c1options_multicasttop_pitch_v1_2_64.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Time Reference Message
  if message_type == 0xB1 then
    return cboe_c1options_multicasttop_pitch_v1_2_64.time_reference_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Time Message
  if message_type == 0x20 then
    return cboe_c1options_multicasttop_pitch_v1_2_64.time_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Unit Clear Message
  if message_type == 0x97 then
    return cboe_c1options_multicasttop_pitch_v1_2_64.unit_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Symbol Mapping Message
  if message_type == 0x2E then
    return cboe_c1options_multicasttop_pitch_v1_2_64.symbol_mapping_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Single Side Update Expanded Short Message
  if message_type == 0xD4 then
    return cboe_c1options_multicasttop_pitch_v1_2_64.single_side_update_expanded_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Single Side Update Expanded Long Message
  if message_type == 0xD5 then
    return cboe_c1options_multicasttop_pitch_v1_2_64.single_side_update_expanded_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Two Side Update Expanded Short Message
  if message_type == 0xD6 then
    return cboe_c1options_multicasttop_pitch_v1_2_64.two_side_update_expanded_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Two Side Update Expanded Long Message
  if message_type == 0xD7 then
    return cboe_c1options_multicasttop_pitch_v1_2_64.two_side_update_expanded_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Top Trade Message
  if message_type == 0xB8 then
    return cboe_c1options_multicasttop_pitch_v1_2_64.top_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Options Auction Update Message
  if message_type == 0xD1 then
    return cboe_c1options_multicasttop_pitch_v1_2_64.options_auction_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Summary Message
  if message_type == 0x96 then
    return cboe_c1options_multicasttop_pitch_v1_2_64.auction_summary_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trading Status Message
  if message_type == 0x31 then
    return cboe_c1options_multicasttop_pitch_v1_2_64.trading_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Width Update Message
  if message_type == 0xD2 then
    return cboe_c1options_multicasttop_pitch_v1_2_64.width_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect End Of Session Message
  if message_type == 0x2D then
    return cboe_c1options_multicasttop_pitch_v1_2_64.end_of_session_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Soq Strike Range Update Message
  if message_type == 0x9D then
    return cboe_c1options_multicasttop_pitch_v1_2_64.soq_strike_range_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Constituent Symbol Mapping Message
  if message_type == 0x9E then
    return cboe_c1options_multicasttop_pitch_v1_2_64.constituent_symbol_mapping_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_c1options_multicasttop_pitch_v1_2_64.message_header = {}

-- Size: Message Header
cboe_c1options_multicasttop_pitch_v1_2_64.message_header.size =
  cboe_c1options_multicasttop_pitch_v1_2_64.message_length.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.message_type.size

-- Display: Message Header
cboe_c1options_multicasttop_pitch_v1_2_64.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_c1options_multicasttop_pitch_v1_2_64.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_c1options_multicasttop_pitch_v1_2_64.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 16 values
  index, message_type = cboe_c1options_multicasttop_pitch_v1_2_64.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_c1options_multicasttop_pitch_v1_2_64.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.message_header, buffer(offset, 0))
    local index = cboe_c1options_multicasttop_pitch_v1_2_64.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicasttop_pitch_v1_2_64.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicasttop_pitch_v1_2_64.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_c1options_multicasttop_pitch_v1_2_64.message = {}

-- Read runtime size of: Message
cboe_c1options_multicasttop_pitch_v1_2_64.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_c1options_multicasttop_pitch_v1_2_64.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_c1options_multicasttop_pitch_v1_2_64.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and cboe_c1options_multicasttop_pitch_v1_2_64.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.message_sequence_number, UInt64.new(cboe_c1options_multicasttop_pitch_v1_2_64.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_c1options_multicasttop_pitch_v1_2_64.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 16 branches
  index = cboe_c1options_multicasttop_pitch_v1_2_64.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_c1options_multicasttop_pitch_v1_2_64.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_c1options_multicasttop_pitch_v1_2_64.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.message, buffer(offset, 0))
    local current = cboe_c1options_multicasttop_pitch_v1_2_64.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_c1options_multicasttop_pitch_v1_2_64.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_c1options_multicasttop_pitch_v1_2_64.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_c1options_multicasttop_pitch_v1_2_64.heartbeat = {}

-- Display: Heartbeat
cboe_c1options_multicasttop_pitch_v1_2_64.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_c1options_multicasttop_pitch_v1_2_64.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_c1options_multicasttop_pitch_v1_2_64.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_c1options_multicasttop_pitch_v1_2_64.messages = {}

-- Dispatch: Messages
cboe_c1options_multicasttop_pitch_v1_2_64.messages.dispatch = {
  [0] = cboe_c1options_multicasttop_pitch_v1_2_64.heartbeat.dissect,
}

-- Dissect: Messages
cboe_c1options_multicasttop_pitch_v1_2_64.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_c1options_multicasttop_pitch_v1_2_64.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_c1options_multicasttop_pitch_v1_2_64.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_c1options_multicasttop_pitch_v1_2_64.packet_header = {}

-- Size: Packet Header
cboe_c1options_multicasttop_pitch_v1_2_64.packet_header.size =
  cboe_c1options_multicasttop_pitch_v1_2_64.length.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.message_count.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.unit.size + 
  cboe_c1options_multicasttop_pitch_v1_2_64.sequence.size

-- Display: Packet Header
cboe_c1options_multicasttop_pitch_v1_2_64.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_c1options_multicasttop_pitch_v1_2_64.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_c1options_multicasttop_pitch_v1_2_64.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_c1options_multicasttop_pitch_v1_2_64.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_c1options_multicasttop_pitch_v1_2_64.unit.dissect(buffer, index, packet, parent)

  -- Sequence: 4 Byte Unsigned Fixed Width Integer
  index, sequence = cboe_c1options_multicasttop_pitch_v1_2_64.sequence.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  cboe_c1options_multicasttop_pitch_v1_2_64.packet_sequence = sequence

  return index
end

-- Dissect: Packet Header
cboe_c1options_multicasttop_pitch_v1_2_64.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64.fields.packet_header, buffer(offset, 0))
    local index = cboe_c1options_multicasttop_pitch_v1_2_64.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_multicasttop_pitch_v1_2_64.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_multicasttop_pitch_v1_2_64.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Udp Packet

cboe_c1options_multicasttop_pitch_v1_2_64.packet = {}

-- Verify required size of Udp packet
cboe_c1options_multicasttop_pitch_v1_2_64.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_c1options_multicasttop_pitch_v1_2_64.packet_header.size
end

-- Dissect Packet
cboe_c1options_multicasttop_pitch_v1_2_64.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = cboe_c1options_multicasttop_pitch_v1_2_64.conversation.data(packet)
  if not packet.visited then
    data.midnight_reference.frames[packet.number] = data.midnight_reference.last
    data.time.frames[packet.number] = data.time.last
    data.time.frames[packet.number] = data.time.last
  end
  cboe_c1options_multicasttop_pitch_v1_2_64.midnight_reference.current = data.midnight_reference.frames[packet.number]
  cboe_c1options_multicasttop_pitch_v1_2_64.time.current = data.time.frames[packet.number]
  cboe_c1options_multicasttop_pitch_v1_2_64.time.current = data.time.frames[packet.number]
  cboe_c1options_multicasttop_pitch_v1_2_64.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_c1options_multicasttop_pitch_v1_2_64.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_c1options_multicasttop_pitch_v1_2_64.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_c1options_multicasttop_pitch_v1_2_64.init()
  cboe_c1options_multicasttop_pitch_v1_2_64.midnight_reference.current = nil
  cboe_c1options_multicasttop_pitch_v1_2_64.time.current = nil
  cboe_c1options_multicasttop_pitch_v1_2_64.conversation.current = nil
  cboe_c1options_multicasttop_pitch_v1_2_64.conversation.flows = {}
end

-- Dissector for Cboe C1Options MulticastTop Pitch 1.2.64
function omi_cboe_c1options_multicasttop_pitch_v1_2_64.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_c1options_multicasttop_pitch_v1_2_64.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_c1options_multicasttop_pitch_v1_2_64, buffer(), omi_cboe_c1options_multicasttop_pitch_v1_2_64.description, "("..buffer:len().." Bytes)")
  return cboe_c1options_multicasttop_pitch_v1_2_64.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe C1Options MulticastTop Pitch 1.2.64 (Udp)
local function omi_cboe_c1options_multicasttop_pitch_v1_2_64_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_c1options_multicasttop_pitch_v1_2_64.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_c1options_multicasttop_pitch_v1_2_64
  omi_cboe_c1options_multicasttop_pitch_v1_2_64.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe C1Options MulticastTop Pitch 1.2.64
omi_cboe_c1options_multicasttop_pitch_v1_2_64:register_heuristic("udp", omi_cboe_c1options_multicasttop_pitch_v1_2_64_udp_heuristic)

-- Register Cboe C1Options MulticastTop Pitch 1.2.64 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cboe_c1options_multicasttop_pitch_v1_2_64)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.2.64
--   Since: 1.2.63
--   Date: Thursday, September 17, 2026
--   Specification: technical-specifications-cboe-titanium-u-s-options-multicast-top-specification.pdf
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
