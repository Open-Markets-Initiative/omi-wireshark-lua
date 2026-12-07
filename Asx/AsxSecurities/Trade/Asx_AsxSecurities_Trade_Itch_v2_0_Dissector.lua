-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Asx AsxSecurities Trade Itch 2.0 Protocol
local omi_asx_asxsecurities_trade_itch_v2_0 = Proto("Omi.Asx.AsxSecurities.Trade.Itch.v2.0", "Asx AsxSecurities Trade Itch 2.0")

-- Protocol table
local asx_asxsecurities_trade_itch_v2_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Asx AsxSecurities Trade Itch 2.0 Fields
omi_asx_asxsecurities_trade_itch_v2_0.fields.ask_quantity = ProtoField.new("Ask Quantity", "asx.asxsecurities.trade.itch.v2.0.askquantity", ftypes.UINT64, nil, nil, nil, "Total Ask Quantity available for execution.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.best_ask_price = ProtoField.new("Best Ask Price", "asx.asxsecurities.trade.itch.v2.0.bestaskprice", ftypes.DOUBLE, nil, nil, nil, "Best Ask Price.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.best_ask_quantity = ProtoField.new("Best Ask Quantity", "asx.asxsecurities.trade.itch.v2.0.bestaskquantity", ftypes.UINT64, nil, nil, nil, "Quantity at Best Ask Price.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.best_bid_price = ProtoField.new("Best Bid Price", "asx.asxsecurities.trade.itch.v2.0.bestbidprice", ftypes.DOUBLE, nil, nil, nil, "Best Bid Price.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.best_bid_quantity = ProtoField.new("Best Bid Quantity", "asx.asxsecurities.trade.itch.v2.0.bestbidquantity", ftypes.UINT64, nil, nil, nil, "Quantity at Best Bid Price.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.bid_quantity = ProtoField.new("Bid Quantity", "asx.asxsecurities.trade.itch.v2.0.bidquantity", ftypes.UINT64, nil, nil, nil, "Total Bid Quantity available for execution.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.block_lot_size = ProtoField.new("Block Lot Size", "asx.asxsecurities.trade.itch.v2.0.blocklotsize", ftypes.UINT32, nil, nil, nil, "Indicates the number of securities that represent a block lot for the order book.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.equilibrium_price = ProtoField.new("Equilibrium Price", "asx.asxsecurities.trade.itch.v2.0.equilibriumprice", ftypes.DOUBLE, nil, nil, nil, "The price at which matching will occur.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.event_code = ProtoField.new("Event Code", "asx.asxsecurities.trade.itch.v2.0.eventcode", ftypes.STRING, nil, nil, nil, "Event code value")
omi_asx_asxsecurities_trade_itch_v2_0.fields.exchange_order_type = ProtoField.new("Exchange Order Type", "asx.asxsecurities.trade.itch.v2.0.exchangeordertype", ftypes.STRING, nil, nil, nil, "Order Attributes")
omi_asx_asxsecurities_trade_itch_v2_0.fields.executed_quantity = ProtoField.new("Executed Quantity", "asx.asxsecurities.trade.itch.v2.0.executedquantity", ftypes.UINT64, nil, nil, nil, "The traded quantity.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.financial_product = ProtoField.new("Financial Product", "asx.asxsecurities.trade.itch.v2.0.financialproduct", ftypes.UINT8, nil, nil, nil, "Financial Product value")
omi_asx_asxsecurities_trade_itch_v2_0.fields.isin = ProtoField.new("Isin", "asx.asxsecurities.trade.itch.v2.0.isin", ftypes.STRING, nil, nil, nil, "ISIN code identifying the instrument.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_1_ratio = ProtoField.new("Leg 1 Ratio", "asx.asxsecurities.trade.itch.v2.0.leg1ratio", ftypes.UINT32, nil, nil, nil, "Relative numbers of contracts in comparison to other legs.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_1_side = ProtoField.new("Leg 1 Side", "asx.asxsecurities.trade.itch.v2.0.leg1side", ftypes.STRING, nil, nil, nil, "Leg 1, Side value")
omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_1_symbol = ProtoField.new("Leg 1 Symbol", "asx.asxsecurities.trade.itch.v2.0.leg1symbol", ftypes.STRING, nil, nil, nil, "The unique series name of the leg.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_2_ratio = ProtoField.new("Leg 2 Ratio", "asx.asxsecurities.trade.itch.v2.0.leg2ratio", ftypes.UINT32, nil, nil, nil, "Relative numbers of contracts in comparison to other legs.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_2_side = ProtoField.new("Leg 2 Side", "asx.asxsecurities.trade.itch.v2.0.leg2side", ftypes.STRING, nil, nil, nil, "Leg 2, Side value")
omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_2_symbol = ProtoField.new("Leg 2 Symbol", "asx.asxsecurities.trade.itch.v2.0.leg2symbol", ftypes.STRING, nil, nil, nil, "The unique series name of the leg.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_3_ratio = ProtoField.new("Leg 3 Ratio", "asx.asxsecurities.trade.itch.v2.0.leg3ratio", ftypes.UINT32, nil, nil, nil, "Relative numbers of contracts in comparison to other legs.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_3_side = ProtoField.new("Leg 3 Side", "asx.asxsecurities.trade.itch.v2.0.leg3side", ftypes.STRING, nil, nil, nil, "Leg 3, Side value")
omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_3_symbol = ProtoField.new("Leg 3 Symbol", "asx.asxsecurities.trade.itch.v2.0.leg3symbol", ftypes.STRING, nil, nil, nil, "The unique series name of the leg.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_4_ratio = ProtoField.new("Leg 4 Ratio", "asx.asxsecurities.trade.itch.v2.0.leg4ratio", ftypes.UINT32, nil, nil, nil, "Relative numbers of contracts in comparison to other legs.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_4_side = ProtoField.new("Leg 4 Side", "asx.asxsecurities.trade.itch.v2.0.leg4side", ftypes.STRING, nil, nil, nil, "Leg 4, Side value")
omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_4_symbol = ProtoField.new("Leg 4 Symbol", "asx.asxsecurities.trade.itch.v2.0.leg4symbol", ftypes.STRING, nil, nil, nil, "The unique series name of the leg.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.long_name = ProtoField.new("Long Name", "asx.asxsecurities.trade.itch.v2.0.longname", ftypes.STRING, nil, nil, nil, "Additional instrument series information. May be blank and may not necessarily be unique across all series (long_ins_id_s in ASX Trade).")
omi_asx_asxsecurities_trade_itch_v2_0.fields.lot_type = ProtoField.new("Lot Type", "asx.asxsecurities.trade.itch.v2.0.lottype", ftypes.UINT8, nil, nil, nil, "Lot Type value")
omi_asx_asxsecurities_trade_itch_v2_0.fields.market_bid = ProtoField.new("Market Bid", "asx.asxsecurities.trade.itch.v2.0.marketbid", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004)
omi_asx_asxsecurities_trade_itch_v2_0.fields.match_id = ProtoField.new("Match Id", "asx.asxsecurities.trade.itch.v2.0.matchid", ftypes.BYTES, nil, nil, nil, "Assigned by the system to each match executed.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.message_count = ProtoField.new("Message Count", "asx.asxsecurities.trade.itch.v2.0.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_asx_asxsecurities_trade_itch_v2_0.fields.message_length = ProtoField.new("Message Length", "asx.asxsecurities.trade.itch.v2.0.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_asx_asxsecurities_trade_itch_v2_0.fields.message_type = ProtoField.new("Message Type", "asx.asxsecurities.trade.itch.v2.0.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_asx_asxsecurities_trade_itch_v2_0.fields.nanoseconds = ProtoField.new("Nanoseconds", "asx.asxsecurities.trade.itch.v2.0.nanoseconds", ftypes.UINT32, nil, nil, nil, "Nanoseconds portion of the timestamp.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.new_order_book_position = ProtoField.new("New Order Book Position", "asx.asxsecurities.trade.itch.v2.0.neworderbookposition", ftypes.UINT32, nil, nil, nil, "New rank within the order book.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.nominal_value = ProtoField.new("Nominal Value", "asx.asxsecurities.trade.itch.v2.0.nominalvalue", ftypes.UINT64)
omi_asx_asxsecurities_trade_itch_v2_0.fields.number_of_decimals_in_nominal_value = ProtoField.new("Number Of Decimals In Nominal Value", "asx.asxsecurities.trade.itch.v2.0.numberofdecimalsinnominalvalue", ftypes.UINT16, nil, nil, nil, "This value defines the number of decimals used in the nominal value for this order book.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.number_of_decimals_in_price = ProtoField.new("Number Of Decimals In Price", "asx.asxsecurities.trade.itch.v2.0.numberofdecimalsinprice", ftypes.UINT16, nil, nil, nil, "This value defines the number of decimals used in price for this order book.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.occurred_at_cross = ProtoField.new("Occurred At Cross", "asx.asxsecurities.trade.itch.v2.0.occurredatcross", ftypes.STRING, nil, nil, nil, "Indicates if an order was executed in an auction")
omi_asx_asxsecurities_trade_itch_v2_0.fields.odd_lot_size = ProtoField.new("Odd Lot Size", "asx.asxsecurities.trade.itch.v2.0.oddlotsize", ftypes.UINT32, nil, nil, nil, "Indicates the number of securities that represent an odd lot for the order book.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.order_book_id = ProtoField.new("Order Book Id", "asx.asxsecurities.trade.itch.v2.0.orderbookid", ftypes.UINT32, nil, nil, nil, "Denotes the primary identifier of an order book (instrument).")
omi_asx_asxsecurities_trade_itch_v2_0.fields.order_book_position = ProtoField.new("Order Book Position", "asx.asxsecurities.trade.itch.v2.0.orderbookposition", ftypes.UINT32, nil, nil, nil, "Rank within the order book. See Building an Order Book View for details.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.order_id = ProtoField.new("Order Id", "asx.asxsecurities.trade.itch.v2.0.orderid", ftypes.UINT64, nil, nil, nil, "The identifier assigned to the new order. Note that the number is only unique per order book and side.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.participant_id = ProtoField.new("Participant Id", "asx.asxsecurities.trade.itch.v2.0.participantid", ftypes.STRING, nil, nil, nil, "Participant identifier associated with the entered order")
omi_asx_asxsecurities_trade_itch_v2_0.fields.participant_id_counterparty = ProtoField.new("Participant Id Counterparty", "asx.asxsecurities.trade.itch.v2.0.participantidcounterparty", ftypes.STRING, nil, nil, nil, "Participant identifier of the counterparty to the execution. Blank for anonymous instruments.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.participant_id_owner = ProtoField.new("Participant Id Owner", "asx.asxsecurities.trade.itch.v2.0.participantidowner", ftypes.STRING, nil, nil, nil, "Participant identifier of the owner of the order. Blank for anonymous instruments.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.price = ProtoField.new("Price", "asx.asxsecurities.trade.itch.v2.0.price", ftypes.DOUBLE, nil, nil, nil, "The price of the new order. Refer to Data Types for field processing notes.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.price_from = ProtoField.new("Price From", "asx.asxsecurities.trade.itch.v2.0.pricefrom", ftypes.DOUBLE, nil, nil, nil, "Start of price range for this entry.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.price_stabilisation = ProtoField.new("Price Stabilisation", "asx.asxsecurities.trade.itch.v2.0.pricestabilisation", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008)
omi_asx_asxsecurities_trade_itch_v2_0.fields.price_to = ProtoField.new("Price To", "asx.asxsecurities.trade.itch.v2.0.priceto", ftypes.DOUBLE, nil, nil, nil, "End of price range for this entry.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.printable = ProtoField.new("Printable", "asx.asxsecurities.trade.itch.v2.0.printable", ftypes.STRING, nil, nil, nil, "Indicates if the execution should be included in trade tickers and volume calculations")
omi_asx_asxsecurities_trade_itch_v2_0.fields.quantity = ProtoField.new("Quantity", "asx.asxsecurities.trade.itch.v2.0.quantity", ftypes.UINT64, nil, nil, nil, "The visible quantity of the order.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.reserved_10_bits = ProtoField.new("Reserved 10 Bits", "asx.asxsecurities.trade.itch.v2.0.reserved10bits", ftypes.UINT16, nil, base.DEC, 0xFFC0, "Reserved bit")
omi_asx_asxsecurities_trade_itch_v2_0.fields.reserved_2_bits = ProtoField.new("Reserved 2 Bits", "asx.asxsecurities.trade.itch.v2.0.reserved2bits", ftypes.UINT16, nil, base.DEC, 0x0003, "Reserved")
omi_asx_asxsecurities_trade_itch_v2_0.fields.reserved_bit = ProtoField.new("Reserved Bit", "asx.asxsecurities.trade.itch.v2.0.reservedbit", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010)
omi_asx_asxsecurities_trade_itch_v2_0.fields.round_lot_size = ProtoField.new("Round Lot Size", "asx.asxsecurities.trade.itch.v2.0.roundlotsize", ftypes.UINT32, nil, nil, nil, "Indicates the number of shares that represent a round lot for the order book.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.second_utc = ProtoField.new("Second", "asx.asxsecurities.trade.itch.v2.0.second.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Unix time (number of seconds since 1970-01-01 00:00:00 UTC).")
omi_asx_asxsecurities_trade_itch_v2_0.fields.second = ProtoField.new("Second", "asx.asxsecurities.trade.itch.v2.0.second", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Unix time (number of seconds since 1970-01-01 00:00:00 UTC).")
omi_asx_asxsecurities_trade_itch_v2_0.fields.sequence_number = ProtoField.new("Sequence Number", "asx.asxsecurities.trade.itch.v2.0.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_asx_asxsecurities_trade_itch_v2_0.fields.session = ProtoField.new("Session", "asx.asxsecurities.trade.itch.v2.0.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_asx_asxsecurities_trade_itch_v2_0.fields.side = ProtoField.new("Side", "asx.asxsecurities.trade.itch.v2.0.side", ftypes.STRING, nil, nil, nil, "The type of order being added.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.state_name = ProtoField.new("State Name", "asx.asxsecurities.trade.itch.v2.0.statename", ftypes.STRING, nil, nil, nil, "Name of the session state.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.symbol = ProtoField.new("Symbol", "asx.asxsecurities.trade.itch.v2.0.symbol", ftypes.STRING, nil, nil, nil, "The unique instrument series name (ins_id_s in ASX Trade).")
omi_asx_asxsecurities_trade_itch_v2_0.fields.tick_size = ProtoField.new("Tick Size", "asx.asxsecurities.trade.itch.v2.0.ticksize", ftypes.UINT64, nil, nil, nil, "Tick Size for the given price range.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.trade_price = ProtoField.new("Trade Price", "asx.asxsecurities.trade.itch.v2.0.tradeprice", ftypes.DOUBLE, nil, nil, nil, "The traded price.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.trading_currency = ProtoField.new("Trading Currency", "asx.asxsecurities.trade.itch.v2.0.tradingcurrency", ftypes.STRING)
omi_asx_asxsecurities_trade_itch_v2_0.fields.undisclosed = ProtoField.new("Undisclosed", "asx.asxsecurities.trade.itch.v2.0.undisclosed", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020)

-- Asx AsxSecurities Trade Itch 2.0 Framing
omi_asx_asxsecurities_trade_itch_v2_0.fields.message = ProtoField.new("Message", "asx.asxsecurities.trade.itch.v2.0.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_asx_asxsecurities_trade_itch_v2_0.fields.message_header = ProtoField.new("Message Header", "asx.asxsecurities.trade.itch.v2.0.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_asx_asxsecurities_trade_itch_v2_0.fields.packet = ProtoField.new("Packet", "asx.asxsecurities.trade.itch.v2.0.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_asx_asxsecurities_trade_itch_v2_0.fields.packet_header = ProtoField.new("Packet Header", "asx.asxsecurities.trade.itch.v2.0.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- Asx AsxSecurities Trade 2.0 Application Messages
omi_asx_asxsecurities_trade_itch_v2_0.fields.add_order_no_participant_id_message = ProtoField.new("Add Order No Participant Id Message", "asx.asxsecurities.trade.itch.v2.0.addordernoparticipantidmessage", ftypes.STRING, nil, nil, nil, "This message will be generated for anonymous instruments in ASX Trade")
omi_asx_asxsecurities_trade_itch_v2_0.fields.add_order_participant_id_message = ProtoField.new("Add Order Participant Id Message", "asx.asxsecurities.trade.itch.v2.0.addorderparticipantidmessage", ftypes.STRING, nil, nil, nil, "This message will be generated for non-anonymous instruments in ASX Trade")
omi_asx_asxsecurities_trade_itch_v2_0.fields.combination_order_book_directory_message = ProtoField.new("Combination Order Book Directory Message", "asx.asxsecurities.trade.itch.v2.0.combinationorderbookdirectorymessage", ftypes.STRING, nil, nil, nil, "The Combination Order Book Directory is a specialised directory message used for combinations. It represents both standard combinations defined by ASX, and tailor-made combinations created by customers.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.equilibrium_price_update_message = ProtoField.new("Equilibrium Price Update Message", "asx.asxsecurities.trade.itch.v2.0.equilibriumpriceupdatemessage", ftypes.STRING, nil, nil, nil, "This message is used when auctions occur. The message provides the changes in equilibrium (auction) price. Note that subtracting the Ask Quantity from the Bid Quantity will yield the Surplus Volume.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.order_book_directory_message = ProtoField.new("Order Book Directory Message", "asx.asxsecurities.trade.itch.v2.0.orderbookdirectorymessage", ftypes.STRING, nil, nil, nil, "At the start of each trading day, Order Book Directory messages are disseminated for all active instruments.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.order_book_state_message = ProtoField.new("Order Book State Message", "asx.asxsecurities.trade.itch.v2.0.orderbookstatemessage", ftypes.STRING, nil, nil, nil, "The Order Book State message relays information on session state changes.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.order_delete_message = ProtoField.new("Order Delete Message", "asx.asxsecurities.trade.itch.v2.0.orderdeletemessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order in the book is deleted. There will be no remaining quantity, so the order should be removed from the book.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.order_executed_message = ProtoField.new("Order Executed Message", "asx.asxsecurities.trade.itch.v2.0.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order in the book is executed in whole or in part.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.order_executed_with_price_message = ProtoField.new("Order Executed With Price Message", "asx.asxsecurities.trade.itch.v2.0.orderexecutedwithpricemessage", ftypes.STRING, nil, nil, nil, "This message is sent when an order in the book is executed in whole or in part with a price different than the initial display price.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.order_replace_message = ProtoField.new("Order Replace Message", "asx.asxsecurities.trade.itch.v2.0.orderreplacemessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order in the book has been replaced. The remaining quantity from the original order is no longer accessible and must be removed.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.seconds_message = ProtoField.new("Seconds Message", "asx.asxsecurities.trade.itch.v2.0.secondsmessage", ftypes.STRING, nil, nil, nil, "This message is sent every second for which at least one ASX ITCH message is being generated. The message contains the number of seconds since the start of 1970-01-01 00:00:00 UTC, also called Unix Time.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.system_event_message = ProtoField.new("System Event Message", "asx.asxsecurities.trade.itch.v2.0.systemeventmessage", ftypes.STRING, nil, nil, nil, "The system event message type is used to signal a market or data feed handler event.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.tick_size_message = ProtoField.new("Tick Size Message", "asx.asxsecurities.trade.itch.v2.0.ticksizemessage", ftypes.STRING, nil, nil, nil, "This message contains information on a tick size for a price range. Together, all Tick Size messages with the same Order Book ID form a complete Tick Size Table. Each order book has a set of Tick Size Table Entries to define its tick size table.")
omi_asx_asxsecurities_trade_itch_v2_0.fields.trade_message = ProtoField.new("Trade Message", "asx.asxsecurities.trade.itch.v2.0.trademessage", ftypes.STRING, nil, nil, nil, "The Trade Message is designed to provide details for executions in dark order books and reporting the individual legs of traded combinations.")

-- Asx AsxSecurities Trade 2.0 Session Messages
omi_asx_asxsecurities_trade_itch_v2_0.fields.end_of_session = ProtoField.new("End Of Session", "asx.asxsecurities.trade.itch.v2.0.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_asx_asxsecurities_trade_itch_v2_0.fields.heartbeat = ProtoField.new("Heartbeat", "asx.asxsecurities.trade.itch.v2.0.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- Asx AsxSecurities Trade Itch 2.0 Generated Fields
omi_asx_asxsecurities_trade_itch_v2_0.fields.message_index = ProtoField.new("Message Index", "asx.asxsecurities.trade.itch.v2.0.messageindex", ftypes.UINT16)
omi_asx_asxsecurities_trade_itch_v2_0.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "asx.asxsecurities.trade.itch.v2.0.messagesequencenumber", ftypes.UINT64)
omi_asx_asxsecurities_trade_itch_v2_0.fields.timestamp = ProtoField.new("Timestamp", "asx.asxsecurities.trade.itch.v2.0.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Asx AsxSecurities Trade Itch 2.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
asx_asxsecurities_trade_itch_v2_0.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Asx AsxSecurities Trade Itch 2.0 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Asx AsxSecurities Trade Itch 2.0 Show Options
omi_asx_asxsecurities_trade_itch_v2_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_asx_asxsecurities_trade_itch_v2_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_asx_asxsecurities_trade_itch_v2_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_asx_asxsecurities_trade_itch_v2_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_asx_asxsecurities_trade_itch_v2_0.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_asx_asxsecurities_trade_itch_v2_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_asx_asxsecurities_trade_itch_v2_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_asx_asxsecurities_trade_itch_v2_0.prefs.show_application_messages then
    show.application_messages = omi_asx_asxsecurities_trade_itch_v2_0.prefs.show_application_messages
  end
  if show.headers ~= omi_asx_asxsecurities_trade_itch_v2_0.prefs.show_headers then
    show.headers = omi_asx_asxsecurities_trade_itch_v2_0.prefs.show_headers
  end
  if show.structs ~= omi_asx_asxsecurities_trade_itch_v2_0.prefs.show_structs then
    show.structs = omi_asx_asxsecurities_trade_itch_v2_0.prefs.show_structs
  end
  if show.indexes ~= omi_asx_asxsecurities_trade_itch_v2_0.prefs.show_indexes then
    show.indexes = omi_asx_asxsecurities_trade_itch_v2_0.prefs.show_indexes
  end
  if show.sequences ~= omi_asx_asxsecurities_trade_itch_v2_0.prefs.show_sequences then
    show.sequences = omi_asx_asxsecurities_trade_itch_v2_0.prefs.show_sequences
  end
  if asx_asxsecurities_trade_itch_v2_0.timestamp_format ~= omi_asx_asxsecurities_trade_itch_v2_0.prefs.timestamp_format then
    asx_asxsecurities_trade_itch_v2_0.timestamp_format = omi_asx_asxsecurities_trade_itch_v2_0.prefs.timestamp_format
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
asx_asxsecurities_trade_itch_v2_0.conversation = {}
asx_asxsecurities_trade_itch_v2_0.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
asx_asxsecurities_trade_itch_v2_0.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
asx_asxsecurities_trade_itch_v2_0.conversation.data = function(packet)
  local key = asx_asxsecurities_trade_itch_v2_0.conversation.key(packet)
  local data = asx_asxsecurities_trade_itch_v2_0.conversation.flows[key]
  if data == nil then
    data = { second = { last = nil, frames = {} } }
    asx_asxsecurities_trade_itch_v2_0.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
asx_asxsecurities_trade_itch_v2_0.conversation.current = nil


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
-- Asx AsxSecurities Trade Itch 2.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Ask Quantity: Total Ask Quantity available for execution.

asx_asxsecurities_trade_itch_v2_0.ask_quantity = {}

-- Size: Ask Quantity
asx_asxsecurities_trade_itch_v2_0.ask_quantity.size = 8

-- Parse: Ask Quantity
asx_asxsecurities_trade_itch_v2_0.ask_quantity.parse = TvbRange.uint64

-- Display: Ask Quantity
asx_asxsecurities_trade_itch_v2_0.ask_quantity.display = function(value)
  return "Ask Quantity: "..value
end

-- Dissect: Ask Quantity
asx_asxsecurities_trade_itch_v2_0.ask_quantity.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.ask_quantity.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.ask_quantity.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.ask_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.ask_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Ask Price: Best Ask Price.

asx_asxsecurities_trade_itch_v2_0.best_ask_price = {}

-- Size: Best Ask Price
asx_asxsecurities_trade_itch_v2_0.best_ask_price.size = 4

-- Parse: Best Ask Price
asx_asxsecurities_trade_itch_v2_0.best_ask_price.parse = TvbRange.int

-- Display: Best Ask Price
asx_asxsecurities_trade_itch_v2_0.best_ask_price.display = function(value)
  return "Best Ask Price: "..value
end

-- Translate: Best Ask Price
asx_asxsecurities_trade_itch_v2_0.best_ask_price.translate = function(raw)
  return raw/100
end

-- Dissect: Best Ask Price
asx_asxsecurities_trade_itch_v2_0.best_ask_price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.best_ask_price.size
  local range = buffer(offset, length)
  local raw = asx_asxsecurities_trade_itch_v2_0.best_ask_price.parse(range)
  local value = asx_asxsecurities_trade_itch_v2_0.best_ask_price.translate(raw)
  local display = asx_asxsecurities_trade_itch_v2_0.best_ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.best_ask_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Ask Quantity: Quantity at Best Ask Price.

asx_asxsecurities_trade_itch_v2_0.best_ask_quantity = {}

-- Size: Best Ask Quantity
asx_asxsecurities_trade_itch_v2_0.best_ask_quantity.size = 8

-- Parse: Best Ask Quantity
asx_asxsecurities_trade_itch_v2_0.best_ask_quantity.parse = TvbRange.uint64

-- Display: Best Ask Quantity
asx_asxsecurities_trade_itch_v2_0.best_ask_quantity.display = function(value)
  return "Best Ask Quantity: "..value
end

-- Dissect: Best Ask Quantity
asx_asxsecurities_trade_itch_v2_0.best_ask_quantity.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.best_ask_quantity.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.best_ask_quantity.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.best_ask_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.best_ask_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Price: Best Bid Price.

asx_asxsecurities_trade_itch_v2_0.best_bid_price = {}

-- Size: Best Bid Price
asx_asxsecurities_trade_itch_v2_0.best_bid_price.size = 4

-- Parse: Best Bid Price
asx_asxsecurities_trade_itch_v2_0.best_bid_price.parse = TvbRange.int

-- Display: Best Bid Price
asx_asxsecurities_trade_itch_v2_0.best_bid_price.display = function(value)
  return "Best Bid Price: "..value
end

-- Translate: Best Bid Price
asx_asxsecurities_trade_itch_v2_0.best_bid_price.translate = function(raw)
  return raw/100
end

-- Dissect: Best Bid Price
asx_asxsecurities_trade_itch_v2_0.best_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.best_bid_price.size
  local range = buffer(offset, length)
  local raw = asx_asxsecurities_trade_itch_v2_0.best_bid_price.parse(range)
  local value = asx_asxsecurities_trade_itch_v2_0.best_bid_price.translate(raw)
  local display = asx_asxsecurities_trade_itch_v2_0.best_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.best_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Quantity: Quantity at Best Bid Price.

asx_asxsecurities_trade_itch_v2_0.best_bid_quantity = {}

-- Size: Best Bid Quantity
asx_asxsecurities_trade_itch_v2_0.best_bid_quantity.size = 8

-- Parse: Best Bid Quantity
asx_asxsecurities_trade_itch_v2_0.best_bid_quantity.parse = TvbRange.uint64

-- Display: Best Bid Quantity
asx_asxsecurities_trade_itch_v2_0.best_bid_quantity.display = function(value)
  return "Best Bid Quantity: "..value
end

-- Dissect: Best Bid Quantity
asx_asxsecurities_trade_itch_v2_0.best_bid_quantity.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.best_bid_quantity.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.best_bid_quantity.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.best_bid_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.best_bid_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Quantity: Total Bid Quantity available for execution.

asx_asxsecurities_trade_itch_v2_0.bid_quantity = {}

-- Size: Bid Quantity
asx_asxsecurities_trade_itch_v2_0.bid_quantity.size = 8

-- Parse: Bid Quantity
asx_asxsecurities_trade_itch_v2_0.bid_quantity.parse = TvbRange.uint64

-- Display: Bid Quantity
asx_asxsecurities_trade_itch_v2_0.bid_quantity.display = function(value)
  return "Bid Quantity: "..value
end

-- Dissect: Bid Quantity
asx_asxsecurities_trade_itch_v2_0.bid_quantity.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.bid_quantity.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.bid_quantity.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.bid_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.bid_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Lot Size: Indicates the number of securities that represent a block lot for the order book.

asx_asxsecurities_trade_itch_v2_0.block_lot_size = {}

-- Size: Block Lot Size
asx_asxsecurities_trade_itch_v2_0.block_lot_size.size = 4

-- Parse: Block Lot Size
asx_asxsecurities_trade_itch_v2_0.block_lot_size.parse = TvbRange.uint

-- Display: Block Lot Size
asx_asxsecurities_trade_itch_v2_0.block_lot_size.display = function(value)
  return "Block Lot Size: "..value
end

-- Dissect: Block Lot Size
asx_asxsecurities_trade_itch_v2_0.block_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.block_lot_size.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.block_lot_size.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.block_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.block_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Equilibrium Price: The price at which matching will occur.

asx_asxsecurities_trade_itch_v2_0.equilibrium_price = {}

-- Size: Equilibrium Price
asx_asxsecurities_trade_itch_v2_0.equilibrium_price.size = 4

-- Parse: Equilibrium Price
asx_asxsecurities_trade_itch_v2_0.equilibrium_price.parse = TvbRange.int

-- Display: Equilibrium Price
asx_asxsecurities_trade_itch_v2_0.equilibrium_price.display = function(value)
  return "Equilibrium Price: "..value
end

-- Translate: Equilibrium Price
asx_asxsecurities_trade_itch_v2_0.equilibrium_price.translate = function(raw)
  return raw/100
end

-- Dissect: Equilibrium Price
asx_asxsecurities_trade_itch_v2_0.equilibrium_price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.equilibrium_price.size
  local range = buffer(offset, length)
  local raw = asx_asxsecurities_trade_itch_v2_0.equilibrium_price.parse(range)
  local value = asx_asxsecurities_trade_itch_v2_0.equilibrium_price.translate(raw)
  local display = asx_asxsecurities_trade_itch_v2_0.equilibrium_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.equilibrium_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: Event code value

asx_asxsecurities_trade_itch_v2_0.event_code = {}

-- Size: Event Code
asx_asxsecurities_trade_itch_v2_0.event_code.size = 1

-- Parse: Event Code
asx_asxsecurities_trade_itch_v2_0.event_code.parse = TvbRange.string

-- Display: Event Code
asx_asxsecurities_trade_itch_v2_0.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["C"] = "Event Code: End Of Messages (C)",
}

asx_asxsecurities_trade_itch_v2_0.event_code.display = function(value)
  return asx_asxsecurities_trade_itch_v2_0.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
asx_asxsecurities_trade_itch_v2_0.event_code.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.event_code.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.event_code.parse(range, ENC_ISO_8859_1)
  local display = asx_asxsecurities_trade_itch_v2_0.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Quantity: The traded quantity.

asx_asxsecurities_trade_itch_v2_0.executed_quantity = {}

-- Size: Executed Quantity
asx_asxsecurities_trade_itch_v2_0.executed_quantity.size = 8

-- Parse: Executed Quantity
asx_asxsecurities_trade_itch_v2_0.executed_quantity.parse = TvbRange.uint64

-- Display: Executed Quantity
asx_asxsecurities_trade_itch_v2_0.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
asx_asxsecurities_trade_itch_v2_0.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.executed_quantity.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.executed_quantity.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Product: Financial Product value

asx_asxsecurities_trade_itch_v2_0.financial_product = {}

-- Size: Financial Product
asx_asxsecurities_trade_itch_v2_0.financial_product.size = 1

-- Parse: Financial Product
asx_asxsecurities_trade_itch_v2_0.financial_product.parse = TvbRange.uint

-- Display: Financial Product
asx_asxsecurities_trade_itch_v2_0.financial_product.labels = {
  [1] = "Financial Product: Option (1)",
  [3] = "Financial Product: Future (3)",
  [5] = "Financial Product: Cash (5)",
  [11] = "Financial Product: Standard Combination (11)",
}

asx_asxsecurities_trade_itch_v2_0.financial_product.display = function(value)
  return asx_asxsecurities_trade_itch_v2_0.financial_product.labels[value] or "Financial Product: Unknown("..value..")"
end

-- Dissect: Financial Product
asx_asxsecurities_trade_itch_v2_0.financial_product.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.financial_product.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.financial_product.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.financial_product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.financial_product, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Isin: ISIN code identifying the instrument.

asx_asxsecurities_trade_itch_v2_0.isin = {}

-- Size: Isin
asx_asxsecurities_trade_itch_v2_0.isin.size = 12

-- Display: Isin
asx_asxsecurities_trade_itch_v2_0.isin.display = function(value)
  return "Isin: "..value
end

-- Dissect: Isin
asx_asxsecurities_trade_itch_v2_0.isin.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_itch_v2_0.isin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.isin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 1 Ratio: Relative numbers of contracts in comparison to other legs.

asx_asxsecurities_trade_itch_v2_0.leg_1_ratio = {}

-- Size: Leg 1 Ratio
asx_asxsecurities_trade_itch_v2_0.leg_1_ratio.size = 4

-- Parse: Leg 1 Ratio
asx_asxsecurities_trade_itch_v2_0.leg_1_ratio.parse = TvbRange.uint

-- Display: Leg 1 Ratio
asx_asxsecurities_trade_itch_v2_0.leg_1_ratio.display = function(value)
  return "Leg 1 Ratio: "..value
end

-- Dissect: Leg 1 Ratio
asx_asxsecurities_trade_itch_v2_0.leg_1_ratio.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.leg_1_ratio.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.leg_1_ratio.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.leg_1_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_1_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 1 Side: Leg 1, Side value

asx_asxsecurities_trade_itch_v2_0.leg_1_side = {}

-- Size: Leg 1 Side
asx_asxsecurities_trade_itch_v2_0.leg_1_side.size = 1

-- Parse: Leg 1 Side
asx_asxsecurities_trade_itch_v2_0.leg_1_side.parse = TvbRange.string

-- Display: Leg 1 Side
asx_asxsecurities_trade_itch_v2_0.leg_1_side.labels = {
  ["B"] = "Leg 1 Side: Buy Leg (B)",
  ["C"] = "Leg 1 Side: Sell Leg (C)",
}

asx_asxsecurities_trade_itch_v2_0.leg_1_side.display = function(value)
  return asx_asxsecurities_trade_itch_v2_0.leg_1_side.labels[value] or "Leg 1 Side: Unknown("..value..")"
end

-- Dissect: Leg 1 Side
asx_asxsecurities_trade_itch_v2_0.leg_1_side.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.leg_1_side.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.leg_1_side.parse(range, ENC_ISO_8859_1)
  local display = asx_asxsecurities_trade_itch_v2_0.leg_1_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_1_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 1 Symbol: The unique series name of the leg.

asx_asxsecurities_trade_itch_v2_0.leg_1_symbol = {}

-- Size: Leg 1 Symbol
asx_asxsecurities_trade_itch_v2_0.leg_1_symbol.size = 32

-- Display: Leg 1 Symbol
asx_asxsecurities_trade_itch_v2_0.leg_1_symbol.display = function(value)
  return "Leg 1 Symbol: "..value
end

-- Dissect: Leg 1 Symbol
asx_asxsecurities_trade_itch_v2_0.leg_1_symbol.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.leg_1_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_itch_v2_0.leg_1_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_1_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 2 Ratio: Relative numbers of contracts in comparison to other legs.

asx_asxsecurities_trade_itch_v2_0.leg_2_ratio = {}

-- Size: Leg 2 Ratio
asx_asxsecurities_trade_itch_v2_0.leg_2_ratio.size = 4

-- Parse: Leg 2 Ratio
asx_asxsecurities_trade_itch_v2_0.leg_2_ratio.parse = TvbRange.uint

-- Display: Leg 2 Ratio
asx_asxsecurities_trade_itch_v2_0.leg_2_ratio.display = function(value)
  return "Leg 2 Ratio: "..value
end

-- Dissect: Leg 2 Ratio
asx_asxsecurities_trade_itch_v2_0.leg_2_ratio.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.leg_2_ratio.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.leg_2_ratio.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.leg_2_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_2_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 2 Side: Leg 2, Side value

asx_asxsecurities_trade_itch_v2_0.leg_2_side = {}

-- Size: Leg 2 Side
asx_asxsecurities_trade_itch_v2_0.leg_2_side.size = 1

-- Parse: Leg 2 Side
asx_asxsecurities_trade_itch_v2_0.leg_2_side.parse = TvbRange.string

-- Display: Leg 2 Side
asx_asxsecurities_trade_itch_v2_0.leg_2_side.labels = {
  ["B"] = "Leg 2 Side: Buy Leg (B)",
  ["C"] = "Leg 2 Side: Sell Leg (C)",
}

asx_asxsecurities_trade_itch_v2_0.leg_2_side.display = function(value)
  return asx_asxsecurities_trade_itch_v2_0.leg_2_side.labels[value] or "Leg 2 Side: Unknown("..value..")"
end

-- Dissect: Leg 2 Side
asx_asxsecurities_trade_itch_v2_0.leg_2_side.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.leg_2_side.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.leg_2_side.parse(range, ENC_ISO_8859_1)
  local display = asx_asxsecurities_trade_itch_v2_0.leg_2_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_2_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 2 Symbol: The unique series name of the leg.

asx_asxsecurities_trade_itch_v2_0.leg_2_symbol = {}

-- Size: Leg 2 Symbol
asx_asxsecurities_trade_itch_v2_0.leg_2_symbol.size = 32

-- Display: Leg 2 Symbol
asx_asxsecurities_trade_itch_v2_0.leg_2_symbol.display = function(value)
  return "Leg 2 Symbol: "..value
end

-- Dissect: Leg 2 Symbol
asx_asxsecurities_trade_itch_v2_0.leg_2_symbol.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.leg_2_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_itch_v2_0.leg_2_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_2_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 3 Ratio: Relative numbers of contracts in comparison to other legs.

asx_asxsecurities_trade_itch_v2_0.leg_3_ratio = {}

-- Size: Leg 3 Ratio
asx_asxsecurities_trade_itch_v2_0.leg_3_ratio.size = 4

-- Parse: Leg 3 Ratio
asx_asxsecurities_trade_itch_v2_0.leg_3_ratio.parse = TvbRange.uint

-- Display: Leg 3 Ratio
asx_asxsecurities_trade_itch_v2_0.leg_3_ratio.display = function(value)
  return "Leg 3 Ratio: "..value
end

-- Dissect: Leg 3 Ratio
asx_asxsecurities_trade_itch_v2_0.leg_3_ratio.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.leg_3_ratio.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.leg_3_ratio.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.leg_3_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_3_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 3 Side: Leg 3, Side value

asx_asxsecurities_trade_itch_v2_0.leg_3_side = {}

-- Size: Leg 3 Side
asx_asxsecurities_trade_itch_v2_0.leg_3_side.size = 1

-- Parse: Leg 3 Side
asx_asxsecurities_trade_itch_v2_0.leg_3_side.parse = TvbRange.string

-- Display: Leg 3 Side
asx_asxsecurities_trade_itch_v2_0.leg_3_side.labels = {
  ["B"] = "Leg 3 Side: Buy Leg (B)",
  ["C"] = "Leg 3 Side: Sell Leg (C)",
  ["?"] = "Leg 3 Side: Not Defined (?)",
}

asx_asxsecurities_trade_itch_v2_0.leg_3_side.display = function(value)
  return asx_asxsecurities_trade_itch_v2_0.leg_3_side.labels[value] or "Leg 3 Side: Unknown("..value..")"
end

-- Dissect: Leg 3 Side
asx_asxsecurities_trade_itch_v2_0.leg_3_side.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.leg_3_side.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.leg_3_side.parse(range, ENC_ISO_8859_1)
  local display = asx_asxsecurities_trade_itch_v2_0.leg_3_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_3_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 3 Symbol: The unique series name of the leg.

asx_asxsecurities_trade_itch_v2_0.leg_3_symbol = {}

-- Size: Leg 3 Symbol
asx_asxsecurities_trade_itch_v2_0.leg_3_symbol.size = 32

-- Display: Leg 3 Symbol
asx_asxsecurities_trade_itch_v2_0.leg_3_symbol.display = function(value)
  return "Leg 3 Symbol: "..value
end

-- Dissect: Leg 3 Symbol
asx_asxsecurities_trade_itch_v2_0.leg_3_symbol.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.leg_3_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_itch_v2_0.leg_3_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_3_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 4 Ratio: Relative numbers of contracts in comparison to other legs.

asx_asxsecurities_trade_itch_v2_0.leg_4_ratio = {}

-- Size: Leg 4 Ratio
asx_asxsecurities_trade_itch_v2_0.leg_4_ratio.size = 4

-- Parse: Leg 4 Ratio
asx_asxsecurities_trade_itch_v2_0.leg_4_ratio.parse = TvbRange.uint

-- Display: Leg 4 Ratio
asx_asxsecurities_trade_itch_v2_0.leg_4_ratio.display = function(value)
  return "Leg 4 Ratio: "..value
end

-- Dissect: Leg 4 Ratio
asx_asxsecurities_trade_itch_v2_0.leg_4_ratio.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.leg_4_ratio.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.leg_4_ratio.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.leg_4_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_4_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 4 Side: Leg 4, Side value

asx_asxsecurities_trade_itch_v2_0.leg_4_side = {}

-- Size: Leg 4 Side
asx_asxsecurities_trade_itch_v2_0.leg_4_side.size = 1

-- Parse: Leg 4 Side
asx_asxsecurities_trade_itch_v2_0.leg_4_side.parse = TvbRange.string

-- Display: Leg 4 Side
asx_asxsecurities_trade_itch_v2_0.leg_4_side.labels = {
  ["B"] = "Leg 4 Side: Buy Leg (B)",
  ["C"] = "Leg 4 Side: Sell Leg (C)",
  ["?"] = "Leg 4 Side: Not Defined (?)",
}

asx_asxsecurities_trade_itch_v2_0.leg_4_side.display = function(value)
  return asx_asxsecurities_trade_itch_v2_0.leg_4_side.labels[value] or "Leg 4 Side: Unknown("..value..")"
end

-- Dissect: Leg 4 Side
asx_asxsecurities_trade_itch_v2_0.leg_4_side.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.leg_4_side.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.leg_4_side.parse(range, ENC_ISO_8859_1)
  local display = asx_asxsecurities_trade_itch_v2_0.leg_4_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_4_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 4 Symbol: The unique series name of the leg.

asx_asxsecurities_trade_itch_v2_0.leg_4_symbol = {}

-- Size: Leg 4 Symbol
asx_asxsecurities_trade_itch_v2_0.leg_4_symbol.size = 32

-- Display: Leg 4 Symbol
asx_asxsecurities_trade_itch_v2_0.leg_4_symbol.display = function(value)
  return "Leg 4 Symbol: "..value
end

-- Dissect: Leg 4 Symbol
asx_asxsecurities_trade_itch_v2_0.leg_4_symbol.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.leg_4_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_itch_v2_0.leg_4_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.leg_4_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Long Name: Additional instrument series information. May be blank and may not necessarily be
-- unique across all series (long_ins_id_s in ASX Trade).

asx_asxsecurities_trade_itch_v2_0.long_name = {}

-- Size: Long Name
asx_asxsecurities_trade_itch_v2_0.long_name.size = 32

-- Display: Long Name
asx_asxsecurities_trade_itch_v2_0.long_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Long Name: No Value"
  end

  return "Long Name: "..value
end

-- Dissect: Long Name
asx_asxsecurities_trade_itch_v2_0.long_name.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.long_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_itch_v2_0.long_name.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Long Name: No Value"
  end

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.long_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Type: Lot Type value

asx_asxsecurities_trade_itch_v2_0.lot_type = {}

-- Size: Lot Type
asx_asxsecurities_trade_itch_v2_0.lot_type.size = 1

-- Parse: Lot Type
asx_asxsecurities_trade_itch_v2_0.lot_type.parse = TvbRange.uint

-- Display: Lot Type
asx_asxsecurities_trade_itch_v2_0.lot_type.labels = {
  [0] = "Lot Type: Undefined (0)",
  [1] = "Lot Type: Odd Lot (1)",
  [2] = "Lot Type: Round Lot (2)",
  [3] = "Lot Type: Block Lot (3)",
  [4] = "Lot Type: All Or None Lot (4)",
}

asx_asxsecurities_trade_itch_v2_0.lot_type.display = function(value)
  return asx_asxsecurities_trade_itch_v2_0.lot_type.labels[value] or "Lot Type: Unknown("..value..")"
end

-- Dissect: Lot Type
asx_asxsecurities_trade_itch_v2_0.lot_type.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.lot_type.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.lot_type.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.lot_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.lot_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Id: Assigned by the system to each match executed.

asx_asxsecurities_trade_itch_v2_0.match_id = {}

-- Size: Match Id
asx_asxsecurities_trade_itch_v2_0.match_id.size = 12

-- Parse: Match Id
asx_asxsecurities_trade_itch_v2_0.match_id.parse = TvbRange.bytes

-- Display: Match Id
asx_asxsecurities_trade_itch_v2_0.match_id.display = function(value)
  return "Match Id: "..value
end

-- Dissect: Match Id
asx_asxsecurities_trade_itch_v2_0.match_id.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.match_id.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.match_id.parse(range):tohex(false, " ")
  local display = asx_asxsecurities_trade_itch_v2_0.match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.match_id, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

asx_asxsecurities_trade_itch_v2_0.message_count = {}

-- Size: Message Count
asx_asxsecurities_trade_itch_v2_0.message_count.size = 2

-- Parse: Message Count
asx_asxsecurities_trade_itch_v2_0.message_count.parse = TvbRange.uint

-- Display: Message Count
asx_asxsecurities_trade_itch_v2_0.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
asx_asxsecurities_trade_itch_v2_0.message_count.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.message_count.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.message_count.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

asx_asxsecurities_trade_itch_v2_0.message_length = {}

-- Size: Message Length
asx_asxsecurities_trade_itch_v2_0.message_length.size = 2

-- Parse: Message Length
asx_asxsecurities_trade_itch_v2_0.message_length.parse = TvbRange.uint

-- Display: Message Length
asx_asxsecurities_trade_itch_v2_0.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
asx_asxsecurities_trade_itch_v2_0.message_length.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.message_length.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.message_length.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

asx_asxsecurities_trade_itch_v2_0.message_type = {}

-- Size: Message Type
asx_asxsecurities_trade_itch_v2_0.message_type.size = 1

-- Parse: Message Type
asx_asxsecurities_trade_itch_v2_0.message_type.parse = TvbRange.string

-- Display: Message Type
asx_asxsecurities_trade_itch_v2_0.message_type.labels = {
  ["T"] = "Message Type: Seconds Message (T)",
  ["R"] = "Message Type: Order Book Directory Message (R)",
  ["M"] = "Message Type: Combination Order Book Directory Message (M)",
  ["L"] = "Message Type: Tick Size Message (L)",
  ["S"] = "Message Type: System Event Message (S)",
  ["O"] = "Message Type: Order Book State Message (O)",
  ["A"] = "Message Type: Add Order No Participant Id Message (A)",
  ["F"] = "Message Type: Add Order Participant Id Message (F)",
  ["E"] = "Message Type: Order Executed Message (E)",
  ["C"] = "Message Type: Order Executed With Price Message (C)",
  ["U"] = "Message Type: Order Replace Message (U)",
  ["D"] = "Message Type: Order Delete Message (D)",
  ["P"] = "Message Type: Trade Message (P)",
  ["Z"] = "Message Type: Equilibrium Price Update Message (Z)",
}

asx_asxsecurities_trade_itch_v2_0.message_type.display = function(value)
  return asx_asxsecurities_trade_itch_v2_0.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
asx_asxsecurities_trade_itch_v2_0.message_type.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.message_type.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.message_type.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Nanoseconds portion of the timestamp.

asx_asxsecurities_trade_itch_v2_0.nanoseconds = {}

-- Size: Nanoseconds
asx_asxsecurities_trade_itch_v2_0.nanoseconds.size = 4

-- Parse: Nanoseconds
asx_asxsecurities_trade_itch_v2_0.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
asx_asxsecurities_trade_itch_v2_0.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
asx_asxsecurities_trade_itch_v2_0.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.nanoseconds.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.nanoseconds.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Order Book Position: New rank within the order book.

asx_asxsecurities_trade_itch_v2_0.new_order_book_position = {}

-- Size: New Order Book Position
asx_asxsecurities_trade_itch_v2_0.new_order_book_position.size = 4

-- Parse: New Order Book Position
asx_asxsecurities_trade_itch_v2_0.new_order_book_position.parse = TvbRange.uint

-- Display: New Order Book Position
asx_asxsecurities_trade_itch_v2_0.new_order_book_position.display = function(value)
  return "New Order Book Position: "..value
end

-- Dissect: New Order Book Position
asx_asxsecurities_trade_itch_v2_0.new_order_book_position.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.new_order_book_position.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.new_order_book_position.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.new_order_book_position.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.new_order_book_position, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nominal Value

asx_asxsecurities_trade_itch_v2_0.nominal_value = {}

-- Size: Nominal Value
asx_asxsecurities_trade_itch_v2_0.nominal_value.size = 8

-- Parse: Nominal Value
asx_asxsecurities_trade_itch_v2_0.nominal_value.parse = TvbRange.uint64

-- Display: Nominal Value
asx_asxsecurities_trade_itch_v2_0.nominal_value.display = function(value)
  return "Nominal Value: "..value
end

-- Dissect: Nominal Value
asx_asxsecurities_trade_itch_v2_0.nominal_value.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.nominal_value.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.nominal_value.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.nominal_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.nominal_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Decimals In Nominal Value: This value defines the number of decimals used in the
-- nominal value for this order book.

asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_nominal_value = {}

-- Size: Number Of Decimals In Nominal Value
asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_nominal_value.size = 2

-- Parse: Number Of Decimals In Nominal Value
asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_nominal_value.parse = TvbRange.uint

-- Display: Number Of Decimals In Nominal Value
asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_nominal_value.display = function(value)
  return "Number Of Decimals In Nominal Value: "..value
end

-- Dissect: Number Of Decimals In Nominal Value
asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_nominal_value.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_nominal_value.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_nominal_value.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_nominal_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.number_of_decimals_in_nominal_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Decimals In Price: This value defines the number of decimals used in price for this
-- order book.

asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_price = {}

-- Size: Number Of Decimals In Price
asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_price.size = 2

-- Parse: Number Of Decimals In Price
asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_price.parse = TvbRange.uint

-- Display: Number Of Decimals In Price
asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_price.display = function(value)
  return "Number Of Decimals In Price: "..value
end

-- Dissect: Number Of Decimals In Price
asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_price.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_price.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.number_of_decimals_in_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Occurred At Cross: Indicates if an order was executed in an auction

asx_asxsecurities_trade_itch_v2_0.occurred_at_cross = {}

-- Size: Occurred At Cross
asx_asxsecurities_trade_itch_v2_0.occurred_at_cross.size = 1

-- Parse: Occurred At Cross
asx_asxsecurities_trade_itch_v2_0.occurred_at_cross.parse = TvbRange.string

-- Display: Occurred At Cross
asx_asxsecurities_trade_itch_v2_0.occurred_at_cross.labels = {
  ["Y"] = "Occurred At Cross: Yes (Y)",
  ["N"] = "Occurred At Cross: No (N)",
}

asx_asxsecurities_trade_itch_v2_0.occurred_at_cross.display = function(value)
  return asx_asxsecurities_trade_itch_v2_0.occurred_at_cross.labels[value] or "Occurred At Cross: Unknown("..value..")"
end

-- Dissect: Occurred At Cross
asx_asxsecurities_trade_itch_v2_0.occurred_at_cross.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.occurred_at_cross.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.occurred_at_cross.parse(range, ENC_ISO_8859_1)
  local display = asx_asxsecurities_trade_itch_v2_0.occurred_at_cross.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.occurred_at_cross, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Size: Indicates the number of securities that represent an odd lot for the order book.

asx_asxsecurities_trade_itch_v2_0.odd_lot_size = {}

-- Size: Odd Lot Size
asx_asxsecurities_trade_itch_v2_0.odd_lot_size.size = 4

-- Parse: Odd Lot Size
asx_asxsecurities_trade_itch_v2_0.odd_lot_size.parse = TvbRange.uint

-- Display: Odd Lot Size
asx_asxsecurities_trade_itch_v2_0.odd_lot_size.display = function(value)
  return "Odd Lot Size: "..value
end

-- Dissect: Odd Lot Size
asx_asxsecurities_trade_itch_v2_0.odd_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.odd_lot_size.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.odd_lot_size.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.odd_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.odd_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Book Id: Denotes the primary identifier of an order book (instrument).

asx_asxsecurities_trade_itch_v2_0.order_book_id = {}

-- Size: Order Book Id
asx_asxsecurities_trade_itch_v2_0.order_book_id.size = 4

-- Parse: Order Book Id
asx_asxsecurities_trade_itch_v2_0.order_book_id.parse = TvbRange.uint

-- Display: Order Book Id
asx_asxsecurities_trade_itch_v2_0.order_book_id.display = function(value)
  return "Order Book Id: "..value
end

-- Dissect: Order Book Id
asx_asxsecurities_trade_itch_v2_0.order_book_id.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.order_book_id.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.order_book_id.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.order_book_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.order_book_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Book Position: Rank within the order book. See Building an Order Book View for details.

asx_asxsecurities_trade_itch_v2_0.order_book_position = {}

-- Size: Order Book Position
asx_asxsecurities_trade_itch_v2_0.order_book_position.size = 4

-- Parse: Order Book Position
asx_asxsecurities_trade_itch_v2_0.order_book_position.parse = TvbRange.uint

-- Display: Order Book Position
asx_asxsecurities_trade_itch_v2_0.order_book_position.display = function(value)
  return "Order Book Position: "..value
end

-- Dissect: Order Book Position
asx_asxsecurities_trade_itch_v2_0.order_book_position.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.order_book_position.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.order_book_position.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.order_book_position.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.order_book_position, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: The identifier assigned to the new order. Note that the number is only unique per order
-- book and side.

asx_asxsecurities_trade_itch_v2_0.order_id = {}

-- Size: Order Id
asx_asxsecurities_trade_itch_v2_0.order_id.size = 8

-- Parse: Order Id
asx_asxsecurities_trade_itch_v2_0.order_id.parse = TvbRange.uint64

-- Display: Order Id
asx_asxsecurities_trade_itch_v2_0.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
asx_asxsecurities_trade_itch_v2_0.order_id.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.order_id.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.order_id.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Participant identifier associated with the entered order

asx_asxsecurities_trade_itch_v2_0.participant_id = {}

-- Size: Participant Id
asx_asxsecurities_trade_itch_v2_0.participant_id.size = 7

-- Display: Participant Id
asx_asxsecurities_trade_itch_v2_0.participant_id.display = function(value)
  return "Participant Id: "..value
end

-- Dissect: Participant Id
asx_asxsecurities_trade_itch_v2_0.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_itch_v2_0.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id Counterparty: Participant identifier of the counterparty to the execution. Blank
-- for anonymous instruments.

asx_asxsecurities_trade_itch_v2_0.participant_id_counterparty = {}

-- Size: Participant Id Counterparty
asx_asxsecurities_trade_itch_v2_0.participant_id_counterparty.size = 7

-- Display: Participant Id Counterparty
asx_asxsecurities_trade_itch_v2_0.participant_id_counterparty.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Participant Id Counterparty: No Value"
  end

  return "Participant Id Counterparty: "..value
end

-- Dissect: Participant Id Counterparty
asx_asxsecurities_trade_itch_v2_0.participant_id_counterparty.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.participant_id_counterparty.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_itch_v2_0.participant_id_counterparty.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Participant Id Counterparty: No Value"
  end

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.participant_id_counterparty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id Owner: Participant identifier of the owner of the order. Blank for anonymous
-- instruments.

asx_asxsecurities_trade_itch_v2_0.participant_id_owner = {}

-- Size: Participant Id Owner
asx_asxsecurities_trade_itch_v2_0.participant_id_owner.size = 7

-- Display: Participant Id Owner
asx_asxsecurities_trade_itch_v2_0.participant_id_owner.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Participant Id Owner: No Value"
  end

  return "Participant Id Owner: "..value
end

-- Dissect: Participant Id Owner
asx_asxsecurities_trade_itch_v2_0.participant_id_owner.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.participant_id_owner.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_itch_v2_0.participant_id_owner.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Participant Id Owner: No Value"
  end

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.participant_id_owner, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: The price of the new order. Refer to Data Types for field processing notes.

asx_asxsecurities_trade_itch_v2_0.price = {}

-- Size: Price
asx_asxsecurities_trade_itch_v2_0.price.size = 4

-- Parse: Price
asx_asxsecurities_trade_itch_v2_0.price.parse = TvbRange.int

-- Display: Price
asx_asxsecurities_trade_itch_v2_0.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
asx_asxsecurities_trade_itch_v2_0.price.translate = function(raw)
  return raw/100
end

-- Dissect: Price
asx_asxsecurities_trade_itch_v2_0.price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.price.size
  local range = buffer(offset, length)
  local raw = asx_asxsecurities_trade_itch_v2_0.price.parse(range)
  local value = asx_asxsecurities_trade_itch_v2_0.price.translate(raw)
  local display = asx_asxsecurities_trade_itch_v2_0.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price From: Start of price range for this entry.

asx_asxsecurities_trade_itch_v2_0.price_from = {}

-- Size: Price From
asx_asxsecurities_trade_itch_v2_0.price_from.size = 4

-- Parse: Price From
asx_asxsecurities_trade_itch_v2_0.price_from.parse = TvbRange.int

-- Display: Price From
asx_asxsecurities_trade_itch_v2_0.price_from.display = function(value)
  return "Price From: "..value
end

-- Translate: Price From
asx_asxsecurities_trade_itch_v2_0.price_from.translate = function(raw)
  return raw/100
end

-- Dissect: Price From
asx_asxsecurities_trade_itch_v2_0.price_from.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.price_from.size
  local range = buffer(offset, length)
  local raw = asx_asxsecurities_trade_itch_v2_0.price_from.parse(range)
  local value = asx_asxsecurities_trade_itch_v2_0.price_from.translate(raw)
  local display = asx_asxsecurities_trade_itch_v2_0.price_from.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.price_from, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price To: End of price range for this entry.

asx_asxsecurities_trade_itch_v2_0.price_to = {}

-- Size: Price To
asx_asxsecurities_trade_itch_v2_0.price_to.size = 4

-- Parse: Price To
asx_asxsecurities_trade_itch_v2_0.price_to.parse = TvbRange.int

-- Display: Price To
asx_asxsecurities_trade_itch_v2_0.price_to.display = function(value)
  return "Price To: "..value
end

-- Translate: Price To
asx_asxsecurities_trade_itch_v2_0.price_to.translate = function(raw)
  return raw/100
end

-- Dissect: Price To
asx_asxsecurities_trade_itch_v2_0.price_to.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.price_to.size
  local range = buffer(offset, length)
  local raw = asx_asxsecurities_trade_itch_v2_0.price_to.parse(range)
  local value = asx_asxsecurities_trade_itch_v2_0.price_to.translate(raw)
  local display = asx_asxsecurities_trade_itch_v2_0.price_to.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.price_to, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Printable: Indicates if the execution should be included in trade tickers and volume calculations

asx_asxsecurities_trade_itch_v2_0.printable = {}

-- Size: Printable
asx_asxsecurities_trade_itch_v2_0.printable.size = 1

-- Parse: Printable
asx_asxsecurities_trade_itch_v2_0.printable.parse = TvbRange.string

-- Display: Printable
asx_asxsecurities_trade_itch_v2_0.printable.labels = {
  ["Y"] = "Printable: Yes (Y)",
  ["N"] = "Printable: No (N)",
}

asx_asxsecurities_trade_itch_v2_0.printable.display = function(value)
  return asx_asxsecurities_trade_itch_v2_0.printable.labels[value] or "Printable: Unknown("..value..")"
end

-- Dissect: Printable
asx_asxsecurities_trade_itch_v2_0.printable.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.printable.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.printable.parse(range, ENC_ISO_8859_1)
  local display = asx_asxsecurities_trade_itch_v2_0.printable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.printable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: The visible quantity of the order.

asx_asxsecurities_trade_itch_v2_0.quantity = {}

-- Size: Quantity
asx_asxsecurities_trade_itch_v2_0.quantity.size = 8

-- Parse: Quantity
asx_asxsecurities_trade_itch_v2_0.quantity.parse = TvbRange.uint64

-- Display: Quantity
asx_asxsecurities_trade_itch_v2_0.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
asx_asxsecurities_trade_itch_v2_0.quantity.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.quantity.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.quantity.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Indicates the number of shares that represent a round lot for the order book.

asx_asxsecurities_trade_itch_v2_0.round_lot_size = {}

-- Size: Round Lot Size
asx_asxsecurities_trade_itch_v2_0.round_lot_size.size = 4

-- Parse: Round Lot Size
asx_asxsecurities_trade_itch_v2_0.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
asx_asxsecurities_trade_itch_v2_0.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
asx_asxsecurities_trade_itch_v2_0.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.round_lot_size.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.round_lot_size.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second: Unix time (number of seconds since 1970-01-01 00:00:00 UTC).

asx_asxsecurities_trade_itch_v2_0.second = {}

-- Size: Second
asx_asxsecurities_trade_itch_v2_0.second.size = 4

-- Parse: Second
asx_asxsecurities_trade_itch_v2_0.second.parse = TvbRange.uint

-- Store: Second
asx_asxsecurities_trade_itch_v2_0.second.current = nil

-- Generated: Second
asx_asxsecurities_trade_itch_v2_0.second.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_asx_asxsecurities_trade_itch_v2_0.fields.second
  if asx_asxsecurities_trade_itch_v2_0.timestamp_format == 3 then field = omi_asx_asxsecurities_trade_itch_v2_0.fields.second_utc end
  local second = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(second)
end

-- Dissect: Second
asx_asxsecurities_trade_itch_v2_0.second.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.second.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.second.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_asx_asxsecurities_trade_itch_v2_0.fields.second
  if asx_asxsecurities_trade_itch_v2_0.timestamp_format == 3 then field = omi_asx_asxsecurities_trade_itch_v2_0.fields.second_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

asx_asxsecurities_trade_itch_v2_0.sequence_number = {}

-- Size: Sequence Number
asx_asxsecurities_trade_itch_v2_0.sequence_number.size = 8

-- Parse: Sequence Number
asx_asxsecurities_trade_itch_v2_0.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
asx_asxsecurities_trade_itch_v2_0.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
asx_asxsecurities_trade_itch_v2_0.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.sequence_number.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.sequence_number.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

asx_asxsecurities_trade_itch_v2_0.session = {}

-- Size: Session
asx_asxsecurities_trade_itch_v2_0.session.size = 10

-- Display: Session
asx_asxsecurities_trade_itch_v2_0.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
asx_asxsecurities_trade_itch_v2_0.session.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.session.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = asx_asxsecurities_trade_itch_v2_0.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: The type of order being added.

asx_asxsecurities_trade_itch_v2_0.side = {}

-- Size: Side
asx_asxsecurities_trade_itch_v2_0.side.size = 1

-- Parse: Side
asx_asxsecurities_trade_itch_v2_0.side.parse = TvbRange.string

-- Display: Side
asx_asxsecurities_trade_itch_v2_0.side.labels = {
  ["S"] = "Side: Sell (S)",
  ["B"] = "Side: Buy (B)",
}

asx_asxsecurities_trade_itch_v2_0.side.display = function(value)
  return asx_asxsecurities_trade_itch_v2_0.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
asx_asxsecurities_trade_itch_v2_0.side.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.side.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.side.parse(range, ENC_ISO_8859_1)
  local display = asx_asxsecurities_trade_itch_v2_0.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- State Name: Name of the session state.

asx_asxsecurities_trade_itch_v2_0.state_name = {}

-- Size: State Name
asx_asxsecurities_trade_itch_v2_0.state_name.size = 20

-- Display: State Name
asx_asxsecurities_trade_itch_v2_0.state_name.display = function(value)
  return "State Name: "..value
end

-- Dissect: State Name
asx_asxsecurities_trade_itch_v2_0.state_name.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.state_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_itch_v2_0.state_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.state_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: The unique instrument series name (ins_id_s in ASX Trade).

asx_asxsecurities_trade_itch_v2_0.symbol = {}

-- Size: Symbol
asx_asxsecurities_trade_itch_v2_0.symbol.size = 32

-- Display: Symbol
asx_asxsecurities_trade_itch_v2_0.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
asx_asxsecurities_trade_itch_v2_0.symbol.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_itch_v2_0.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Size: Tick Size for the given price range.

asx_asxsecurities_trade_itch_v2_0.tick_size = {}

-- Size: Tick Size
asx_asxsecurities_trade_itch_v2_0.tick_size.size = 8

-- Parse: Tick Size
asx_asxsecurities_trade_itch_v2_0.tick_size.parse = TvbRange.uint64

-- Display: Tick Size
asx_asxsecurities_trade_itch_v2_0.tick_size.display = function(value)
  return "Tick Size: "..value
end

-- Dissect: Tick Size
asx_asxsecurities_trade_itch_v2_0.tick_size.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.tick_size.size
  local range = buffer(offset, length)
  local value = asx_asxsecurities_trade_itch_v2_0.tick_size.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.tick_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: The traded price.

asx_asxsecurities_trade_itch_v2_0.trade_price = {}

-- Size: Trade Price
asx_asxsecurities_trade_itch_v2_0.trade_price.size = 4

-- Parse: Trade Price
asx_asxsecurities_trade_itch_v2_0.trade_price.parse = TvbRange.int

-- Display: Trade Price
asx_asxsecurities_trade_itch_v2_0.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
asx_asxsecurities_trade_itch_v2_0.trade_price.translate = function(raw)
  return raw/100
end

-- Dissect: Trade Price
asx_asxsecurities_trade_itch_v2_0.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.trade_price.size
  local range = buffer(offset, length)
  local raw = asx_asxsecurities_trade_itch_v2_0.trade_price.parse(range)
  local value = asx_asxsecurities_trade_itch_v2_0.trade_price.translate(raw)
  local display = asx_asxsecurities_trade_itch_v2_0.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Currency

asx_asxsecurities_trade_itch_v2_0.trading_currency = {}

-- Size: Trading Currency
asx_asxsecurities_trade_itch_v2_0.trading_currency.size = 3

-- Display: Trading Currency
asx_asxsecurities_trade_itch_v2_0.trading_currency.display = function(value)
  return "Trading Currency: "..value
end

-- Dissect: Trading Currency
asx_asxsecurities_trade_itch_v2_0.trading_currency.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.trading_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxsecurities_trade_itch_v2_0.trading_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.trading_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

asx_asxsecurities_trade_itch_v2_0.timestamp = {}

-- Translate: Timestamp
asx_asxsecurities_trade_itch_v2_0.timestamp.translate = function(nanoseconds, stored_second)
  return UInt64.new(stored_second) * 1000000000 + nanoseconds
end

-- Display: Timestamp
asx_asxsecurities_trade_itch_v2_0.timestamp.display = function(nanoseconds, stored_second)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_second + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  local format = asx_asxsecurities_trade_itch_v2_0.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
asx_asxsecurities_trade_itch_v2_0.timestamp.composite = function(buffer, offset, stored_second, packet, parent)
  local length = asx_asxsecurities_trade_itch_v2_0.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:uint()
  local value = asx_asxsecurities_trade_itch_v2_0.timestamp.translate(nanoseconds, stored_second)
  local display = asx_asxsecurities_trade_itch_v2_0.timestamp.display(nanoseconds, stored_second, packet)
  parent = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.timestamp, range, value, display)

  asx_asxsecurities_trade_itch_v2_0.second.generated(stored_second, range, packet, parent)

  display = asx_asxsecurities_trade_itch_v2_0.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
asx_asxsecurities_trade_itch_v2_0.timestamp.dissect = function(buffer, offset, packet, parent)
  if asx_asxsecurities_trade_itch_v2_0.timestamp_format ~= 0 then
    local stored_second = asx_asxsecurities_trade_itch_v2_0.second.current

    if stored_second ~= nil then
      return asx_asxsecurities_trade_itch_v2_0.timestamp.composite(buffer, offset, stored_second, packet, parent)
    end
  end

  return asx_asxsecurities_trade_itch_v2_0.nanoseconds.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Asx AsxSecurities Trade Itch 2.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- Equilibrium Price Update Message: This message is used when auctions occur. The message provides
-- the changes in equilibrium (auction) price. Note that subtracting the Ask Quantity from the Bid
-- Quantity will yield the Surplus Volume.

asx_asxsecurities_trade_itch_v2_0.equilibrium_price_update_message = {}

-- Size: Equilibrium Price Update Message
asx_asxsecurities_trade_itch_v2_0.equilibrium_price_update_message.size =
  asx_asxsecurities_trade_itch_v2_0.nanoseconds.size + 
  asx_asxsecurities_trade_itch_v2_0.order_book_id.size + 
  asx_asxsecurities_trade_itch_v2_0.bid_quantity.size + 
  asx_asxsecurities_trade_itch_v2_0.ask_quantity.size + 
  asx_asxsecurities_trade_itch_v2_0.equilibrium_price.size + 
  asx_asxsecurities_trade_itch_v2_0.best_bid_price.size + 
  asx_asxsecurities_trade_itch_v2_0.best_ask_price.size + 
  asx_asxsecurities_trade_itch_v2_0.best_bid_quantity.size + 
  asx_asxsecurities_trade_itch_v2_0.best_ask_quantity.size

-- Display: Equilibrium Price Update Message
asx_asxsecurities_trade_itch_v2_0.equilibrium_price_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Equilibrium Price Update Message
asx_asxsecurities_trade_itch_v2_0.equilibrium_price_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxsecurities_trade_itch_v2_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = asx_asxsecurities_trade_itch_v2_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Bid Quantity: Numeric
  index, bid_quantity = asx_asxsecurities_trade_itch_v2_0.bid_quantity.dissect(buffer, index, packet, parent)

  -- Ask Quantity: Numeric
  index, ask_quantity = asx_asxsecurities_trade_itch_v2_0.ask_quantity.dissect(buffer, index, packet, parent)

  -- Equilibrium Price: Price
  index, equilibrium_price = asx_asxsecurities_trade_itch_v2_0.equilibrium_price.dissect(buffer, index, packet, parent)

  -- Best Bid Price: Price
  index, best_bid_price = asx_asxsecurities_trade_itch_v2_0.best_bid_price.dissect(buffer, index, packet, parent)

  -- Best Ask Price: Price
  index, best_ask_price = asx_asxsecurities_trade_itch_v2_0.best_ask_price.dissect(buffer, index, packet, parent)

  -- Best Bid Quantity: Numeric
  index, best_bid_quantity = asx_asxsecurities_trade_itch_v2_0.best_bid_quantity.dissect(buffer, index, packet, parent)

  -- Best Ask Quantity: Numeric
  index, best_ask_quantity = asx_asxsecurities_trade_itch_v2_0.best_ask_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Equilibrium Price Update Message
asx_asxsecurities_trade_itch_v2_0.equilibrium_price_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.equilibrium_price_update_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_itch_v2_0.equilibrium_price_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_itch_v2_0.equilibrium_price_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_itch_v2_0.equilibrium_price_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message: The Trade Message is designed to provide details for executions in dark order
-- books and reporting the individual legs of traded combinations.

asx_asxsecurities_trade_itch_v2_0.trade_message = {}

-- Size: Trade Message
asx_asxsecurities_trade_itch_v2_0.trade_message.size =
  asx_asxsecurities_trade_itch_v2_0.nanoseconds.size + 
  asx_asxsecurities_trade_itch_v2_0.match_id.size + 
  asx_asxsecurities_trade_itch_v2_0.side.size + 
  asx_asxsecurities_trade_itch_v2_0.quantity.size + 
  asx_asxsecurities_trade_itch_v2_0.order_book_id.size + 
  asx_asxsecurities_trade_itch_v2_0.trade_price.size + 
  asx_asxsecurities_trade_itch_v2_0.participant_id_owner.size + 
  asx_asxsecurities_trade_itch_v2_0.participant_id_counterparty.size + 
  asx_asxsecurities_trade_itch_v2_0.printable.size + 
  asx_asxsecurities_trade_itch_v2_0.occurred_at_cross.size

-- Display: Trade Message
asx_asxsecurities_trade_itch_v2_0.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
asx_asxsecurities_trade_itch_v2_0.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxsecurities_trade_itch_v2_0.timestamp.dissect(buffer, index, packet, parent)

  -- Match Id: Numeric
  index, match_id = asx_asxsecurities_trade_itch_v2_0.match_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxsecurities_trade_itch_v2_0.side.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = asx_asxsecurities_trade_itch_v2_0.quantity.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = asx_asxsecurities_trade_itch_v2_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = asx_asxsecurities_trade_itch_v2_0.trade_price.dissect(buffer, index, packet, parent)

  -- Participant Id Owner: Alpha
  index, participant_id_owner = asx_asxsecurities_trade_itch_v2_0.participant_id_owner.dissect(buffer, index, packet, parent)

  -- Participant Id Counterparty: Alpha
  index, participant_id_counterparty = asx_asxsecurities_trade_itch_v2_0.participant_id_counterparty.dissect(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = asx_asxsecurities_trade_itch_v2_0.printable.dissect(buffer, index, packet, parent)

  -- Occurred At Cross: Alpha
  index, occurred_at_cross = asx_asxsecurities_trade_itch_v2_0.occurred_at_cross.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
asx_asxsecurities_trade_itch_v2_0.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.trade_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_itch_v2_0.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_itch_v2_0.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_itch_v2_0.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Delete Message: This message is sent whenever an order in the book is deleted. There will
-- be no remaining quantity, so the order should be removed from the book.

asx_asxsecurities_trade_itch_v2_0.order_delete_message = {}

-- Size: Order Delete Message
asx_asxsecurities_trade_itch_v2_0.order_delete_message.size =
  asx_asxsecurities_trade_itch_v2_0.nanoseconds.size + 
  asx_asxsecurities_trade_itch_v2_0.order_id.size + 
  asx_asxsecurities_trade_itch_v2_0.order_book_id.size + 
  asx_asxsecurities_trade_itch_v2_0.side.size

-- Display: Order Delete Message
asx_asxsecurities_trade_itch_v2_0.order_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Delete Message
asx_asxsecurities_trade_itch_v2_0.order_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxsecurities_trade_itch_v2_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = asx_asxsecurities_trade_itch_v2_0.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = asx_asxsecurities_trade_itch_v2_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxsecurities_trade_itch_v2_0.side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Delete Message
asx_asxsecurities_trade_itch_v2_0.order_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.order_delete_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_itch_v2_0.order_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_itch_v2_0.order_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_itch_v2_0.order_delete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Exchange Order Type: Order Attributes

asx_asxsecurities_trade_itch_v2_0.exchange_order_type = {}

-- Size: Exchange Order Type
asx_asxsecurities_trade_itch_v2_0.exchange_order_type.size = 2

-- Parse: Exchange Order Type
asx_asxsecurities_trade_itch_v2_0.exchange_order_type.parse = TvbRange.uint

-- Display: Exchange Order Type
asx_asxsecurities_trade_itch_v2_0.exchange_order_type.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Market Bid flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Market Bid"
  end
  -- Is Price Stabilisation flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Price Stabilisation"
  end
  -- Is Undisclosed flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Undisclosed"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Exchange Order Type
asx_asxsecurities_trade_itch_v2_0.exchange_order_type.bits = function(range, value, packet, parent)

  -- Reserved 2 Bits: 2 Bit
  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.reserved_2_bits, range, value)

  -- Market Bid: 1 Bit
  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.market_bid, range, value)

  -- Price Stabilisation: 1 Bit
  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.price_stabilisation, range, value)

  -- Reserved Bit: 1 Bit
  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.reserved_bit, range, value)

  -- Undisclosed: 1 Bit
  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.undisclosed, range, value)

  -- Reserved 10 Bits: 10 Bit
  tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.reserved_10_bits, range, value)
end

-- Dissect: Exchange Order Type
asx_asxsecurities_trade_itch_v2_0.exchange_order_type.dissect = function(buffer, offset, packet, parent)
  local size = asx_asxsecurities_trade_itch_v2_0.exchange_order_type.size
  local range = buffer(offset, size)
  local value = asx_asxsecurities_trade_itch_v2_0.exchange_order_type.parse(range)
  local display = asx_asxsecurities_trade_itch_v2_0.exchange_order_type.display(range, value, packet, parent)
  local element = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.exchange_order_type, range, display)

  if show.structs then
    asx_asxsecurities_trade_itch_v2_0.exchange_order_type.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Order Replace Message: This message is sent whenever an order in the book has been replaced. The
-- remaining quantity from the original order is no longer accessible and must be removed.

asx_asxsecurities_trade_itch_v2_0.order_replace_message = {}

-- Size: Order Replace Message
asx_asxsecurities_trade_itch_v2_0.order_replace_message.size =
  asx_asxsecurities_trade_itch_v2_0.nanoseconds.size + 
  asx_asxsecurities_trade_itch_v2_0.order_id.size + 
  asx_asxsecurities_trade_itch_v2_0.order_book_id.size + 
  asx_asxsecurities_trade_itch_v2_0.side.size + 
  asx_asxsecurities_trade_itch_v2_0.new_order_book_position.size + 
  asx_asxsecurities_trade_itch_v2_0.quantity.size + 
  asx_asxsecurities_trade_itch_v2_0.price.size + 
  asx_asxsecurities_trade_itch_v2_0.exchange_order_type.size

-- Display: Order Replace Message
asx_asxsecurities_trade_itch_v2_0.order_replace_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replace Message
asx_asxsecurities_trade_itch_v2_0.order_replace_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxsecurities_trade_itch_v2_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = asx_asxsecurities_trade_itch_v2_0.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = asx_asxsecurities_trade_itch_v2_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxsecurities_trade_itch_v2_0.side.dissect(buffer, index, packet, parent)

  -- New Order Book Position: Numeric
  index, new_order_book_position = asx_asxsecurities_trade_itch_v2_0.new_order_book_position.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = asx_asxsecurities_trade_itch_v2_0.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = asx_asxsecurities_trade_itch_v2_0.price.dissect(buffer, index, packet, parent)

  -- Exchange Order Type: Struct of 6 fields
  index, exchange_order_type = asx_asxsecurities_trade_itch_v2_0.exchange_order_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replace Message
asx_asxsecurities_trade_itch_v2_0.order_replace_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.order_replace_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_itch_v2_0.order_replace_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_itch_v2_0.order_replace_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_itch_v2_0.order_replace_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed With Price Message: This message is sent when an order in the book is executed in
-- whole or in part with a price different than the initial display price.

asx_asxsecurities_trade_itch_v2_0.order_executed_with_price_message = {}

-- Size: Order Executed With Price Message
asx_asxsecurities_trade_itch_v2_0.order_executed_with_price_message.size =
  asx_asxsecurities_trade_itch_v2_0.nanoseconds.size + 
  asx_asxsecurities_trade_itch_v2_0.order_id.size + 
  asx_asxsecurities_trade_itch_v2_0.order_book_id.size + 
  asx_asxsecurities_trade_itch_v2_0.side.size + 
  asx_asxsecurities_trade_itch_v2_0.executed_quantity.size + 
  asx_asxsecurities_trade_itch_v2_0.match_id.size + 
  asx_asxsecurities_trade_itch_v2_0.participant_id_owner.size + 
  asx_asxsecurities_trade_itch_v2_0.participant_id_counterparty.size + 
  asx_asxsecurities_trade_itch_v2_0.trade_price.size + 
  asx_asxsecurities_trade_itch_v2_0.occurred_at_cross.size + 
  asx_asxsecurities_trade_itch_v2_0.printable.size

-- Display: Order Executed With Price Message
asx_asxsecurities_trade_itch_v2_0.order_executed_with_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed With Price Message
asx_asxsecurities_trade_itch_v2_0.order_executed_with_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxsecurities_trade_itch_v2_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = asx_asxsecurities_trade_itch_v2_0.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = asx_asxsecurities_trade_itch_v2_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxsecurities_trade_itch_v2_0.side.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Numeric
  index, executed_quantity = asx_asxsecurities_trade_itch_v2_0.executed_quantity.dissect(buffer, index, packet, parent)

  -- Match Id: Numeric
  index, match_id = asx_asxsecurities_trade_itch_v2_0.match_id.dissect(buffer, index, packet, parent)

  -- Participant Id Owner: Alpha
  index, participant_id_owner = asx_asxsecurities_trade_itch_v2_0.participant_id_owner.dissect(buffer, index, packet, parent)

  -- Participant Id Counterparty: Alpha
  index, participant_id_counterparty = asx_asxsecurities_trade_itch_v2_0.participant_id_counterparty.dissect(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = asx_asxsecurities_trade_itch_v2_0.trade_price.dissect(buffer, index, packet, parent)

  -- Occurred At Cross: Alpha
  index, occurred_at_cross = asx_asxsecurities_trade_itch_v2_0.occurred_at_cross.dissect(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = asx_asxsecurities_trade_itch_v2_0.printable.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed With Price Message
asx_asxsecurities_trade_itch_v2_0.order_executed_with_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.order_executed_with_price_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_itch_v2_0.order_executed_with_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_itch_v2_0.order_executed_with_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_itch_v2_0.order_executed_with_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: This message is sent whenever an order in the book is executed in whole
-- or in part.

asx_asxsecurities_trade_itch_v2_0.order_executed_message = {}

-- Size: Order Executed Message
asx_asxsecurities_trade_itch_v2_0.order_executed_message.size =
  asx_asxsecurities_trade_itch_v2_0.nanoseconds.size + 
  asx_asxsecurities_trade_itch_v2_0.order_id.size + 
  asx_asxsecurities_trade_itch_v2_0.order_book_id.size + 
  asx_asxsecurities_trade_itch_v2_0.side.size + 
  asx_asxsecurities_trade_itch_v2_0.executed_quantity.size + 
  asx_asxsecurities_trade_itch_v2_0.match_id.size + 
  asx_asxsecurities_trade_itch_v2_0.participant_id_owner.size + 
  asx_asxsecurities_trade_itch_v2_0.participant_id_counterparty.size

-- Display: Order Executed Message
asx_asxsecurities_trade_itch_v2_0.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
asx_asxsecurities_trade_itch_v2_0.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxsecurities_trade_itch_v2_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = asx_asxsecurities_trade_itch_v2_0.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = asx_asxsecurities_trade_itch_v2_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxsecurities_trade_itch_v2_0.side.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Numeric
  index, executed_quantity = asx_asxsecurities_trade_itch_v2_0.executed_quantity.dissect(buffer, index, packet, parent)

  -- Match Id: Numeric
  index, match_id = asx_asxsecurities_trade_itch_v2_0.match_id.dissect(buffer, index, packet, parent)

  -- Participant Id Owner: Alpha
  index, participant_id_owner = asx_asxsecurities_trade_itch_v2_0.participant_id_owner.dissect(buffer, index, packet, parent)

  -- Participant Id Counterparty: Alpha
  index, participant_id_counterparty = asx_asxsecurities_trade_itch_v2_0.participant_id_counterparty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
asx_asxsecurities_trade_itch_v2_0.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.order_executed_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_itch_v2_0.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_itch_v2_0.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_itch_v2_0.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Participant Id Message: This message will be generated for non-anonymous instruments in
-- ASX Trade

asx_asxsecurities_trade_itch_v2_0.add_order_participant_id_message = {}

-- Size: Add Order Participant Id Message
asx_asxsecurities_trade_itch_v2_0.add_order_participant_id_message.size =
  asx_asxsecurities_trade_itch_v2_0.nanoseconds.size + 
  asx_asxsecurities_trade_itch_v2_0.order_id.size + 
  asx_asxsecurities_trade_itch_v2_0.order_book_id.size + 
  asx_asxsecurities_trade_itch_v2_0.side.size + 
  asx_asxsecurities_trade_itch_v2_0.order_book_position.size + 
  asx_asxsecurities_trade_itch_v2_0.quantity.size + 
  asx_asxsecurities_trade_itch_v2_0.price.size + 
  asx_asxsecurities_trade_itch_v2_0.exchange_order_type.size + 
  asx_asxsecurities_trade_itch_v2_0.lot_type.size + 
  asx_asxsecurities_trade_itch_v2_0.participant_id.size

-- Display: Add Order Participant Id Message
asx_asxsecurities_trade_itch_v2_0.add_order_participant_id_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Participant Id Message
asx_asxsecurities_trade_itch_v2_0.add_order_participant_id_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxsecurities_trade_itch_v2_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = asx_asxsecurities_trade_itch_v2_0.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = asx_asxsecurities_trade_itch_v2_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxsecurities_trade_itch_v2_0.side.dissect(buffer, index, packet, parent)

  -- Order Book Position: Numeric
  index, order_book_position = asx_asxsecurities_trade_itch_v2_0.order_book_position.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = asx_asxsecurities_trade_itch_v2_0.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = asx_asxsecurities_trade_itch_v2_0.price.dissect(buffer, index, packet, parent)

  -- Exchange Order Type: Struct of 6 fields
  index, exchange_order_type = asx_asxsecurities_trade_itch_v2_0.exchange_order_type.dissect(buffer, index, packet, parent)

  -- Lot Type: Numeric
  index, lot_type = asx_asxsecurities_trade_itch_v2_0.lot_type.dissect(buffer, index, packet, parent)

  -- Participant Id: Alpha
  index, participant_id = asx_asxsecurities_trade_itch_v2_0.participant_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Participant Id Message
asx_asxsecurities_trade_itch_v2_0.add_order_participant_id_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.add_order_participant_id_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_itch_v2_0.add_order_participant_id_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_itch_v2_0.add_order_participant_id_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_itch_v2_0.add_order_participant_id_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order No Participant Id Message: This message will be generated for anonymous instruments in
-- ASX Trade

asx_asxsecurities_trade_itch_v2_0.add_order_no_participant_id_message = {}

-- Size: Add Order No Participant Id Message
asx_asxsecurities_trade_itch_v2_0.add_order_no_participant_id_message.size =
  asx_asxsecurities_trade_itch_v2_0.nanoseconds.size + 
  asx_asxsecurities_trade_itch_v2_0.order_id.size + 
  asx_asxsecurities_trade_itch_v2_0.order_book_id.size + 
  asx_asxsecurities_trade_itch_v2_0.side.size + 
  asx_asxsecurities_trade_itch_v2_0.order_book_position.size + 
  asx_asxsecurities_trade_itch_v2_0.quantity.size + 
  asx_asxsecurities_trade_itch_v2_0.price.size + 
  asx_asxsecurities_trade_itch_v2_0.exchange_order_type.size + 
  asx_asxsecurities_trade_itch_v2_0.lot_type.size

-- Display: Add Order No Participant Id Message
asx_asxsecurities_trade_itch_v2_0.add_order_no_participant_id_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order No Participant Id Message
asx_asxsecurities_trade_itch_v2_0.add_order_no_participant_id_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxsecurities_trade_itch_v2_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = asx_asxsecurities_trade_itch_v2_0.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = asx_asxsecurities_trade_itch_v2_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxsecurities_trade_itch_v2_0.side.dissect(buffer, index, packet, parent)

  -- Order Book Position: Numeric
  index, order_book_position = asx_asxsecurities_trade_itch_v2_0.order_book_position.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = asx_asxsecurities_trade_itch_v2_0.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = asx_asxsecurities_trade_itch_v2_0.price.dissect(buffer, index, packet, parent)

  -- Exchange Order Type: Struct of 6 fields
  index, exchange_order_type = asx_asxsecurities_trade_itch_v2_0.exchange_order_type.dissect(buffer, index, packet, parent)

  -- Lot Type: Numeric
  index, lot_type = asx_asxsecurities_trade_itch_v2_0.lot_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order No Participant Id Message
asx_asxsecurities_trade_itch_v2_0.add_order_no_participant_id_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.add_order_no_participant_id_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_itch_v2_0.add_order_no_participant_id_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_itch_v2_0.add_order_no_participant_id_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_itch_v2_0.add_order_no_participant_id_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book State Message: The Order Book State message relays information on session state
-- changes.

asx_asxsecurities_trade_itch_v2_0.order_book_state_message = {}

-- Size: Order Book State Message
asx_asxsecurities_trade_itch_v2_0.order_book_state_message.size =
  asx_asxsecurities_trade_itch_v2_0.nanoseconds.size + 
  asx_asxsecurities_trade_itch_v2_0.order_book_id.size + 
  asx_asxsecurities_trade_itch_v2_0.state_name.size

-- Display: Order Book State Message
asx_asxsecurities_trade_itch_v2_0.order_book_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book State Message
asx_asxsecurities_trade_itch_v2_0.order_book_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxsecurities_trade_itch_v2_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = asx_asxsecurities_trade_itch_v2_0.order_book_id.dissect(buffer, index, packet, parent)

  -- State Name: Alpha
  index, state_name = asx_asxsecurities_trade_itch_v2_0.state_name.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book State Message
asx_asxsecurities_trade_itch_v2_0.order_book_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.order_book_state_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_itch_v2_0.order_book_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_itch_v2_0.order_book_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_itch_v2_0.order_book_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The system event message type is used to signal a market or data feed
-- handler event.

asx_asxsecurities_trade_itch_v2_0.system_event_message = {}

-- Size: System Event Message
asx_asxsecurities_trade_itch_v2_0.system_event_message.size =
  asx_asxsecurities_trade_itch_v2_0.nanoseconds.size + 
  asx_asxsecurities_trade_itch_v2_0.event_code.size

-- Display: System Event Message
asx_asxsecurities_trade_itch_v2_0.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
asx_asxsecurities_trade_itch_v2_0.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxsecurities_trade_itch_v2_0.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = asx_asxsecurities_trade_itch_v2_0.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
asx_asxsecurities_trade_itch_v2_0.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.system_event_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_itch_v2_0.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_itch_v2_0.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_itch_v2_0.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tick Size Message: This message contains information on a tick size for a price range. Together,
-- all Tick Size messages with the same Order Book ID form a complete Tick Size Table. Each order
-- book has a set of Tick Size Table Entries to define its tick size table.

asx_asxsecurities_trade_itch_v2_0.tick_size_message = {}

-- Size: Tick Size Message
asx_asxsecurities_trade_itch_v2_0.tick_size_message.size =
  asx_asxsecurities_trade_itch_v2_0.nanoseconds.size + 
  asx_asxsecurities_trade_itch_v2_0.order_book_id.size + 
  asx_asxsecurities_trade_itch_v2_0.tick_size.size + 
  asx_asxsecurities_trade_itch_v2_0.price_from.size + 
  asx_asxsecurities_trade_itch_v2_0.price_to.size

-- Display: Tick Size Message
asx_asxsecurities_trade_itch_v2_0.tick_size_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tick Size Message
asx_asxsecurities_trade_itch_v2_0.tick_size_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxsecurities_trade_itch_v2_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = asx_asxsecurities_trade_itch_v2_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Tick Size: Numeric
  index, tick_size = asx_asxsecurities_trade_itch_v2_0.tick_size.dissect(buffer, index, packet, parent)

  -- Price From: Price
  index, price_from = asx_asxsecurities_trade_itch_v2_0.price_from.dissect(buffer, index, packet, parent)

  -- Price To: Price
  index, price_to = asx_asxsecurities_trade_itch_v2_0.price_to.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Tick Size Message
asx_asxsecurities_trade_itch_v2_0.tick_size_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.tick_size_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_itch_v2_0.tick_size_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_itch_v2_0.tick_size_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_itch_v2_0.tick_size_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Combination Order Book Directory Message: The Combination Order Book Directory is a specialised
-- directory message used for combinations. It represents both standard combinations defined by ASX,
-- and tailor-made combinations created by customers.

asx_asxsecurities_trade_itch_v2_0.combination_order_book_directory_message = {}

-- Size: Combination Order Book Directory Message
asx_asxsecurities_trade_itch_v2_0.combination_order_book_directory_message.size =
  asx_asxsecurities_trade_itch_v2_0.nanoseconds.size + 
  asx_asxsecurities_trade_itch_v2_0.order_book_id.size + 
  asx_asxsecurities_trade_itch_v2_0.symbol.size + 
  asx_asxsecurities_trade_itch_v2_0.long_name.size + 
  asx_asxsecurities_trade_itch_v2_0.isin.size + 
  asx_asxsecurities_trade_itch_v2_0.financial_product.size + 
  asx_asxsecurities_trade_itch_v2_0.trading_currency.size + 
  asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_price.size + 
  asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_nominal_value.size + 
  asx_asxsecurities_trade_itch_v2_0.odd_lot_size.size + 
  asx_asxsecurities_trade_itch_v2_0.round_lot_size.size + 
  asx_asxsecurities_trade_itch_v2_0.block_lot_size.size + 
  asx_asxsecurities_trade_itch_v2_0.nominal_value.size + 
  asx_asxsecurities_trade_itch_v2_0.leg_1_symbol.size + 
  asx_asxsecurities_trade_itch_v2_0.leg_1_side.size + 
  asx_asxsecurities_trade_itch_v2_0.leg_1_ratio.size + 
  asx_asxsecurities_trade_itch_v2_0.leg_2_symbol.size + 
  asx_asxsecurities_trade_itch_v2_0.leg_2_side.size + 
  asx_asxsecurities_trade_itch_v2_0.leg_2_ratio.size + 
  asx_asxsecurities_trade_itch_v2_0.leg_3_symbol.size + 
  asx_asxsecurities_trade_itch_v2_0.leg_3_side.size + 
  asx_asxsecurities_trade_itch_v2_0.leg_3_ratio.size + 
  asx_asxsecurities_trade_itch_v2_0.leg_4_symbol.size + 
  asx_asxsecurities_trade_itch_v2_0.leg_4_side.size + 
  asx_asxsecurities_trade_itch_v2_0.leg_4_ratio.size

-- Display: Combination Order Book Directory Message
asx_asxsecurities_trade_itch_v2_0.combination_order_book_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Combination Order Book Directory Message
asx_asxsecurities_trade_itch_v2_0.combination_order_book_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxsecurities_trade_itch_v2_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = asx_asxsecurities_trade_itch_v2_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alpha
  index, symbol = asx_asxsecurities_trade_itch_v2_0.symbol.dissect(buffer, index, packet, parent)

  -- Long Name: Alpha
  index, long_name = asx_asxsecurities_trade_itch_v2_0.long_name.dissect(buffer, index, packet, parent)

  -- Isin: Alpha
  index, isin = asx_asxsecurities_trade_itch_v2_0.isin.dissect(buffer, index, packet, parent)

  -- Financial Product: Numeric
  index, financial_product = asx_asxsecurities_trade_itch_v2_0.financial_product.dissect(buffer, index, packet, parent)

  -- Trading Currency: Alpha
  index, trading_currency = asx_asxsecurities_trade_itch_v2_0.trading_currency.dissect(buffer, index, packet, parent)

  -- Number Of Decimals In Price: Numeric
  index, number_of_decimals_in_price = asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_price.dissect(buffer, index, packet, parent)

  -- Number Of Decimals In Nominal Value: Numeric
  index, number_of_decimals_in_nominal_value = asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_nominal_value.dissect(buffer, index, packet, parent)

  -- Odd Lot Size: Numeric
  index, odd_lot_size = asx_asxsecurities_trade_itch_v2_0.odd_lot_size.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Numeric
  index, round_lot_size = asx_asxsecurities_trade_itch_v2_0.round_lot_size.dissect(buffer, index, packet, parent)

  -- Block Lot Size: Numeric
  index, block_lot_size = asx_asxsecurities_trade_itch_v2_0.block_lot_size.dissect(buffer, index, packet, parent)

  -- Nominal Value: Numeric
  index, nominal_value = asx_asxsecurities_trade_itch_v2_0.nominal_value.dissect(buffer, index, packet, parent)

  -- Leg 1 Symbol: Alpha
  index, leg_1_symbol = asx_asxsecurities_trade_itch_v2_0.leg_1_symbol.dissect(buffer, index, packet, parent)

  -- Leg 1 Side: Alpha
  index, leg_1_side = asx_asxsecurities_trade_itch_v2_0.leg_1_side.dissect(buffer, index, packet, parent)

  -- Leg 1 Ratio: Numeric
  index, leg_1_ratio = asx_asxsecurities_trade_itch_v2_0.leg_1_ratio.dissect(buffer, index, packet, parent)

  -- Leg 2 Symbol: Alpha
  index, leg_2_symbol = asx_asxsecurities_trade_itch_v2_0.leg_2_symbol.dissect(buffer, index, packet, parent)

  -- Leg 2 Side: Alpha
  index, leg_2_side = asx_asxsecurities_trade_itch_v2_0.leg_2_side.dissect(buffer, index, packet, parent)

  -- Leg 2 Ratio: Numeric
  index, leg_2_ratio = asx_asxsecurities_trade_itch_v2_0.leg_2_ratio.dissect(buffer, index, packet, parent)

  -- Leg 3 Symbol: Alpha
  index, leg_3_symbol = asx_asxsecurities_trade_itch_v2_0.leg_3_symbol.dissect(buffer, index, packet, parent)

  -- Leg 3 Side: Alpha
  index, leg_3_side = asx_asxsecurities_trade_itch_v2_0.leg_3_side.dissect(buffer, index, packet, parent)

  -- Leg 3 Ratio: Numeric
  index, leg_3_ratio = asx_asxsecurities_trade_itch_v2_0.leg_3_ratio.dissect(buffer, index, packet, parent)

  -- Leg 4 Symbol: Alpha
  index, leg_4_symbol = asx_asxsecurities_trade_itch_v2_0.leg_4_symbol.dissect(buffer, index, packet, parent)

  -- Leg 4 Side: Alpha
  index, leg_4_side = asx_asxsecurities_trade_itch_v2_0.leg_4_side.dissect(buffer, index, packet, parent)

  -- Leg 4 Ratio: Numeric
  index, leg_4_ratio = asx_asxsecurities_trade_itch_v2_0.leg_4_ratio.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Combination Order Book Directory Message
asx_asxsecurities_trade_itch_v2_0.combination_order_book_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.combination_order_book_directory_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_itch_v2_0.combination_order_book_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_itch_v2_0.combination_order_book_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_itch_v2_0.combination_order_book_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book Directory Message: At the start of each trading day, Order Book Directory messages are
-- disseminated for all active instruments.

asx_asxsecurities_trade_itch_v2_0.order_book_directory_message = {}

-- Size: Order Book Directory Message
asx_asxsecurities_trade_itch_v2_0.order_book_directory_message.size =
  asx_asxsecurities_trade_itch_v2_0.nanoseconds.size + 
  asx_asxsecurities_trade_itch_v2_0.order_book_id.size + 
  asx_asxsecurities_trade_itch_v2_0.symbol.size + 
  asx_asxsecurities_trade_itch_v2_0.long_name.size + 
  asx_asxsecurities_trade_itch_v2_0.isin.size + 
  asx_asxsecurities_trade_itch_v2_0.financial_product.size + 
  asx_asxsecurities_trade_itch_v2_0.trading_currency.size + 
  asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_price.size + 
  asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_nominal_value.size + 
  asx_asxsecurities_trade_itch_v2_0.odd_lot_size.size + 
  asx_asxsecurities_trade_itch_v2_0.round_lot_size.size + 
  asx_asxsecurities_trade_itch_v2_0.block_lot_size.size + 
  asx_asxsecurities_trade_itch_v2_0.nominal_value.size

-- Display: Order Book Directory Message
asx_asxsecurities_trade_itch_v2_0.order_book_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Directory Message
asx_asxsecurities_trade_itch_v2_0.order_book_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxsecurities_trade_itch_v2_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = asx_asxsecurities_trade_itch_v2_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alpha
  index, symbol = asx_asxsecurities_trade_itch_v2_0.symbol.dissect(buffer, index, packet, parent)

  -- Long Name: Alpha
  index, long_name = asx_asxsecurities_trade_itch_v2_0.long_name.dissect(buffer, index, packet, parent)

  -- Isin: Alpha
  index, isin = asx_asxsecurities_trade_itch_v2_0.isin.dissect(buffer, index, packet, parent)

  -- Financial Product: Numeric
  index, financial_product = asx_asxsecurities_trade_itch_v2_0.financial_product.dissect(buffer, index, packet, parent)

  -- Trading Currency: Alpha
  index, trading_currency = asx_asxsecurities_trade_itch_v2_0.trading_currency.dissect(buffer, index, packet, parent)

  -- Number Of Decimals In Price: Numeric
  index, number_of_decimals_in_price = asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_price.dissect(buffer, index, packet, parent)

  -- Number Of Decimals In Nominal Value: Numeric
  index, number_of_decimals_in_nominal_value = asx_asxsecurities_trade_itch_v2_0.number_of_decimals_in_nominal_value.dissect(buffer, index, packet, parent)

  -- Odd Lot Size: Numeric
  index, odd_lot_size = asx_asxsecurities_trade_itch_v2_0.odd_lot_size.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Numeric
  index, round_lot_size = asx_asxsecurities_trade_itch_v2_0.round_lot_size.dissect(buffer, index, packet, parent)

  -- Block Lot Size: Numeric
  index, block_lot_size = asx_asxsecurities_trade_itch_v2_0.block_lot_size.dissect(buffer, index, packet, parent)

  -- Nominal Value: Numeric
  index, nominal_value = asx_asxsecurities_trade_itch_v2_0.nominal_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book Directory Message
asx_asxsecurities_trade_itch_v2_0.order_book_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.order_book_directory_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_itch_v2_0.order_book_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_itch_v2_0.order_book_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_itch_v2_0.order_book_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Seconds Message: This message is sent every second for which at least one ASX ITCH message is
-- being generated. The message contains the number of seconds since the start of 1970-01-01
-- 00:00:00 UTC, also called Unix Time.

asx_asxsecurities_trade_itch_v2_0.seconds_message = {}

-- Size: Seconds Message
asx_asxsecurities_trade_itch_v2_0.seconds_message.size =
  asx_asxsecurities_trade_itch_v2_0.second.size

-- Display: Seconds Message
asx_asxsecurities_trade_itch_v2_0.seconds_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Seconds Message
asx_asxsecurities_trade_itch_v2_0.seconds_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Second: Numeric
  index, second = asx_asxsecurities_trade_itch_v2_0.second.dissect(buffer, index, packet, parent)

  -- Store Second Value
  asx_asxsecurities_trade_itch_v2_0.second.current = second

  if not packet.visited then
    asx_asxsecurities_trade_itch_v2_0.conversation.current.second.last = second
  end

  return index
end

-- Dissect: Seconds Message
asx_asxsecurities_trade_itch_v2_0.seconds_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.seconds_message, buffer(offset, 0))
    local index = asx_asxsecurities_trade_itch_v2_0.seconds_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_itch_v2_0.seconds_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_itch_v2_0.seconds_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

asx_asxsecurities_trade_itch_v2_0.payload = {}

-- Dispatch: Payload
asx_asxsecurities_trade_itch_v2_0.payload.dispatch = {
  ["T"] = asx_asxsecurities_trade_itch_v2_0.seconds_message.dissect,
  ["R"] = asx_asxsecurities_trade_itch_v2_0.order_book_directory_message.dissect,
  ["M"] = asx_asxsecurities_trade_itch_v2_0.combination_order_book_directory_message.dissect,
  ["L"] = asx_asxsecurities_trade_itch_v2_0.tick_size_message.dissect,
  ["S"] = asx_asxsecurities_trade_itch_v2_0.system_event_message.dissect,
  ["O"] = asx_asxsecurities_trade_itch_v2_0.order_book_state_message.dissect,
  ["A"] = asx_asxsecurities_trade_itch_v2_0.add_order_no_participant_id_message.dissect,
  ["F"] = asx_asxsecurities_trade_itch_v2_0.add_order_participant_id_message.dissect,
  ["E"] = asx_asxsecurities_trade_itch_v2_0.order_executed_message.dissect,
  ["C"] = asx_asxsecurities_trade_itch_v2_0.order_executed_with_price_message.dissect,
  ["U"] = asx_asxsecurities_trade_itch_v2_0.order_replace_message.dissect,
  ["D"] = asx_asxsecurities_trade_itch_v2_0.order_delete_message.dissect,
  ["P"] = asx_asxsecurities_trade_itch_v2_0.trade_message.dissect,
  ["Z"] = asx_asxsecurities_trade_itch_v2_0.equilibrium_price_update_message.dissect,
}

-- Dissect: Payload
asx_asxsecurities_trade_itch_v2_0.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = asx_asxsecurities_trade_itch_v2_0.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

asx_asxsecurities_trade_itch_v2_0.message_header = {}

-- Size: Message Header
asx_asxsecurities_trade_itch_v2_0.message_header.size =
  asx_asxsecurities_trade_itch_v2_0.message_length.size + 
  asx_asxsecurities_trade_itch_v2_0.message_type.size

-- Display: Message Header
asx_asxsecurities_trade_itch_v2_0.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
asx_asxsecurities_trade_itch_v2_0.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = asx_asxsecurities_trade_itch_v2_0.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 14 values
  index, message_type = asx_asxsecurities_trade_itch_v2_0.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
asx_asxsecurities_trade_itch_v2_0.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.message_header, buffer(offset, 0))
    local index = asx_asxsecurities_trade_itch_v2_0.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_itch_v2_0.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_itch_v2_0.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

asx_asxsecurities_trade_itch_v2_0.message = {}

-- Read runtime size of: Message
asx_asxsecurities_trade_itch_v2_0.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
asx_asxsecurities_trade_itch_v2_0.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
asx_asxsecurities_trade_itch_v2_0.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and asx_asxsecurities_trade_itch_v2_0.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.message_sequence_number, UInt64.new(asx_asxsecurities_trade_itch_v2_0.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = asx_asxsecurities_trade_itch_v2_0.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 14 branches
  index = asx_asxsecurities_trade_itch_v2_0.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
asx_asxsecurities_trade_itch_v2_0.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = asx_asxsecurities_trade_itch_v2_0.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.message, buffer(offset, 0))
    local current = asx_asxsecurities_trade_itch_v2_0.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = asx_asxsecurities_trade_itch_v2_0.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    asx_asxsecurities_trade_itch_v2_0.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

asx_asxsecurities_trade_itch_v2_0.end_of_session = {}

-- Display: End Of Session
asx_asxsecurities_trade_itch_v2_0.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
asx_asxsecurities_trade_itch_v2_0.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = asx_asxsecurities_trade_itch_v2_0.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

asx_asxsecurities_trade_itch_v2_0.heartbeat = {}

-- Display: Heartbeat
asx_asxsecurities_trade_itch_v2_0.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
asx_asxsecurities_trade_itch_v2_0.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = asx_asxsecurities_trade_itch_v2_0.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

asx_asxsecurities_trade_itch_v2_0.messages = {}

-- Dispatch: Messages
asx_asxsecurities_trade_itch_v2_0.messages.dispatch = {
  [0] = asx_asxsecurities_trade_itch_v2_0.heartbeat.dissect,
  [65535] = asx_asxsecurities_trade_itch_v2_0.end_of_session.dissect,
}

-- Dissect: Messages
asx_asxsecurities_trade_itch_v2_0.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = asx_asxsecurities_trade_itch_v2_0.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 2):uint()

    -- Runtime Size Of: Message
    local size_of_message = message_length + 2

    -- Message: Struct of 2 fields
    offset = asx_asxsecurities_trade_itch_v2_0.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

asx_asxsecurities_trade_itch_v2_0.packet_header = {}

-- Size: Packet Header
asx_asxsecurities_trade_itch_v2_0.packet_header.size =
  asx_asxsecurities_trade_itch_v2_0.session.size + 
  asx_asxsecurities_trade_itch_v2_0.sequence_number.size + 
  asx_asxsecurities_trade_itch_v2_0.message_count.size

-- Display: Packet Header
asx_asxsecurities_trade_itch_v2_0.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
asx_asxsecurities_trade_itch_v2_0.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = asx_asxsecurities_trade_itch_v2_0.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = asx_asxsecurities_trade_itch_v2_0.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = asx_asxsecurities_trade_itch_v2_0.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  asx_asxsecurities_trade_itch_v2_0.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
asx_asxsecurities_trade_itch_v2_0.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0.fields.packet_header, buffer(offset, 0))
    local index = asx_asxsecurities_trade_itch_v2_0.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxsecurities_trade_itch_v2_0.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxsecurities_trade_itch_v2_0.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

asx_asxsecurities_trade_itch_v2_0.packet = {}

-- Verify required size of Udp packet
asx_asxsecurities_trade_itch_v2_0.packet.requiredsize = function(buffer)
  return buffer:len() >= asx_asxsecurities_trade_itch_v2_0.packet_header.size
end

-- Dissect Packet
asx_asxsecurities_trade_itch_v2_0.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = asx_asxsecurities_trade_itch_v2_0.conversation.data(packet)
  if not packet.visited then
    data.second.frames[packet.number] = data.second.last
  end
  asx_asxsecurities_trade_itch_v2_0.second.current = data.second.frames[packet.number]
  asx_asxsecurities_trade_itch_v2_0.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = asx_asxsecurities_trade_itch_v2_0.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = asx_asxsecurities_trade_itch_v2_0.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_asx_asxsecurities_trade_itch_v2_0.init()
  asx_asxsecurities_trade_itch_v2_0.second.current = nil
  asx_asxsecurities_trade_itch_v2_0.conversation.current = nil
  asx_asxsecurities_trade_itch_v2_0.conversation.flows = {}
end

-- Dissector for Asx AsxSecurities Trade Itch 2.0
function omi_asx_asxsecurities_trade_itch_v2_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_asx_asxsecurities_trade_itch_v2_0.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_asx_asxsecurities_trade_itch_v2_0, buffer(), omi_asx_asxsecurities_trade_itch_v2_0.description, "("..buffer:len().." Bytes)")
  return asx_asxsecurities_trade_itch_v2_0.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Asx AsxSecurities Trade Itch 2.0 (Udp)
local function omi_asx_asxsecurities_trade_itch_v2_0_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not asx_asxsecurities_trade_itch_v2_0.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_asx_asxsecurities_trade_itch_v2_0
  omi_asx_asxsecurities_trade_itch_v2_0.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Asx AsxSecurities Trade Itch 2.0
omi_asx_asxsecurities_trade_itch_v2_0:register_heuristic("udp", omi_asx_asxsecurities_trade_itch_v2_0_udp_heuristic)

-- Register Asx AsxSecurities Trade Itch 2.0 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_asx_asxsecurities_trade_itch_v2_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Australian Securities Exchange
--   Version: 2.0
--   Date: Wednesday, April 1, 2015
--   Specification: asx_041177.pdf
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
